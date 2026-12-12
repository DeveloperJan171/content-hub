-- Reels now work like posts: status, approval, comments and captions
-- (Facebook, Instagram, LinkedIn, YouTube).
-- Safe to run once. Nothing you already have is changed or removed.
begin;

-- ---------- 1. Reels get a status and approval -----------------------

alter table public.reels
  add column status      text not null default 'Not Started'
    check (status in ('Not Started', 'Work in Progress', 'Scheduled', 'Posted')),
  add column approval    text not null default 'Pending'
    check (approval in ('Pending', 'Approved', 'Changes requested')),
  add column approved_by uuid references public.people on delete set null,
  add column approved_at timestamptz,
  add column updated_at  timestamptz not null default now(),
  add column updated_by  uuid references public.people on delete set null;

-- ---------- 2. Reel captions and comments ----------------------------

create table public.reel_captions (
  id          uuid primary key default gen_random_uuid(),
  reel_id     uuid not null references public.reels on delete cascade,
  platform    text not null check (platform in ('Facebook', 'Instagram', 'LinkedIn', 'YouTube')),
  body        text not null default '',
  updated_at  timestamptz not null default now(),
  updated_by  uuid references public.people on delete set null,
  unique (reel_id, platform)
);

create table public.reel_comments (
  id          uuid primary key default gen_random_uuid(),
  reel_id     uuid not null references public.reels on delete cascade,
  author_id   uuid not null default auth.uid() references public.people,
  body        text not null check (length(trim(body)) > 0),
  created_at  timestamptz not null default now()
);
create index on public.reel_comments (reel_id);

-- Every reel you already have gets its four empty caption boxes.
insert into public.reel_captions (reel_id, platform)
select r.id, p from public.reels r
cross join unnest(array['Facebook', 'Instagram', 'LinkedIn', 'YouTube']) p;

-- ---------- 3. Approval ----------------------------------------------

create function public.reset_approval_reel(p_reel uuid) returns void
language sql security definer set search_path = public as
$$
  update reels set approval = 'Pending', approved_by = null, approved_at = null
  where id = p_reel and approval = 'Approved' and public.my_role() = 'admin'
$$;

create function public.set_reel_approval(p_reel uuid, p_value text) returns void
language plpgsql security definer set search_path = public as
$$
declare t text;
begin
  if public.my_role() is null then raise exception 'Not allowed'; end if;
  update reels set
    approval    = p_value,
    approved_by = case when p_value = 'Approved' then auth.uid() end,
    approved_at = case when p_value = 'Approved' then now() end,
    updated_at  = now(),
    updated_by  = auth.uid()
  where id = p_reel
  returning title into t;
  if not found then raise exception 'Reel not found'; end if;
  insert into activity (actor_id, reel_id, message)
  select auth.uid(), p_reel, name || ' ' || case p_value
           when 'Approved' then 'approved the reel "' || t || '"'
           when 'Changes requested' then 'requested changes on the reel "' || t || '"'
           else 'set the reel "' || t || '" back to Pending' end
  from people where id = auth.uid();
end $$;

-- ---------- 4. Automatic behaviour -----------------------------------

drop trigger reel_changed on public.reels;
drop function public.reel_changed();

create function public.reel_added() returns trigger
language plpgsql security definer set search_path = public as
$$
begin
  insert into reel_captions (reel_id, platform)
  select new.id, p from unnest(array['Facebook','Instagram','LinkedIn','YouTube']) p;
  perform log_activity('added the reel "' || new.title || '"', null, new.id);
  return null;
end $$;
create trigger reel_added after insert on public.reels
  for each row execute function public.reel_added();

create function public.reel_changed() returns trigger
language plpgsql security definer set search_path = public as
$$
begin
  -- Approval changes are recorded by set_reel_approval(), not here.
  if (to_jsonb(new) - array['approval','approved_by','approved_at','updated_at','updated_by'])
   = (to_jsonb(old) - array['approval','approved_by','approved_at','updated_at','updated_by'])
  then return new; end if;

  new.updated_at := now();
  new.updated_by := (select id from people where id = auth.uid());

  if new.status <> old.status then
    perform log_activity('marked the reel "' || new.title || '" ' || new.status, null, new.id);
  elsif new.planned_date is distinct from old.planned_date then
    perform log_activity('moved the reel "' || new.title || '" to '
      || coalesce(to_char(new.planned_date, 'Mon FMDD'), 'no date'), null, new.id);
  else
    perform log_activity('edited the reel "' || new.title || '"', null, new.id);
  end if;
  return new;
end $$;
create trigger reel_changed before update on public.reels
  for each row execute function public.reel_changed();

create function public.reel_caption_changed() returns trigger
language plpgsql security definer set search_path = public as
$$
declare t text;
begin
  if new.body = old.body then return new; end if;
  new.updated_at := now();
  new.updated_by := (select id from people where id = auth.uid());
  select title into t from reels where id = new.reel_id;
  perform log_activity('edited the ' || new.platform || ' caption on the reel "' || t || '"', null, new.reel_id);
  perform reset_approval_reel(new.reel_id);
  return new;
end $$;
create trigger reel_caption_changed before update on public.reel_captions
  for each row execute function public.reel_caption_changed();

create function public.reel_comment_added() returns trigger
language plpgsql security definer set search_path = public as
$$
begin
  perform log_activity('commented on the reel "' ||
    (select title from reels where id = new.reel_id) || '"', null, new.reel_id);
  return null;
end $$;
create trigger reel_comment_added after insert on public.reel_comments
  for each row execute function public.reel_comment_added();

-- ---------- 5. Permissions (same rules as posts) ---------------------

revoke all on public.reel_captions, public.reel_comments from anon, authenticated;
grant select on public.reel_captions, public.reel_comments to authenticated;
grant update (body) on public.reel_captions to authenticated;           -- text only
grant insert (reel_id, body) on public.reel_comments to authenticated;  -- author is automatic
grant delete on public.reel_comments to authenticated;

alter table public.reel_captions enable row level security;
alter table public.reel_comments enable row level security;
create policy "members can read" on public.reel_captions for select
  to authenticated using (public.my_role() is not null);
create policy "members can read" on public.reel_comments for select
  to authenticated using (public.my_role() is not null);
create policy "members edit captions" on public.reel_captions for update to authenticated
  using (public.my_role() is not null) with check (public.my_role() is not null);
create policy "members comment" on public.reel_comments for insert to authenticated
  with check (public.my_role() is not null and author_id = auth.uid());
create policy "admin deletes comments" on public.reel_comments for delete to authenticated
  using (public.my_role() = 'admin');

revoke execute on function public.set_reel_approval(uuid, text), public.reset_approval_reel(uuid)
  from public, anon, authenticated;
grant execute on function public.set_reel_approval(uuid, text) to authenticated;

-- ---------- 6. Live updates ------------------------------------------

alter publication supabase_realtime add table public.reel_captions, public.reel_comments;

commit;

-- CHECK: you should see 21 reels, 84 caption boxes and 21 reels "Not Started".
select (select count(*) from public.reels) as reels,
       (select count(*) from public.reel_captions) as caption_boxes,
       (select count(*) from public.reels where status = 'Not Started') as not_started;
