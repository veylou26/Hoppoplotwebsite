-- HippoPlot SQL #9 — run in the WEBSITE Supabase project (paaffjgsyxukogzcycdx), not the app project.
-- Adds the early-access form's extra answers to the existing waitlist table. Safe to re-run.
-- Until this is run, the form still works and saves the email address only.
alter table public.waitlist add column if not exists account_type text;
alter table public.waitlist add column if not exists business_name text;
alter table public.waitlist add column if not exists contact_offers boolean;

alter table public.waitlist drop constraint if exists waitlist_account_type_check;
alter table public.waitlist add constraint waitlist_account_type_check
  check (account_type is null or account_type in ('personal', 'business'));

-- Ask PostgREST to pick up the new columns right away.
notify pgrst, 'reload schema';

-- Check: select email, account_type, business_name, contact_offers, created_at from public.waitlist order by created_at desc;
