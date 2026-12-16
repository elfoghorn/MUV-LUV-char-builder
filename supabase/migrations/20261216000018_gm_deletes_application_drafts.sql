-- =====================================================================
-- UNTSF-COMM: Command Authority can delete applications in progress.
--   The Applications page lists the applications players are still
--   writing (…_gm_reads_application_drafts.sql lets Command Authority
--   read them). This lets Command Authority delete one too, for
--   abandoned or duplicate drafts. Only application drafts: everything
--   else in each person's private storage stays theirs alone.
--   The app also notes each deletion in settings, so the player's
--   device drops its local copy instead of putting the draft back.
-- =====================================================================
create policy docs_delete_application_drafts on public.docs for delete to authenticated
  using (collection like 'data/users/%' and id like 'application-%' and public.is_gm());
