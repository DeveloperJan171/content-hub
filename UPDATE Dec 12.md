# Content Hub: new look + updated content (Dec 12)

Two parts. About 10 minutes. Do part A first.

## A. Update your database with the new Excel sheet
1. Supabase > **SQL Editor > New query**.
2. Open `supabase/update-dec12.sql` (in the zip) with Notepad or TextEdit, select all, copy, paste, **Run**.
3. At the bottom you see two results:
   - **Check 1** should show: Not Started 1, Posted 14, Scheduled 15, Work in Progress 21.
   - **Check 2** should be empty. If it lists a post and platform, that caption was edited in the app
     after the first import, so your edit was kept and the sheet's version was not applied.

What it does: sets each post's Status to match the sheet, fills in captions where the caption box is
empty, and adds the Google Drive graphic links. It does not touch approvals, comments, dates,
reels or anything you typed in the app. It is safe to run twice.

(The sheet had no changes to dates, opening lines, directions, themes or formats.
Posts 22 and 37 have no graphic link or captions yet in the sheet.)

## B. Put the new look online
1. Unzip `content-hub-dec12.zip`.
2. GitHub > your `content-hub` repository > **Add file > Upload files**.
3. Select **everything inside** the unzipped folder and drag it in. Make sure the `public` folder
   (it holds the logo) goes too. **Commit changes**.
4. Wait for **Ready** in Vercel, then refresh. If you still see the old look, refresh once more.

## Check it
- The logo shows at the top left, on the sign-in page, and as the browser tab icon.
- The sun/moon switch changes between light and dark. Your choice is remembered per device.
- The calendar shows all 51 posts with the new statuses.
