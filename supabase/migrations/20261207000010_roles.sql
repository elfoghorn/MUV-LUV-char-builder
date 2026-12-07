-- =====================================================================
-- UNTSF-COMM: Roles.
--   * The Administrator creates roles in System Administration and adds
--     them to accounts. A role lists Command Authority pages, each one
--     either "see" (read only) or "use" (full use). Pages not listed are
--     hidden.
--   * A role is either a player role (the holder stays a player and the
--     granted pages appear in an extra menu section) or a command role
--     (the holder works on the Command Authority side, as Moderators did).
--   * Moderators are folded into roles: every Moderator becomes a player
--     account holding a command role with the same pages as their old
--     tool groups, so nobody gains or loses access on upgrade.
--   * Two built-in roles are added: Moderator (command, every page) and
--     Operations (player, the Operations pages).
--   * Campaign-wide settings, GM notes and dossier secrets stay with
--     command roles and the Administrator; rules and world data stay with
--     the Administrator alone, as before.
-- Builds on the rules from …_combat_console.sql.
-- =====================================================================

-- ---------------------------------------------------------------- tables
create or replace function public.valid_perms(p jsonb) returns boolean
language sql immutable as $$
    select jsonb_typeof(p) = 'object' and not exists (select 1 from jsonb_each_text(p) e where e.value not in ('see', 'use'))
$$;

create table if not exists public.roles (
    id          text primary key check (id ~ '^[a-z0-9][a-z0-9-]{0,39}$'),
    name        text not null check (length(btrim(name)) between 1 and 60),
    command     boolean not null default false,
    perms       jsonb not null default '{}'::jsonb check (public.valid_perms(perms)),
    builtin     boolean not null default false,
    created_at  timestamptz not null default now()
);
alter table public.members add column if not exists role_ids text[] not null default '{}';

-- ---------------------------------------------------------------- page groups
-- The Command Authority pages a role can grant. The app lists the same pages.
create or replace function public.role_pages(g text) returns text[]
language sql immutable as $$
    select case g
        when 'sessions'  then array['gm', 'approvals', 'operations', 'combat', 'console']
        when 'personnel' then array['personnel', 'units', 'structure']
        when 'catalogue' then array['tsf-db', 'hangars', 'equipment-admin', 'upgrades', 'design', 'orgs', 'maintenance', 'procurement', 'production']
        when 'open'      then array['campaign', 'analytics', 'applications', 'orbat', 'evaluation', 'situation', 'research']
        when 'ops'       then array['operations', 'combat', 'console', 'evaluation', 'situation']
        else array['gm', 'approvals', 'campaign', 'analytics', 'personnel', 'applications', 'units', 'structure', 'orbat',
                   'operations', 'combat', 'console', 'evaluation', 'situation', 'tsf-db', 'hangars', 'equipment-admin',
                   'upgrades', 'design', 'research', 'orgs', 'maintenance', 'procurement', 'production'] end
$$;
create or replace function public.perms_for(pages text[]) returns jsonb
language sql immutable as $$
    select coalesce(jsonb_object_agg(p, 'use'), '{}'::jsonb) from unnest(pages) p
$$;

-- ---------------------------------------------------------------- built-in roles
insert into public.roles (id, name, command, perms, builtin) values
    ('moderator', 'Moderator', true, public.perms_for(public.role_pages('all')), true),
    ('operations', 'Operations', false, public.perms_for(public.role_pages('ops')), true)
on conflict (id) do nothing;

-- ---------------------------------------------------------------- fold Moderators into roles
do $$
declare r record; rid text; pages text[];
begin
    for r in select distinct mod_tools from public.members where role = 'mod' loop
        if r.mod_tools @> array['sessions', 'personnel', 'catalogue'] then
            rid := 'moderator';
        else
            rid := left('moderator-' || coalesce(nullif(array_to_string(r.mod_tools, '-'), ''), 'basic'), 40);
            pages := public.role_pages('open');
            if 'sessions' = any (r.mod_tools) then pages := pages || public.role_pages('sessions'); end if;
            if 'personnel' = any (r.mod_tools) then pages := pages || public.role_pages('personnel'); end if;
            if 'catalogue' = any (r.mod_tools) then pages := pages || public.role_pages('catalogue'); end if;
            insert into public.roles (id, name, command, perms, builtin)
            values (rid, left('Moderator (' || coalesce(nullif(array_to_string(r.mod_tools, ' + '), ''), 'basic') || ')', 60), true, public.perms_for(pages), false)
            on conflict (id) do nothing;
        end if;
        update public.members set role = 'player', role_ids = array(select distinct x from unnest(role_ids || array[rid]) x)
        where role = 'mod' and mod_tools = r.mod_tools;
    end loop;
end $$;

-- ---------------------------------------------------------------- helpers
-- The Administrator, or an account holding a role that grants "use" on any of these pages.
create or replace function public.has_use(pages text[]) returns boolean
language sql stable security definer set search_path = public as $$
    select coalesce((select m.role = 'owner' or exists (
        select 1 from public.roles r, unnest(pages) p where r.id = any (m.role_ids) and r.perms ->> p = 'use')
        from public.members m where m.user_id = auth.uid()), false)
$$;
-- …or "see" (read only) on any of them.
create or replace function public.has_see(pages text[]) returns boolean
language sql stable security definer set search_path = public as $$
    select coalesce((select m.role = 'owner' or exists (
        select 1 from public.roles r, unnest(pages) p where r.id = any (m.role_ids) and r.perms ->> p in ('see', 'use'))
        from public.members m where m.user_id = auth.uid()), false)
$$;
-- Command Authority: the Administrator, anyone holding a command role, or a Moderator not yet folded in.
create or replace function public.is_gm() returns boolean
language sql stable security definer set search_path = public as $$
    select coalesce((select m.role in ('owner', 'mod') or exists (select 1 from public.roles r where r.id = any (m.role_ids) and r.command)
        from public.members m where m.user_id = auth.uid()), false)
$$;
-- Kept for anything still asking for the old tool groups.
create or replace function public.has_tool(t text) returns boolean
language sql stable security definer set search_path = public as $$
    select public.has_use(public.role_pages(t))
$$;
-- Who may post through the Discord relay: Command Authority, or a role that can use an Operations page.
create or replace function public.can_post_discord() returns boolean
language sql stable security definer set search_path = public as $$
    select public.is_gm() or public.has_use(public.role_pages('ops'))
$$;

create or replace function public.may_read(c text) returns boolean
language sql stable security definer set search_path = public as $$
    select case when c like 'data/users/%' then public.own_private(c)
                when c = 'consoles' then public.is_gm() or public.has_see(array['console'])
                when c = any (array['gm_notes', 'dossier_secrets']) then public.is_gm()
                else public.is_member() end
$$;

create or replace function public.may_write(c text) returns boolean
language sql stable security definer set search_path = public as $$
    select case when c like 'data/users/%' then public.own_private(c)
                when c = 'dossier_secrets' then public.is_gm()
                when c = 'consoles' then public.has_use(array['console'])
                when c = any (array['rules', 'vocab', 'factions', 'zones', 'fronts']) then coalesce(public.my_role(), '') = 'owner'
                when c = any (array['models', 'variants', 'equipment', 'manufacturers']) then public.has_use(public.role_pages('catalogue'))
                when c = any (array['units', 'slots']) then public.has_use(public.role_pages('personnel'))
                when public.gm_only_collection(c) then public.is_gm()
                else public.is_member() end
$$;

-- ---------------------------------------------------------------- guards
-- Only the Administrator changes roles, role assignments and Moderator tools; nobody can make themselves owner.
create or replace function public.guard_member_role() returns trigger
language plpgsql security definer set search_path = public as $$
begin
    if auth.uid() is not null then
        if (new.role is distinct from old.role or new.mod_tools is distinct from old.mod_tools or new.role_ids is distinct from old.role_ids)
           and coalesce(public.my_role(), '') <> 'owner' then
            raise exception 'Only the Administrator changes roles' using errcode = '42501';
        end if;
        if new.role = 'owner' and old.role <> 'owner' then
            raise exception 'There is one Administrator' using errcode = '42501';
        end if;
        if new.user_id is distinct from old.user_id or new.username is distinct from old.username then
            raise exception 'Usernames are fixed once created' using errcode = '42501';
        end if;
    end if;
    if new.role <> 'mod' then new.mod_tools := '{}'; end if;
    -- Drop anything that isn't a real role, and the owner needs none.
    new.role_ids := case when new.role = 'owner' then '{}'::text[]
                         else array(select distinct x from unnest(new.role_ids) x where exists (select 1 from public.roles r where r.id = x)) end;
    return new;
end $$;

-- Deleting a role takes it off every account that held it.
create or replace function public.roles_cleanup() returns trigger
language plpgsql security definer set search_path = public as $$
begin
    update public.members set role_ids = array_remove(role_ids, old.id) where old.id = any (role_ids);
    return old;
end $$;
drop trigger if exists roles_cleanup on public.roles;
create trigger roles_cleanup after delete on public.roles for each row execute function public.roles_cleanup();

-- ---------------------------------------------------------------- row-level security
alter table public.roles enable row level security;
drop policy if exists roles_read on public.roles;
drop policy if exists roles_insert on public.roles;
drop policy if exists roles_update on public.roles;
drop policy if exists roles_delete on public.roles;
create policy roles_read on public.roles for select to authenticated using (public.is_member());
create policy roles_insert on public.roles for insert to authenticated with check (coalesce(public.my_role(), '') = 'owner');
create policy roles_update on public.roles for update to authenticated
    using (coalesce(public.my_role(), '') = 'owner') with check (coalesce(public.my_role(), '') = 'owner');
-- Built-in roles can be edited but not deleted.
create policy roles_delete on public.roles for delete to authenticated using (coalesce(public.my_role(), '') = 'owner' and not builtin);

grant select, insert, update, delete on public.roles to authenticated;
grant execute on function public.valid_perms(jsonb), public.role_pages(text), public.perms_for(text[]), public.has_use(text[]),
                          public.has_see(text[]), public.has_tool(text), public.can_post_discord() to authenticated;
