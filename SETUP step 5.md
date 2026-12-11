# Content Hub: approval and comments (step 5)

About 5 minutes. No database changes and no new settings.

1. Unzip `content-hub-step5.zip`.
2. GitHub > your repository > **Add file > Upload files**, drag in everything inside the folder, **Commit changes**.
3. Wait for **Ready** in Vercel, then refresh.

## Test it
1. On your phone, open Barbara's link and open a post.
2. At the bottom you see **Approve** and **Request changes**, always visible while you scroll.
3. Tap **Approve**. The post shows "✓ Approved", and a check mark appears on the calendar.
4. On your computer (Editing off), the same post shows Approved within a few seconds.
5. Add a comment on the phone. It appears on the computer.
6. Turn Editing on, change that post's caption. Its approval goes back to "Awaiting approval", because the content changed after she approved.
7. Open the activity history in step 6. For now, check in Supabase > Table Editor > activity: you should see lines like "Barbara approved Post 12".

Note: actions done with Editing off are recorded as Barbara. Turn Editing on before approving something yourself.
