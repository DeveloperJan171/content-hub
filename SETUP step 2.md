# Content Hub: put it online (step 2)

About 20 minutes, all in your web browser.

## A. Create your sign-in
1. In Supabase: **Authentication > Users > Add user > Create new user**.
2. Enter your email and a strong password. Tick **Auto Confirm User**.
   This password is your **admin password**. Don't share it.
3. Open **SQL Editor > New query**, paste this, change the email in it, and **Run**:

```sql
insert into public.people (id, name, role)
select id, 'Alex', 'admin' from auth.users where email = 'YOUR-EMAIL@example.com';
select name, role from public.people;
```
You should see one row: Alex, admin. (Change 'Alex' if you'd like another name in the history.)

## B. Copy your two Supabase values
- **Project URL**: click **Connect** at the top of the project (looks like `https://abcd.supabase.co`).
- **Publishable key**: **Project Settings > API Keys** (starts `sb_publishable_`).
  An older "anon public" key also works.

Never use the **secret** or **service_role** key anywhere.

## C. Put the code on GitHub
1. Sign up at https://github.com.
2. Click **+ > New repository**. Name `content-hub`. Choose **Private**. Create it.
3. Click the link **uploading an existing file**.
4. Unzip `content-hub-step2.zip`. Open the folder, select **everything inside it**,
   and drag it into the GitHub page. Then click **Commit changes**.

## D. Publish with Vercel
1. Sign up at https://vercel.com using **Continue with GitHub**.
2. **Add New > Project**, then **Import** `content-hub`.
3. Open **Environment Variables** and add these two:

| Name | Value |
|---|---|
| `NEXT_PUBLIC_SUPABASE_URL` | your Project URL |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | your publishable key |

4. Click **Deploy**. When it finishes, click **Visit**. That address is your site.

Vercel's free plan is for non-commercial use. Move to Pro before using this for client work.

## Test it
1. Sign in with the email and password from part A.
2. The calendar shows December with posts and reels.
3. Drag a post to another day, refresh the page: it stays. Drag it back.
4. Click a post to read its direction, material and captions.
5. Click **+ Add** and add an Afternoon post or a reel.
6. Open **List**: try the Theme filter and search for `ISBN`.
7. Press the half-circle button for dark mode.
8. Open the same address on your phone and sign in. Tap a day to see its posts.

Not there yet: editing captions and materials (step 3), Barbara's link and live updates (step 4).
