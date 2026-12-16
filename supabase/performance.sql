-- Marketing Performance: new tables for the Performance page.
-- Everything here is NEW and starts with "perf_". Your posts, reels, captions,
-- comments and permissions are not touched.
-- Run once: Supabase > SQL Editor > New query > paste > Run.
-- Blank cells in these tables mean "not known". A zero means a real zero.
begin;

-- Keeps "last changed" up to date.
create function public.perf_touch() returns trigger
language plpgsql as $$
begin new.updated_at := now(); return new; end $$;

-- ---------- 1. Social media numbers, one row per platform per week or month ----

create table public.perf_platform_stats (
  id            uuid primary key default gen_random_uuid(),
  platform      text not null check (platform in ('Facebook','Instagram','LinkedIn','Substack','YouTube')),
  period_type   text not null check (period_type in ('week','month')),
  period_start  date not null,
  period_end    date not null,
  total_followers int check (total_followers >= 0),
  new_followers   int,                       -- can be negative if people left
  reach           int check (reach >= 0),
  impressions     int check (impressions >= 0),
  views           int check (views >= 0),
  engagement      int check (engagement >= 0),
  link_clicks     int check (link_clicks >= 0),
  page_visits     int check (page_visits >= 0),
  inquiries       int check (inquiries >= 0),
  notes         text,
  created_by    uuid default auth.uid() references public.people on delete set null,
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now(),
  check (period_end >= period_start),
  unique (platform, period_type, period_start)
);

-- ---------- 2. Results of single posts and videos ------------------------------

create table public.perf_content (
  id            uuid primary key default gen_random_uuid(),
  title         text not null check (length(trim(title)) > 0),
  platform      text not null check (platform in ('Facebook','Instagram','LinkedIn','Substack','YouTube')),
  content_type  text not null check (content_type in ('post','reel','video','article','newsletter')),
  published_on  date,
  reach         int check (reach >= 0),
  impressions   int check (impressions >= 0),
  views         int check (views >= 0),
  engagement    int check (engagement >= 0),
  clicks        int check (clicks >= 0),
  inquiries     int check (inquiries >= 0),
  notes         text,
  created_by    uuid default auth.uid() references public.people on delete set null,
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now()
);

-- ---------- 3. Ad campaigns ----------------------------------------------------

create table public.perf_campaigns (
  id             uuid primary key default gen_random_uuid(),
  name           text not null check (length(trim(name)) > 0),
  platform       text not null check (platform in ('Facebook','Instagram','LinkedIn','Substack','YouTube')),
  start_date     date,
  end_date       date,
  budget         numeric(12,2) check (budget >= 0),
  spend          numeric(12,2) check (spend >= 0),
  reach          int check (reach >= 0),
  impressions    int check (impressions >= 0),
  views          int check (views >= 0),
  link_clicks    int check (link_clicks >= 0),
  conversations  int check (conversations >= 0),
  inquiries      int check (inquiries >= 0),
  qualified_leads int check (qualified_leads >= 0),
  status         text not null default 'planned' check (status in ('planned','active','completed','paused')),
  decision       text check (decision in ('rerun','revise','test_again','do_not_rerun')),
  notes          text,
  created_by     uuid default auth.uid() references public.people on delete set null,
  created_at     timestamptz not null default now(),
  updated_at     timestamptz not null default now(),
  check (end_date is null or start_date is null or end_date >= start_date)
);

-- ---------- 4. Facebook and LinkedIn groups ------------------------------------

create table public.perf_groups (
  id                uuid primary key default gen_random_uuid(),
  name              text not null check (length(trim(name)) > 0),
  platform          text not null check (platform in ('Facebook','LinkedIn')),
  url               text,
  audience          text,
  member_count      int check (member_count >= 0),
  rules             text,
  promo_allowed     text not null default 'unknown' check (promo_allowed in ('yes','no','unknown')),
  membership_status text not null default 'researching'
    check (membership_status in ('researching','requested','joined','declined','excluded')),
  activity_status   text not null default 'unknown' check (activity_status in ('active','quiet','inactive','unknown')),
  last_post_date    date,
  engagement        int check (engagement >= 0),
  inquiries_received int check (inquiries_received >= 0),
  notes             text,
  created_by        uuid default auth.uid() references public.people on delete set null,
  created_at        timestamptz not null default now(),
  updated_at        timestamptz not null default now()
);

-- ---------- 5. Leads and inquiries (kept simple, not a CRM) --------------------

create table public.perf_leads (
  id            uuid primary key default gen_random_uuid(),
  contact_name  text not null check (length(trim(contact_name)) > 0),
  received_on   date not null,
  source_type   text not null default 'platform' check (source_type in ('platform','group','post','ad','other')),
  source_platform text check (source_platform in ('Facebook','Instagram','LinkedIn','Substack','YouTube','Website','Referral','Other')),
  campaign_id   uuid references public.perf_campaigns on delete set null,
  group_id      uuid references public.perf_groups on delete set null,
  content_id    uuid references public.perf_content on delete set null,
  source_detail text,
  service       text,
  details       text,
  status        text not null default 'new' check (status in ('new','contacted','follow_up','converted','not_proceeding')),
  follow_up_on  date,
  notes         text,
  created_by    uuid default auth.uid() references public.people on delete set null,
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now()
);

create index on public.perf_platform_stats (platform, period_start);
create index on public.perf_content (published_on);
create index on public.perf_campaigns (status);
create index on public.perf_leads (received_on);

-- ---------- 6. Permissions: you can change things, Barbara can look ------------

do $$
declare t text;
begin
  foreach t in array array['perf_platform_stats','perf_content','perf_campaigns','perf_groups','perf_leads'] loop
    execute format('create trigger %I before update on public.%I for each row execute function public.perf_touch()', t || '_touch', t);
    execute format('revoke all on public.%I from anon, authenticated', t);
    execute format('grant select, insert, update, delete on public.%I to authenticated', t);
    execute format('alter table public.%I enable row level security', t);
    execute format('create policy "members can read" on public.%I for select to authenticated using (public.my_role() is not null)', t);
    execute format('create policy "admin adds" on public.%I for insert to authenticated with check (public.my_role() = ''admin'')', t);
    execute format('create policy "admin edits" on public.%I for update to authenticated using (public.my_role() = ''admin'') with check (public.my_role() = ''admin'')', t);
    execute format('create policy "admin deletes" on public.%I for delete to authenticated using (public.my_role() = ''admin'')', t);
  end loop;
end $$;

commit;

-- CHECK: all five new tables should be listed, each with 0 rows.
select 'perf_platform_stats' as table_name, count(*) as rows from public.perf_platform_stats
union all select 'perf_content', count(*) from public.perf_content
union all select 'perf_campaigns', count(*) from public.perf_campaigns
union all select 'perf_groups', count(*) from public.perf_groups
union all select 'perf_leads', count(*) from public.perf_leads;
