-- 039_deal_internal_note.sql
-- Internal note a negotiator can add when submitting a deal. Visible internally
-- (deal detail) only — never included in the creator-facing confirmation email.
--
-- Safe to re-run (idempotent).

alter table public.deals add column if not exists internal_note text;

notify pgrst, 'reload schema';
