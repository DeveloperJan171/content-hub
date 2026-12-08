# Content Hub: set up and test step 1

About 15 minutes. You only need a web browser. Open the .sql files with
Notepad (Windows) or TextEdit (Mac).

## A. Create the Supabase project
1. Go to https://supabase.com and sign up.
2. Click **New project**. Name: `content-hub`.
3. Set a **database password** and save it somewhere safe.
   (This is NOT the edit password Barbara's switch will ask for. That comes in step 4.)
4. Region: pick the one closest to you and Barbara (Singapore is closest to Manila).
5. Click **Create new project** and wait until it is ready.

## B. Create the tables
1. In the left menu open **SQL Editor**, then **New query**.
2. Open `schema.sql`, select all, copy, paste, and click **Run**.
3. You should see "Success. No rows returned".
   If Supabase warns you before running, read the message and confirm.

## C. Load your posts and reels
1. **New query** again.
2. Paste all of `seed.sql` and click **Run**.
3. The result should show **posts 51, reels 21**.

Run B and C once only. If something fails, send me the exact message.

## D. Close public sign-ups
**Authentication** > **Sign In / Providers** > turn off **Allow new users to sign up** > Save.

## Test it
Open **Table Editor** in the left menu.

| Open this table | You should see |
|---|---|
| posts | 51 rows, dates Dec 3 to Dec 31 |
| posts, post 3 | Dec 4, Evening, Posted |
| posts, post 10 | Dec 8, Morning, Work in Progress |
| captions | 204 rows (4 per post); text only for posts 1 to 9 |
| materials | 9 Google Drive links. Click one or two to check they open |
| reels | 21 rows, Dec 8 to Dec 30 |

(The Table Editor looks like a spreadsheet. That is Supabase's behind-the-scenes
view; the app itself will not look like this.)
