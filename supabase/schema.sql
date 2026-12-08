-- =====================================================================
-- Content Hub: database tables and permission rules
-- Run this ONCE in Supabase: SQL Editor > New query > paste > Run.
--
-- Two people use the app:
--   admin  = you (the "edit" switch is on, after typing your password)
--   client = Barbara (the private link, edit switch off)
-- =====================================================================

begin;

-- ---------- Tables ---------------------------------------------------

create table public.people (
  id    uuid primary key references auth.users on delete cascade,
  name  text not null,
  role  text not null check (role in ('admin', 'client'))
);

create table public.posts (
  id              uuid primary key default gen_random_uuid(),
  post_number     integer unique,          -- filled in automatically if left empty
  post_date       date not null,
  time_slot       text not null default 'Morning'
                  check (time_slot in ('Morning', 'Afternoon', 'Evening')),
  status          text not null default 'Not Started'
                  check (status in ('Not Started', 'Work in Progress', 'Scheduled', 'Posted')),
  opening_line    text not null default '',
  direction       text not null default '',   -- the "Direction for Alex" column
  theme           text check (theme in ('Recognition', 'Faith', 'Publishing Practices',
                                        'Brand New Day', 'Year-End Bridge')),
  format          text check (format in ('Question graphic', 'Checklist graphic', 'Text post',
                                         'Story post', 'Scripture graphic',
                                         'Short video (Barbara)', 'Reel')),
  call_to_action  text not null default '',
  pathway         text check (pathway in (
                    'Pathway 1: The Publishing Landscape',
                    'Pathway 2: Manuscript Foundation',
                    'Pathway 3: Editing, Formatting & Production',
                    'Pathway 4: Contracts, Rights & Red Flags',
                    'Pathway 5: Building Your Author Platform',
                    'Pathway 6: The Author Growth Blueprint',
                    'Complete Academy', 'Barbara to confirm')),
  approval        text not null default 'Pending'
                  check (approval in ('Pending', 'Approved', 'Changes requested')),
  approved_by     uuid references public.people on delete set null,
  approved_at     timestamptz,
  updated_at      timestamptz not null default now(),
  updated_by      uuid references public.people on delete set null
);

create table public.captions (
  id          uuid primary key default gen_random_uuid(),
  post_id     uuid not null references public.posts on delete cascade,
  platform    text not null check (platform in ('Facebook', 'Instagram', 'LinkedIn', 'Substack')),
  body        text not null default '',
  updated_at  timestamptz not null default now(),
  updated_by  uuid references public.people on delete set null,
  unique (post_id, platform)
);

create table public.caption_versions (
  id          bigint generated always as identity primary key,
  caption_id  uuid not null references public.captions on delete cascade,
  body        text not null,
  saved_by    uuid references public.people on delete set null,  -- who wrote this version
  saved_at    timestamptz not null default now()
);

create table public.materials (
  id         uuid primary key default gen_random_uuid(),
  post_id    uuid not null references public.posts on delete cascade,
  label      text not null default '',
  url        text check (url ~* '^https?://'),   -- web links only
  file_path  text,                              -- set when a file is uploaded instead
  position   integer not null default 0,
  check (url is not null or file_path is not null)
);

create table public.comments (
  id          uuid primary key default gen_random_uuid(),
  post_id     uuid not null references public.posts on delete cascade,
  author_id   uuid not null default auth.uid() references public.people,
  body        text not null check (length(trim(body)) > 0),
  created_at  timestamptz not null default now()
);

create table public.reels (
  id              uuid primary key default gen_random_uuid(),
  title           text not null,
  url             text check (url ~* '^https?://'),
  file_path       text,
  length_seconds  integer check (length_seconds > 0),
  planned_date    date,
  unique (title, planned_date)
);

create table public.reel_posts (
  reel_id  uuid not null references public.reels on delete cascade,
  post_id  uuid not null references public.posts on delete cascade,
  primary key (reel_id, post_id)
);

create table public.activity (
  id          bigint generated always as identity primary key,
  actor_id    uuid references public.people on delete set null,
  post_id     uuid references public.posts on delete set null,
  reel_id     uuid references public.reels on delete set null,
  message     text not null,            -- e.g. "Barbara approved Post 12"
  created_at  timestamptz not null default now()
);

create index on public.posts (post_date);
create index on public.materials (post_id);
create index on public.comments (post_id);
create index on public.caption_versions (caption_id);
create index on public.activity (created_at desc);

-- ---------- Helpers --------------------------------------------------

-- The role of whoever is signed in (empty for strangers).
create function public.my_role() returns text
language sql stable security definer set search_path = public as
$$ select role from people where id = auth.uid() $$;

-- Adds a line to the activity feed. Does nothing during imports.
create function public.log_activity(what text, p_post uuid, p_reel uuid default null)
returns void language plpgsql security definer set search_path = public as
$$
declare who text;
begin
  select name into who from people where id = auth.uid();
  if who is null then return; end if;
  -- Autosave fires often: don't repeat the same line within 10 minutes.
  if exists (select 1 from activity
             where actor_id = auth.uid() and message = who || ' ' || what
               and created_at > now() - interval '10 minutes') then
    return;
  end if;
  insert into activity (actor_id, post_id, reel_id, message)
  values (auth.uid(), p_post, p_reel, who || ' ' || what);
end $$;

-- If you (admin) change content Barbara already approved, ask her again.
create function public.reset_approval(p_post uuid) returns void
language sql security definer set search_path = public as
$$
  update posts set approval = 'Pending', approved_by = null, approved_at = null
  where id = p_post and approval = 'Approved' and public.my_role() = 'admin'
$$;

-- The only way Barbara can change a post: approve or request changes.
create function public.set_approval(p_post uuid, p_value text) returns void
language plpgsql security definer set search_path = public as
$$
declare n integer;
begin
  if public.my_role() is null then raise exception 'Not allowed'; end if;
  update posts set
    approval    = p_value,
    approved_by = case when p_value = 'Approved' then auth.uid() end,
    approved_at = case when p_value = 'Approved' then now() end,
    updated_at  = now(),
    updated_by  = auth.uid()
  where id = p_post
  returning post_number into n;
  if not found then raise exception 'Post not found'; end if;
  insert into activity (actor_id, post_id, message)
  select auth.uid(), p_post, name || ' ' || case p_value
           when 'Approved' then 'approved Post ' || n
           when 'Changes requested' then 'requested changes on Post ' || n
           else 'set Post ' || n || ' back to Pending' end
  from people where id = auth.uid();
end $$;

-- ---------- Automatic behaviour --------------------------------------

-- New posts get the next number.
create function public.number_post() returns trigger
language plpgsql security definer set search_path = public as
$$
begin
  if new.post_number is null then
    perform pg_advisory_xact_lock(hashtext('post_number'));
    select coalesce(max(post_number), 0) + 1 into new.post_number from posts;
  end if;
  return new;
end $$;
create trigger number_post before insert on public.posts
  for each row execute function public.number_post();

-- Every post gets four empty caption boxes.
create function public.add_captions() returns trigger
language plpgsql security definer set search_path = public as
$$
begin
  insert into captions (post_id, platform)
  select new.id, p from unnest(array['Facebook','Instagram','LinkedIn','Substack']) p;
  perform log_activity('added Post ' || new.post_number, new.id);
  return null;
end $$;
create trigger add_captions after insert on public.posts
  for each row execute function public.add_captions();

create function public.post_changed() returns trigger
language plpgsql security definer set search_path = public as
$$
begin
  -- Approval changes are recorded by set_approval(), not here.
  if (to_jsonb(new) - array['approval','approved_by','approved_at','updated_at','updated_by'])
   = (to_jsonb(old) - array['approval','approved_by','approved_at','updated_at','updated_by'])
  then return new; end if;

  new.updated_at := now();
  new.updated_by := (select id from people where id = auth.uid());

  if new.status <> old.status then
    perform log_activity('marked Post ' || new.post_number || ' ' || new.status, new.id);
  end if;
  if new.post_date <> old.post_date then
    perform log_activity('moved Post ' || new.post_number || ' to '
                         || to_char(new.post_date, 'Mon FMDD'), new.id);
  end if;
  if new.status = old.status and new.post_date = old.post_date then
    perform log_activity('edited the details of Post ' || new.post_number, new.id);
  end if;
  return new;
end $$;
create trigger post_changed before update on public.posts
  for each row execute function public.post_changed();

create function public.post_deleted() returns trigger
language plpgsql security definer set search_path = public as
$$
begin
  perform log_activity('deleted Post ' || old.post_number, null);
  return null;
end $$;
create trigger post_deleted after delete on public.posts
  for each row execute function public.post_deleted();

-- Keep earlier caption text so it can be restored.
create function public.caption_changed() returns trigger
language plpgsql security definer set search_path = public as
$$
declare n integer;
begin
  if new.body = old.body then return new; end if;

  -- Save the old text when a different person takes over, or after a
  -- 10 minute pause (so autosave doesn't create hundreds of versions).
  if old.body <> '' and (
       old.updated_by is distinct from auth.uid()
       or old.updated_at < now() - interval '10 minutes'
       or not exists (select 1 from caption_versions
                      where caption_id = old.id and saved_at > now() - interval '10 minutes'))
  then
    insert into caption_versions (caption_id, body, saved_by)
    values (old.id, old.body, old.updated_by);
  end if;

  new.updated_at := now();
  new.updated_by := (select id from people where id = auth.uid());

  select post_number into n from posts where id = new.post_id;
  perform log_activity('edited the ' || new.platform || ' caption on Post ' || n, new.post_id);
  perform reset_approval(new.post_id);
  return new;
end $$;
create trigger caption_changed before update on public.captions
  for each row execute function public.caption_changed();

create function public.material_changed() returns trigger
language plpgsql security definer set search_path = public as
$$
declare p uuid; n integer;
begin
  if tg_op = 'DELETE' then p := old.post_id; else p := new.post_id; end if;
  select post_number into n from posts where id = p;
  if n is not null then   -- empty when the whole post is being deleted
    perform log_activity('updated the posting material on Post ' || n, p);
    perform reset_approval(p);
  end if;
  return null;
end $$;
create trigger material_changed after insert or update or delete on public.materials
  for each row execute function public.material_changed();

create function public.comment_added() returns trigger
language plpgsql security definer set search_path = public as
$$
begin
  perform log_activity('commented on Post ' ||
    (select post_number from posts where id = new.post_id), new.post_id);
  return null;
end $$;
create trigger comment_added after insert on public.comments
  for each row execute function public.comment_added();

create function public.reel_changed() returns trigger
language plpgsql security definer set search_path = public as
$$
begin
  perform log_activity(case tg_op when 'INSERT' then 'added the reel "' else 'edited the reel "' end
                       || new.title || '"', null, new.id);
  return null;
end $$;
create trigger reel_changed after insert or update on public.reels
  for each row execute function public.reel_changed();

-- ---------- Permissions (row-level security) -------------------------

-- Start from nothing, then allow only what is needed.
revoke all on public.people, public.posts, public.captions, public.caption_versions,
  public.materials, public.comments, public.reels, public.reel_posts, public.activity
  from anon, authenticated;

grant select on public.people, public.posts, public.captions, public.caption_versions,
  public.materials, public.comments, public.reels, public.reel_posts, public.activity
  to authenticated;
grant insert, update, delete on public.posts, public.materials, public.reels,
  public.reel_posts to authenticated;
grant update (body) on public.captions to authenticated;          -- text only
grant insert (post_id, body) on public.comments to authenticated; -- author is automatic
grant delete on public.comments to authenticated;

do $$
declare t text;
begin
  foreach t in array array['people','posts','captions','caption_versions','materials',
                           'comments','reels','reel_posts','activity'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('create policy "members can read" on public.%I for select
                    to authenticated using (public.my_role() is not null)', t);
  end loop;
  -- Only the admin may add, change or delete these.
  foreach t in array array['posts','materials','reels','reel_posts'] loop
    execute format('create policy "admin writes" on public.%I for all to authenticated
                    using (public.my_role() = ''admin'')
                    with check (public.my_role() = ''admin'')', t);
  end loop;
end $$;

create policy "members edit captions" on public.captions for update to authenticated
  using (public.my_role() is not null) with check (public.my_role() is not null);
create policy "members comment" on public.comments for insert to authenticated
  with check (public.my_role() is not null and author_id = auth.uid());
create policy "admin deletes comments" on public.comments for delete to authenticated
  using (public.my_role() = 'admin');

revoke execute on function public.set_approval(uuid, text), public.reset_approval(uuid),
  public.log_activity(text, uuid, uuid), public.my_role() from public, anon, authenticated;
grant execute on function public.set_approval(uuid, text), public.my_role() to authenticated;

-- ---------- Live updates ---------------------------------------------

alter publication supabase_realtime add table public.posts, public.captions,
  public.materials, public.comments, public.reels, public.reel_posts, public.activity;

-- ---------- File uploads ---------------------------------------------

insert into storage.buckets (id, name, public) values ('materials', 'materials', false);
create policy "members view files" on storage.objects for select to authenticated
  using (bucket_id = 'materials' and public.my_role() is not null);
create policy "admin uploads files" on storage.objects for insert to authenticated
  with check (bucket_id = 'materials' and public.my_role() = 'admin');
create policy "admin removes files" on storage.objects for delete to authenticated
  using (bucket_id = 'materials' and public.my_role() = 'admin');

commit;
