# Content Hub: Barbara's link and live updates (step 4)

About 10 minutes.

## A. Create the account behind Barbara's link
1. Supabase > **SQL Editor > New query**, run this to make a secret key:

```sql
select encode(extensions.gen_random_bytes(18), 'hex') as barbara_key;
```
2. Copy the result into a private note. Don't send it to anyone but Barbara (as part of her link).
3. **Authentication > Users > Add user > Create new user**
   - Email: `barbara@example.com` (exactly this; no email is ever sent)
   - Password: the key you just copied
   - Tick **Auto Confirm User**
4. Back in **SQL Editor**, run:

```sql
insert into public.people (id, name, role)
select id, 'Barbara', 'client' from auth.users where email = 'barbara@example.com'
on conflict (id) do update set name = excluded.name, role = excluded.role;

select name, role from public.people;
```
You should see two rows: you (admin) and Barbara (client).

## B. Add one setting in Vercel
**Settings > Environment Variables > Add**, type **Config**, Production:

| Name | Value |
|---|---|
| `NEXT_PUBLIC_ADMIN_EMAIL` | `dev.jan.tolentino@gmail.com` |

This lets the switch ask for your password only. (The address is readable by anyone
who inspects the site, so keep your password long and unique.)

## C. Upload the new code
1. Unzip `content-hub-step4.zip`.
2. GitHub > your repository > **Add file > Upload files**, drag in everything inside the folder, **Commit changes**.
3. Wait for **Ready** in Vercel.

## D. Barbara's link
```
https://content-hub-nu-ashen.vercel.app/#key=PASTE-THE-KEY-HERE
```

## Test it
1. On your **phone**, open Barbara's link. You see the calendar, **Editing** is off, and "Live" shows under the title.
2. On your **computer**, open your site. If Editing is off, switch it on with your password.
3. On the computer, change a status or caption. It appears on the phone within a few seconds.
4. On the phone, open a post: captions can be edited, other details cannot.
5. On the phone, edit a caption. It appears on the computer.
6. Switch Editing on and off.

Tip: bookmark Barbara's link on your computer too, so switching Editing off shows what she sees.

## If the link ever needs replacing
Make a new key (part A, step 1), then run this with the new key pasted in:

```sql
update auth.users set encrypted_password = extensions.crypt('NEW-KEY', extensions.gen_salt('bf'))
where email = 'barbara@example.com';
delete from auth.sessions
where user_id = (select id from auth.users where email = 'barbara@example.com');
```
A device already open on the old link can keep access for up to about an hour.
