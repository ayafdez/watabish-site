-- Furniture waitlist details (Dec 2026). Run once in the Supabase SQL editor for the Watabish project.
-- Adds optional columns used by furniture.html. Existing rows and the homepage form keep working.
alter table public.waitlist
  add column if not exists name text,
  add column if not exists location text,
  add column if not exists cats text,
  add column if not exists source text,
  add column if not exists wants_to_test boolean default false,
  add column if not exists consent_text text;

-- How many people are on the furniture list, and where they came from:
-- select coalesce(source, 'unknown') as source, count(distinct lower(email)) as people,
--        count(*) filter (where wants_to_test) as testers
-- from public.waitlist where list = 'cat-furniture' group by 1 order by 2 desc;
