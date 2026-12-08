-- Starting data: 51 posts and 21 reels.
-- Run ONCE, after schema.sql. Running it again does not overwrite your
-- edits, but it does bring back posts you have deleted.
begin;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (1, '2026-12-03', 'Morning', 'Posted', 'You finished your manuscript. What happens after the last page?', 'Name the uncertainty that can follow finishing a draft. Keep it warm. No selling.', 'Recognition', 'Question graphic', 'Comment your question', 'Pathway 1: The Publishing Landscape', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  update public.captions set body = 'You finished your manuscript. What happens after the last page?

First, take a moment to appreciate what you''ve accomplished. Finishing a manuscript takes time, patience, and dedication.

But once the writing is done, you might find yourself asking:

What''s next? Does my manuscript need editing? How do I prepare it for publishing? Where do I even begin?

If you''re asking these questions, you''re not alone.

Every author''s publishing journey starts somewhere, and it''s okay not to have all the answers yet.

What''s the biggest question on your mind now that your manuscript is finished?

Share it in the comments. Let''s start a conversation!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV


#KeysOnFirePublishing #AuthorJourney #WritingCommunity #PublishingJourney #AspiringAuthors' where post_id = new_id and platform = 'Facebook';
  update public.captions set body = 'You finished your manuscript. What happens after the last page?

First, take a moment to appreciate what you''ve accomplished. Finishing a manuscript takes time, patience, and dedication.

But once the writing is done, you might find yourself asking:

What''s next? Does my manuscript need editing? How do I prepare it for publishing? Where do I even begin?

If you''re asking these questions, you''re not alone.

Every author''s publishing journey starts somewhere, and it''s okay not to have all the answers yet.

What''s the biggest question on your mind now that your manuscript is finished?

Share it in the comments. Let''s start a conversation!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #AuthorJourney #WritingCommunity #PublishingJourney #AspiringAuthors' where post_id = new_id and platform = 'Instagram';
  update public.captions set body = 'Finishing your manuscript is a major milestone. But what happens after the last page?

For many authors, completing the writing brings a new set of questions.

Does the manuscript need editing? What comes next? How do you prepare it for publication?

It''s completely normal to feel uncertain about the next step.

Every publishing journey is different, and you don''t have to figure everything out at once.

If you''ve finished your manuscript, what''s the one question you''d like answered about what comes next?

Share it in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#Authors #PublishingJourney #WritingCommunity #SelfPublishing' where post_id = new_id and platform = 'LinkedIn';
  update public.captions set body = 'Finishing your manuscript is a milestone worth celebrating.

You''ve spent hours writing, revising, organizing your thoughts, and bringing your ideas to life. Now, you''ve reached the last page.

But what happens next?

For many authors, this is where a new set of questions begins.

Does the manuscript need editing? Is it ready for someone else to review? What should you prepare before publishing? How do you know which direction is right for your book?

It''s perfectly normal not to have all the answers.

Completing your manuscript is one part of the journey. Understanding what comes next is another.

You don''t have to make every decision today. Start by identifying what you need to learn and take the next step when you''re ready.

Let''s start with a question:

You''ve finished your manuscript. What''s the biggest question on your mind about what happens next?

Share it in the comments. Your question might be one another author is trying to answer, too.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Keys On Fire Publishing

Barbara Wrench
Knowledge First. Choice Always.' where post_id = new_id and platform = 'Substack';
  insert into public.materials (post_id, label, url, position) values (new_id, '120326 - Post 2.png', 'https://drive.google.com/file/d/1XNSh8lP2_2s-ZNIahPkWPGppNzCgeOS-/view?usp=drive_link', 0);
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (2, '2026-12-04', 'Morning', 'Posted', 'Editing levels, covers, formatting, ISBNs, copyright, pricing. Which word on that list makes you stop?', 'Show the list on the graphic. Reassure readers that each item can be learned one at a time.', 'Recognition', 'Checklist graphic', 'Comment your question', 'Pathway 1: The Publishing Landscape', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  update public.captions set body = 'Editing levels, covers, formatting, ISBNs, copyright, pricing...

Publishing comes with a lot of unfamiliar terms, and it''s completely normal if some of them feel overwhelming.

The good news? You don''t have to understand everything at once. Each item can be learned one step at a time.

If you''re working toward publishing a book, which of these topics would you like to understand better?

Drop your question in the comments. Let''s talk about it!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #SelfPublishing #WritingCommunity #PublishingEducation' where post_id = new_id and platform = 'Facebook';
  update public.captions set body = 'Editing levels, covers, formatting, ISBNs, copyright, pricing...

Publishing comes with a lot of unfamiliar terms, and it''s completely normal if some of them feel overwhelming.

The good news? You don''t have to understand everything at once. Each item can be learned one step at a time.

If you''re working toward publishing a book, which of these topics would you like to understand better?

Drop your question in the comments. Let''s talk about it!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #SelfPublishing #WritingCommunity #PublishingEducation' where post_id = new_id and platform = 'Instagram';
  update public.captions set body = 'Publishing a book involves more than finishing a manuscript.

From editing and cover design to formatting, ISBNs, copyright, and pricing, authors face several decisions along the way.

You don''t need to know everything from the beginning. Each part of the publishing process can be learned one step at a time.

Which part of publishing would you like to understand better?

Share your question in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#Publishing #Authors #SelfPublishing #AuthorEducation' where post_id = new_id and platform = 'LinkedIn';
  update public.captions set body = 'Finishing your manuscript is a big accomplishment. But once the writing is done, a whole new set of decisions begins.

Editing levels, book covers, formatting, ISBNs, copyright, and pricing are just some of the things authors encounter when preparing to publish.

If these terms feel unfamiliar, you''re not alone.

Publishing has many moving parts, and nobody expects you to know everything right away. The important thing is to understand what each step involves, why it matters, and what choices are available to you.

You can learn one thing at a time. You can ask questions. And you can take the time to make decisions that are right for your book.

Let''s start with one question:

Which part of the publishing process would you like to understand better?

Share your question in the comments. It might be something another author has been wondering about, too.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing' where post_id = new_id and platform = 'Substack';
  insert into public.materials (post_id, label, url, position) values (new_id, '120426 - Post 1.png', 'https://drive.google.com/file/d/1xLoY66PZtGoWVV0SjsPQApBaAyXcReHR/view?usp=sharing', 0);
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (3, '2026-12-04', 'Evening', 'Posted', 'What question are you afraid to ask because it might sound like a beginner’s question?', 'Evening post. Tell readers there is no such thing as a foolish publishing question. Invite them to ask it in the comments.', 'Recognition', 'Question graphic', 'Comment your question', 'Pathway 1: The Publishing Landscape', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  update public.captions set body = 'Have you ever held back a question because you thought you should already know the answer?

Maybe it''s about ISBNs, editing, copyright, publishing costs, or what happens after your manuscript is finished.

Here''s your reminder: There is no such thing as a foolish publishing question.

Every author starts somewhere, and asking questions is part of learning.

What''s one publishing question you''ve been hesitant to ask?

Leave it in the comments. We''d love to hear from you!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #AuthorQuestions #WritingCommunity #SelfPublishing #AuthorJourney' where post_id = new_id and platform = 'Facebook';
  update public.captions set body = 'Have you ever held back a question because you thought you should already know the answer?

Maybe it''s about ISBNs, editing, copyright, publishing costs, or what happens after your manuscript is finished.

Here''s your reminder: There is no such thing as a foolish publishing question.

Every author starts somewhere, and asking questions is part of learning.

What''s one publishing question you''ve been hesitant to ask?

Leave it in the comments. We''d love to hear from you!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #AuthorQuestions #WritingCommunity #SelfPublishing #AuthorJourney' where post_id = new_id and platform = 'Instagram';
  update public.captions set body = 'Every author starts somewhere.

Sometimes, the biggest obstacle isn''t the publishing process itself. It''s not knowing what to ask or feeling that a question might be too basic.

But asking questions is part of becoming an informed author.

Whether it''s about editing, publishing costs, ISBNs, or your rights as an author, your questions matter.

What''s one publishing question you''ve been hesitant to ask?

Let''s open the conversation.

Knowledge First. Choice Always.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#PublishingEducation #Authors #SelfPublishing #WritingCommunity' where post_id = new_id and platform = 'LinkedIn';
  update public.captions set body = 'When you''re new to publishing, it''s easy to feel like you should already know certain things.

You might wonder about ISBNs, editing, copyright, publishing costs, or what happens after your manuscript is finished.

Sometimes, you might even hesitate to ask because you think your question is too basic.

But here''s something worth remembering: There are no foolish questions when you''re learning something new.

Every author starts somewhere. Understanding the publishing process takes time, and asking questions is one of the best ways to make informed decisions about your book.

You don''t have to know everything before you begin. You just need to be willing to learn.

So let''s open the conversation.

What''s one publishing question you''ve been afraid to ask?

Share it in the comments. Your question might help another author find the answer they''ve been looking for, too.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing' where post_id = new_id and platform = 'Substack';
  insert into public.materials (post_id, label, url, position) values (new_id, '120426 - Post 2.png', 'https://drive.google.com/file/d/1E-5jLGE87FcITpojcethqp3LlorP39h8/view?usp=drive_link', 0);
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (4, '2026-12-05', 'Morning', 'Posted', 'Your manuscript is finished. What would help you know it’s ready for the next step?', 'Talk about the jump from finishing the draft to deciding what kind of review it needs.', 'Recognition', 'Question graphic', 'Send me a message', 'Pathway 2: Manuscript Foundation', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  update public.captions set body = 'Your manuscript is finished. But how do you know it''s ready for the next step?

Finishing your draft is a wonderful milestone, but it doesn''t always mean the manuscript is ready for publication.

Maybe it needs another round of revisions. Perhaps it would benefit from a professional review or a closer look at its structure, clarity, and flow.

Knowing what kind of review your manuscript needs can help you understand what comes next.

You don''t have to figure it all out on your own.

If you''ve finished your manuscript and aren''t sure what to do next, send me a message. Let''s talk about it!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #ManuscriptDevelopment #AuthorJourney #WritingCommunity #PublishingJourney' where post_id = new_id and platform = 'Facebook';
  update public.captions set body = 'Your manuscript is finished. But how do you know it''s ready for the next step?

Finishing your draft is a wonderful milestone, but it doesn''t always mean the manuscript is ready for publication.

Maybe it needs another round of revisions. Perhaps it would benefit from a professional review or a closer look at its structure, clarity, and flow.

Knowing what kind of review your manuscript needs can help you understand what comes next.

You don''t have to figure it all out on your own.

If you''ve finished your manuscript and aren''t sure what to do next, send me a message. Let''s talk about it!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #ManuscriptDevelopment #AuthorJourney #WritingCommunity #PublishingJourney' where post_id = new_id and platform = 'Instagram';
  update public.captions set body = 'Completing your manuscript is a significant achievement. But how do you know it''s ready for the next step?

A finished draft may still need revisions, structural improvements, or professional review before moving into production.

Understanding what your manuscript needs is an important part of preparing it for publication.

Before moving forward, take the time to evaluate your work and identify the kind of support that would be most helpful.

Have a finished manuscript but aren''t sure what comes next? Feel free to send me a message.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#ManuscriptDevelopment #Publishing #Authors #WritingCommunity' where post_id = new_id and platform = 'LinkedIn';
  update public.captions set body = 'Finishing your manuscript is a wonderful accomplishment. You''ve put in the time, effort, and dedication to bring your ideas together.

But once the last page is written, another important question comes up:

How do you know your manuscript is ready for the next step?

A completed draft and a publication-ready manuscript aren''t necessarily the same thing.

Your work may need another round of revisions. It might benefit from a closer look at its structure, clarity, and flow. Depending on the manuscript, a professional review may help identify areas that need attention before moving forward.

The important thing is understanding what your manuscript actually needs rather than rushing into the next stage.

Every book is different, and the right next step starts with knowing where your manuscript stands.

You don''t have to figure everything out at once. Take the time to understand your options and make informed decisions about your work.

Not sure whether your manuscript is ready for the next step?

Send us a message. We''d be happy to start a conversation.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing' where post_id = new_id and platform = 'Substack';
  insert into public.materials (post_id, label, url, position) values (new_id, '120526 - Post 1.png', 'https://drive.google.com/file/d/1BsKtNKChLtgZWUAoeslwu7F85AOrhiyO/view?usp=drive_link', 0);
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (5, '2026-12-05', 'Evening', 'Scheduled', 'You’re carrying a dream that matters and making business decisions you were never trained to make. Which decision feels heaviest right now?', 'Evening post. Acknowledge the weight of being both the writer and the decision-maker. Encourage, don’t rush.', 'Recognition', 'Text post', 'Send me a message', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  update public.captions set body = 'You''re carrying a dream that matters and making business decisions you were never trained to make.

You started with an idea, a message, or a story you wanted to share. But somewhere along the way, you discovered that bringing a book to life involves much more than writing.

There are decisions about editing, publishing, costs, rights, and everything in between.

And sometimes, it can feel like you''re expected to know it all while still trying to protect the heart of your story.

Take a breath. You don''t have to make every decision today, and you don''t have to figure everything out at once.

If there''s a publishing decision weighing on your mind, send me a message. Sometimes, talking it through is a good place to start.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #WritingCommunity #PublishingDecisions #AspiringAuthors' where post_id = new_id and platform = 'Facebook';
  update public.captions set body = 'You''re carrying a dream that matters and making business decisions you were never trained to make.

You started with an idea, a message, or a story you wanted to share. But somewhere along the way, you discovered that bringing a book to life involves much more than writing.

There are decisions about editing, publishing, costs, rights, and everything in between.

And sometimes, it can feel like you''re expected to know it all while still trying to protect the heart of your story.

Take a breath. You don''t have to make every decision today, and you don''t have to figure everything out at once.

If there''s a publishing decision weighing on your mind, send me a message. Sometimes, talking it through is a good place to start.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #WritingCommunity #PublishingDecisions #AspiringAuthors' where post_id = new_id and platform = 'Instagram';
  update public.captions set body = 'Writing a book is one thing. Navigating the business decisions that come with publishing it is another.

Authors often find themselves making decisions about editing, production, publishing costs, contracts, rights, and distribution without having had the opportunity to learn how these areas work.

It''s a lot to carry, especially when your book represents something meaningful to you.

But you don''t have to make every decision at once. Taking the time to understand your options can help you move forward with greater confidence.

What''s one publishing decision that feels particularly challenging right now?

If you''d rather talk it through, feel free to send me a message.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#AuthorJourney #PublishingIndustry #AuthorEducation #SelfPublishing' where post_id = new_id and platform = 'LinkedIn';
  update public.captions set body = 'You''re carrying a dream that matters. But along with that dream come business decisions you may never have been trained to make.

You started with an idea, a message, or a story you wanted to share with the world.

Then you began discovering everything involved in bringing that book to life.

Editing. Formatting. Cover design. Publishing costs. Contracts. Rights. Distribution.

Suddenly, you''re not just the writer anymore. You''re also the person expected to make decisions about the business side of publishing.

And that can feel overwhelming.

You may wonder whether you''re choosing the right services, spending your money wisely, or understanding what you''re agreeing to.

Here''s something worth remembering: You don''t have to know everything, and you don''t have to make every decision today.

Give yourself room to learn. Ask questions. Understand your options before committing to something.

Your dream deserves care, and so do the decisions that help bring it to life.

Let''s talk about it.

Which publishing decision feels heaviest for you right now?

If you''d prefer to discuss it privately, send us a message.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing' where post_id = new_id and platform = 'Substack';
  insert into public.materials (post_id, label, url, position) values (new_id, '120526 - Post 2.png', 'https://drive.google.com/file/d/1DGzAZFJyc_ciKPUiGHLnaTkR3n3iELDn/view?usp=drive_link', 0);
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (6, '2026-12-06', 'Morning', 'Scheduled', '“Let the redeemed of the LORD say so.” (Psalm 107:2, KJV)', 'Sunday post. Encourage readers that a testimony is worth telling well. Close with: Who in your life needs to hear what God brought you through?', 'Faith', 'Scripture graphic', 'Share with someone', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  update public.captions set body = '“Let the redeemed of the LORD say so, whom he hath redeemed from the hand of the enemy.” — Psalm 107:2 (KJV)

Your story matters. Every testimony carries a reminder of God''s goodness, faithfulness, and the ways He has brought us through difficult seasons.

Sometimes, the very experience you hesitate to share is the one that could encourage someone else who is facing a similar struggle.

Your testimony doesn''t have to be perfect or extraordinary. It simply needs to be told with honesty and purpose.

Never underestimate how God can use your story to touch another life.

Who in your life needs to hear what God brought you through?

Share this with someone who needs the encouragement today. ❤️

#KeysOnFirePublishing #FaithAndWriting #ChristianAuthors #YourStoryMatters #Testimony' where post_id = new_id and platform = 'Facebook';
  update public.captions set body = '“Let the redeemed of the LORD say so, whom he hath redeemed from the hand of the enemy.” — Psalm 107:2 (KJV)

Your story matters. Every testimony carries a reminder of God''s goodness, faithfulness, and the ways He has brought us through difficult seasons.

Sometimes, the very experience you hesitate to share is the one that could encourage someone else who is facing a similar struggle.

Your testimony doesn''t have to be perfect or extraordinary. It simply needs to be told with honesty and purpose.

Never underestimate how God can use your story to touch another life.

Who in your life needs to hear what God brought you through?

Share this with someone who needs the encouragement today. ❤️

#KeysOnFirePublishing #FaithAndWriting #ChristianAuthors #YourStoryMatters #Testimony' where post_id = new_id and platform = 'Instagram';
  update public.captions set body = '“Let the redeemed of the LORD say so, whom he hath redeemed from the hand of the enemy.” — Psalm 107:2 (KJV)

Every testimony has a story worth telling.

The experiences we''ve walked through, the lessons we''ve learned, and the challenges we''ve overcome can become a source of encouragement for someone else.

Your story doesn''t need to be perfect to make a difference. Sometimes, sharing what God has brought you through is exactly what another person needs to hear.

Never underestimate the value of your testimony.

Who in your life needs to hear what God brought you through?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#ChristianAuthors #FaithAndWriting #Testimony #PurposeDrivenWriting' where post_id = new_id and platform = 'LinkedIn';
  update public.captions set body = '# Your Testimony Is Worth Telling

“Let the redeemed of the LORD say so, whom he hath redeemed from the hand of the enemy;”

Psalm 107:2 (KJV)

Every person has a story. Some chapters are filled with joy, while others carry seasons of uncertainty, loss, struggle, and lessons we never expected to learn.

But through it all, God has been faithful.

Sometimes, we underestimate the power of sharing what we''ve been through. We may think our experiences are too personal, too ordinary, or not significant enough to tell.

But your testimony matters.

The story of how God carried you through a difficult season may be the encouragement someone else is praying for. The lesson you learned may help another person find hope. The words you share may remind someone that they are not alone.

You don''t need a perfect story. You simply need the willingness to tell it honestly and with purpose.

And if you''ve ever considered putting your testimony into a book, remember that preserving your story can allow its message to reach people beyond the conversations you have today.

A question to reflect on:

Who in your life needs to hear what God brought you through?

Your story may be more meaningful to someone else than you realize.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing' where post_id = new_id and platform = 'Substack';
  insert into public.materials (post_id, label, url, position) values (new_id, '120626 - Post 1.png', 'https://drive.google.com/file/d/1VW6SLQBLc8zPTDV78rs7_9DuTNkTcSkM/view?usp=drive_link', 0);
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (7, '2026-12-06', 'Evening', 'Scheduled', 'Knowledge First. Choice Always.™ What does that mean for your book?', 'Evening post. Barbara explains the motto in her own words: authors learn how a decision works before spending money on it.', 'Publishing Practices', 'Story post', 'Comment your question', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  update public.captions set body = 'Knowledge First. Choice Always. What does that mean for your book?

For me, it means that every author deserves to understand what they''re paying for before making a publishing decision.

You should know what a service includes, why it matters, what it costs, and what you can expect in return.

Publishing is a journey filled with important decisions. You shouldn''t feel pressured to say yes to something you don''t fully understand.

My goal is to help authors become informed, confident decision-makers so they can choose the path that works best for their book, their goals, and their budget.

Because your book is important, and so are the decisions you make along the way.

What publishing decision would you like to understand better?

Leave your question in the comments!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #KnowledgeFirstChoiceAlways #AuthorEducation #PublishingJourney #SelfPublishing' where post_id = new_id and platform = 'Facebook';
  update public.captions set body = 'Knowledge First. Choice Always. What does that mean for your book?

For me, it means that every author deserves to understand what they''re paying for before making a publishing decision.

You should know what a service includes, why it matters, what it costs, and what you can expect in return.

Publishing is a journey filled with important decisions. You shouldn''t feel pressured to say yes to something you don''t fully understand.

My goal is to help authors become informed, confident decision-makers so they can choose the path that works best for their book, their goals, and their budget.

Because your book is important, and so are the decisions you make along the way.

What publishing decision would you like to understand better?

Leave your question in the comments!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #KnowledgeFirstChoiceAlways #AuthorEducation #PublishingJourney #SelfPublishing' where post_id = new_id and platform = 'Instagram';
  update public.captions set body = 'Knowledge First. Choice Always.

It''s more than a motto. It''s the principle behind how I believe authors should approach publishing.

Before investing in a service, authors deserve to understand what it does, why it matters, what it costs, and what they''re agreeing to.

An informed decision is a better starting point than making a commitment simply because someone says it''s the next step.

Every book has different needs, and every author deserves the opportunity to understand their options before choosing a direction.

That''s what Knowledge First. Choice Always. means to me.

What''s one publishing decision you''d like to understand better?

I''d love to hear your questions.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#PublishingEducation #AuthorJourney #SelfPublishing #KeysOnFirePublishing' where post_id = new_id and platform = 'LinkedIn';
  update public.captions set body = '# Knowledge First. Choice Always. What Does That Mean for Your Book?

Knowledge First. Choice Always.

It''s more than a motto. It''s the principle behind how I believe authors should approach publishing.

When you''re preparing to publish a book, you''ll encounter many services, recommendations, and decisions. Some may be necessary for your particular project, while others may not be the right fit.

But how can you make a good decision if you don''t fully understand what you''re agreeing to?

I believe authors deserve to know what they''re paying for before making a commitment.

That means understanding:

- What a service does: What exactly will be done for your book?
- Why it matters: Does your manuscript actually need it?
- What it costs: Are you clear about the price and any additional expenses?
- What you receive: What will be delivered, and what will you own or control afterward?

These questions aren''t about questioning every person you work with. They''re about making sure you understand your options.

Your book represents your time, your ideas, and often a message that means a great deal to you.

You deserve to make decisions with clarity rather than feeling pressured to move forward without understanding the details.

That''s what Knowledge First. Choice Always. means to me.

Let''s talk about it.

What''s one publishing decision you wish someone had explained to you before you made it?

Share your question in the comments. It may be something another author wants to understand, too.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing' where post_id = new_id and platform = 'Substack';
  insert into public.materials (post_id, label, url, position) values (new_id, '120626 - Post 2.png', 'https://drive.google.com/file/d/1LCSyrDlIiKTFl-NNPi9rpD2NpEpUleUQ/view?usp=drive_link', 0);
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (8, '2026-12-07', 'Morning', 'Scheduled', 'When five people give you five different answers, what helps you know which advice fits your book?', 'Acknowledge conflicting advice. Offer one way to sort it: does this advice fit my book, my readers, and my budget?', 'Recognition', 'Question graphic', 'Comment your question', 'Pathway 1: The Publishing Landscape', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  update public.captions set body = 'When five people give you five different answers, what helps you know which advice fits your book?

Publishing advice can come from everywhere. Other authors, friends, online groups, publishing professionals, and even social media.

Sometimes, their recommendations don''t agree. And that can leave you wondering which direction to take.

Here''s a simple place to start. Before following any advice, ask yourself:

📖 Does this fit my book?
👥 Does this make sense for my intended readers?
💰 Does it work with my budget?

Remember, what works for one author may not necessarily be the right choice for another.

Your book has its own purpose, audience, and goals. Take the time to understand your options before making a decision.

Have you ever received conflicting publishing advice? What''s the biggest question you''re trying to figure out?

Share it in the comments. We''d love to hear from you!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #AuthorJourney #PublishingAdvice #SelfPublishing #AuthorEducation' where post_id = new_id and platform = 'Facebook';
  update public.captions set body = 'When five people give you five different answers, what helps you know which advice fits your book?

Publishing advice can come from everywhere. Other authors, friends, online groups, publishing professionals, and even social media.

Sometimes, their recommendations don''t agree. And that can leave you wondering which direction to take.

Here''s a simple place to start. Before following any advice, ask yourself:

📖 Does this fit my book?
👥 Does this make sense for my intended readers?
💰 Does it work with my budget?

Remember, what works for one author may not necessarily be the right choice for another.

Your book has its own purpose, audience, and goals. Take the time to understand your options before making a decision.

Have you ever received conflicting publishing advice? What''s the biggest question you''re trying to figure out?

Share it in the comments. We''d love to hear from you!


🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #AuthorJourney #PublishingAdvice #SelfPublishing #AuthorEducation' where post_id = new_id and platform = 'Instagram';
  update public.captions set body = 'When five people give you five different answers, how do you know which advice is right for your book?

Authors receive recommendations from many sources. Other writers, publishing professionals, online communities, and friends may all have different perspectives.

But not every recommendation will fit your particular project.

Before following advice, consider three questions:

1. Does this fit my book?
2. Does it make sense for my intended readers?
3. Does it work within my budget?

A publishing decision should be based on your book''s needs and goals, not simply on what worked for someone else.

Learning to evaluate your options is an important part of becoming an informed author.

Have you ever received conflicting publishing advice? How did you decide which direction to take?

I''d love to hear your experience.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingEducation #AuthorJourney #SelfPublishing #WritingCommunity' where post_id = new_id and platform = 'LinkedIn';
  update public.captions set body = '# When Everyone Has Different Publishing Advice, Whose Should You Follow?

When you''re preparing to publish a book, advice can come from just about everywhere.

Other authors share their experiences. Friends offer suggestions. Online communities recommend different services, and publishing professionals may have their own approaches.

Sometimes, you''ll hear five different answers to the same question.

So how do you know which advice actually fits your book?

The first thing to remember is that every book is different.

What worked for another author may not necessarily work for your manuscript, your intended readers, or your publishing goals.

Before following a recommendation, take a moment to consider three things.

1. Does this fit my book?

Every manuscript has different needs. A recommendation should make sense for the type of book you''re creating and where you are in the publishing process.

2. Does this make sense for my readers?

Think about the people you want to reach. Will this decision help you present your message in a way that serves those readers?

3. Does it work with my budget?

Publishing involves financial decisions. Understanding the costs and considering your available resources can help you determine whether a recommendation is realistic for you.

You don''t have to follow every piece of advice you receive.

Listen, ask questions, compare your options, and take the time to understand why a particular recommendation is being made.

The goal isn''t to find the most popular answer. It''s to make an informed decision that fits your book.

Let''s open the conversation.

Have you ever received conflicting publishing advice? What helped you decide which direction to take?

Share your experience or question in the comments. Another author may be facing the same situation.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing' where post_id = new_id and platform = 'Substack';
  insert into public.materials (post_id, label, url, position) values (new_id, '120726 - Post 1.png', 'https://drive.google.com/file/d/1lZzqu-h_C7slT8Fu1lnaT8IsGc9da9H3/view?usp=drive_link', 0);
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (9, '2026-12-07', 'Evening', 'Scheduled', 'Four questions to ask about every publishing service', 'Evening post. The four questions: What does it do? Why might it matter for my book? What does it cost? What will I own or control afterward?', 'Publishing Practices', 'Checklist graphic', 'Save this post', 'Pathway 1: The Publishing Landscape', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  update public.captions set body = 'Before paying for any publishing service, make sure you understand what you''re getting.

Whether it''s editing, formatting, cover design, or distribution, there are four questions every author should ask:

📌 1. What does it do?
Understand exactly what the service includes.

📌 2. Why might it matter for my book?
Know how it supports your manuscript and publishing goals.

📌 3. What does it cost?
Understand the price and whether there are any additional expenses.

📌 4. What will I own or control afterward?
Know what files, rights, accounts, and decisions remain in your hands.

You deserve to understand what you''re paying for before making a commitment.

Keep these four questions handy the next time you consider a publishing service.

Save this post so you can refer to it later!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingTips #AuthorEducation #SelfPublishing #AuthorJourney' where post_id = new_id and platform = 'Facebook';
  update public.captions set body = 'Before paying for any publishing service, make sure you understand what you''re getting.

Whether it''s editing, formatting, cover design, or distribution, there are four questions every author should ask:

📌 1. What does it do?
Understand exactly what the service includes.

📌 2. Why might it matter for my book?
Know how it supports your manuscript and publishing goals.

📌 3. What does it cost?
Understand the price and whether there are any additional expenses.

📌 4. What will I own or control afterward?
Know what files, rights, accounts, and decisions remain in your hands.

You deserve to understand what you''re paying for before making a commitment.

Keep these four questions handy the next time you consider a publishing service.

Save this post so you can refer to it later!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingTips #AuthorEducation #SelfPublishing #AuthorJourney' where post_id = new_id and platform = 'Instagram';
  update public.captions set body = 'Considering a publishing service? Before making a commitment, take the time to ask four important questions.

1. What does it do?
Understand exactly what the service delivers.

2. Why might it matter for my book?
Determine whether it supports your manuscript and publishing goals.

3. What does it cost?
Clarify the price and any additional expenses.

4. What will I own or control afterward?
Understand what files, rights, accounts, and decisions remain under your control.

These questions can help authors evaluate their options and make more informed publishing decisions.

The goal isn''t simply to find a service. It''s to understand what you''re agreeing to.

Save these questions for your next publishing conversation.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingEducation #AuthorResources #SelfPublishing #PublishingIndustry' where post_id = new_id and platform = 'LinkedIn';
  update public.captions set body = 'Four Questions Every Author Should Ask Before Paying for a Publishing Service

Publishing a book involves many services. You may need editing, formatting, cover design, distribution, or other forms of professional support.

But before paying for any service, it''s important to understand exactly what you''re getting.

A service may sound helpful, but how do you know whether it''s right for your book?

Here are four questions every author should ask.

1. What does it do?

Start by understanding what the service actually includes.

If you''re paying for editing, what level of editing will be provided? If you''re paying for formatting, does it cover the print version, ebook version, or both?

Don''t assume that every service includes the same deliverables.

2. Why might it matter for my book?

Not every service is necessary for every manuscript.

Consider how the service supports your book, your readers, and your publishing goals.

Understanding its purpose can help you determine whether it''s something your project actually needs.

3. What does it cost?

Ask for a clear breakdown of the price.

Are there additional charges? Are revisions included? Could there be extra costs if the scope of work changes?

Knowing the financial commitment ahead of time helps you plan your publishing budget.

4. What will I own or control afterward?

This is an important question that authors shouldn''t overlook.

Find out what files will be delivered, who controls the relevant accounts, and what rights or responsibilities you''ll retain.

Understanding these details can help you make informed decisions about your book beyond the initial service.

Knowledge Before Commitment

You don''t have to be an expert in every part of publishing. But you deserve to understand the services you''re paying for.

Asking questions isn''t being difficult. It''s part of being an informed author.

Keep these four questions nearby whenever you''re considering a publishing service.

Which of these four questions do you think authors overlook most often?

Share your thoughts in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing' where post_id = new_id and platform = 'Substack';
  insert into public.materials (post_id, label, url, position) values (new_id, '120726 - Post 2.png', 'https://drive.google.com/file/d/1J9rQwojOs4eYQ5DoeU1gufq4_xyjXDK-/view?usp=drive_link', 0);
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (10, '2026-12-08', 'Morning', 'Work in Progress', 'Traditional, hybrid, assisted, or DIY. Who does the work, who pays, and who makes the decisions?', 'Give readers three questions to bring to any publishing conversation.', 'Publishing Practices', 'Checklist graphic', 'Save this post', 'Pathway 1: The Publishing Landscape', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (11, '2026-12-08', 'Evening', 'Work in Progress', 'Which parts of publishing do you want to do yourself, which do you want to learn, and which do you want to hire out?', 'Evening post. Show that authors don’t have to choose between doing everything and paying for everything.', 'Brand New Day', 'Question graphic', 'Comment your question', 'Complete Academy', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (12, '2026-12-09', 'Morning', 'Work in Progress', 'Before you pay, what would you want to see first?', 'Name the pressure to pay before knowing what the work includes. Suggest what an author can reasonably ask to see: a written scope of work, a timeline, and what is not included. Teach; do not criticize other publishers.', 'Publishing Practices', 'Checklist graphic', 'Save this post', 'Pathway 4: Contracts, Rights & Red Flags', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (13, '2026-12-09', 'Evening', 'Work in Progress', 'Does your publishing package include something you’ve already done yourself?', 'Evening post. A bundle can include services the author already handled. Encourage readers to compare the list to what they have finished.', 'Publishing Practices', 'Question graphic', 'Save this post', 'Pathway 4: Contracts, Rights & Red Flags', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (14, '2026-12-10', 'Morning', 'Work in Progress', 'What does your publishing quote cover, and what could cost extra?', 'Use revision rounds or file changes as the concrete example.', 'Publishing Practices', 'Question graphic', 'Comment your question', 'Pathway 3: Editing, Formatting & Production', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (15, '2026-12-10', 'Evening', 'Work in Progress', 'When someone tells you your book is perfect, what else do you need to hear?', 'Evening post. Encouragement is a gift, and it should come with a clear explanation of the work, the timing, and your choices. Teach; do not criticize anyone.', 'Publishing Practices', 'Text post', 'Comment your question', 'Pathway 2: Manuscript Foundation', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (16, '2026-12-11', 'Morning', 'Work in Progress', 'Who is coordinating the handoffs between your editor, designer, and formatter?', 'Show how an author can become the project manager without realizing it. Ask readers who keeps the pieces moving.', 'Publishing Practices', 'Story post', 'Comment your question', 'Pathway 3: Editing, Formatting & Production', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (17, '2026-12-11', 'Evening', 'Work in Progress', 'Is your publishing timeline set by what your book needs, or by someone else’s deadline?', 'Evening post. A rushed schedule can leave the manuscript, cover, or interior unfinished. Invite readers to name what deserves more time.', 'Publishing Practices', 'Question graphic', 'Comment your question', 'Pathway 3: Editing, Formatting & Production', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (18, '2026-12-12', 'Morning', 'Not Started', 'Before you sign, can you explain in your own words what you keep and what you’re granting?', 'Invite authors to name the terms they would want explained aloud.', 'Publishing Practices', 'Question graphic', 'Comment your question', 'Pathway 4: Contracts, Rights & Red Flags', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (19, '2026-12-12', 'Evening', 'Not Started', 'If you ever wanted to end your publishing agreement, do you know how?', 'Evening post. Encourage readers to find the section on ending the agreement before they sign. General education, not legal advice.', 'Publishing Practices', 'Question graphic', 'Save this post', 'Pathway 4: Contracts, Rights & Red Flags', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (20, '2026-12-13', 'Morning', 'Not Started', '“For which of you, intending to build a tower, sitteth not down first, and counteth the cost, whether he have sufficient to finish it?” (Luke 14:28, KJV)', 'Sunday post. Connect counting the cost with understanding a publishing decision before committing to it. Close with: What would you want to know before you begin building?', 'Faith', 'Scripture graphic', 'Share with someone', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (21, '2026-12-13', 'Evening', 'Not Started', 'Your book deserves a publishing pathway that fits.', 'Evening post. Name the five things that shape a good plan: readiness, purpose, audience, budget, and long-term goals. Ask: Which one haven’t you thought about yet?', 'Brand New Day', 'Checklist graphic', 'Comment your question', 'Complete Academy', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (22, '2026-12-14', 'Morning', 'Not Started', 'Why I started Keys On Fire Publishing', 'Barbara tells her own story on camera, in her own words: three years of learning publishing the hard way and the money lost along the way. Keep it under 90 seconds. Close with: What publishing mistake do you most want to avoid?', 'Publishing Practices', 'Short video (Barbara)', 'Send me a message', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (23, '2026-12-14', 'Evening', 'Not Started', 'If a publisher promised to answer one question with complete honesty, what would you ask?', 'Evening post. Pure engagement. Collect every answer for January posts.', 'Recognition', 'Question graphic', 'Comment your question', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (24, '2026-12-15', 'Morning', 'Not Started', 'Your book is listed for sale. Who can see the sales reports, and where do the payments go?', 'Begin with the worry of seeing a listing and wondering about payment. Use a real example only if Barbara has verified it; otherwise frame it as “Imagine…”', 'Publishing Practices', 'Question graphic', 'Comment your question', 'Barbara to confirm', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (25, '2026-12-15', 'Evening', 'Not Started', 'Who has the login to the accounts where your book is sold?', 'Evening post. Encourage authors to know who has access to their sales and distribution accounts, and to keep their own records.', 'Publishing Practices', 'Question graphic', 'Save this post', 'Barbara to confirm', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (26, '2026-12-16', 'Morning', 'Not Started', 'Rights, licensing, exclusivity, ending an agreement. Which of these would you want explained in plain language?', 'Explain each term in one plain sentence. General education, not legal advice. Barbara approves the wording before posting.', 'Publishing Practices', 'Checklist graphic', 'Save this post', 'Pathway 4: Contracts, Rights & Red Flags', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (27, '2026-12-16', 'Evening', 'Not Started', 'Do you know how your royalties are figured and when they’re paid?', 'Evening post. Invite authors to find the royalty section of their agreement and ask about anything unclear. General education, not legal advice.', 'Publishing Practices', 'Question graphic', 'Comment your question', 'Pathway 4: Contracts, Rights & Red Flags', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (28, '2026-12-17', 'Morning', 'Not Started', 'Who approves changes to the words that carry your story?', 'Use a testimony or personal passage to start a conversation about editing and the author’s voice.', 'Publishing Practices', 'Story post', 'Comment your question', 'Pathway 3: Editing, Formatting & Production', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (29, '2026-12-17', 'Evening', 'Not Started', '“Commit thy works unto the LORD, and thy thoughts shall be established.” (Proverbs 16:3, KJV)', 'Evening post. Midweek encouragement. Close with: What work are you committing to the Lord this season?', 'Faith', 'Scripture graphic', 'Share with someone', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (30, '2026-12-18', 'Morning', 'Not Started', 'Would a stranger know what your book is about from the cover alone?', 'Talk about covers and interiors that earn a reader’s trust and fit the message.', 'Publishing Practices', 'Question graphic', 'Comment your question', 'Pathway 3: Editing, Formatting & Production', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (31, '2026-12-18', 'Evening', 'Not Started', 'Whose name is listed as the publisher on your book’s ISBN?', 'Evening post. Explain in plain words why it matters who is listed as publisher. Barbara approves the wording before posting.', 'Publishing Practices', 'Question graphic', 'Comment your question', 'Barbara to confirm', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (32, '2026-12-19', 'Morning', 'Not Started', 'If you ask for a change after the proof, who makes it and what does it cost?', 'Use a layout problem that shows up in print as the example.', 'Publishing Practices', 'Question graphic', 'Save this post', 'Pathway 3: Editing, Formatting & Production', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (33, '2026-12-19', 'Evening', 'Not Started', 'Once your book is published, who holds the final files?', 'Evening post. Explain why authors want copies of their final interior and cover files, and how that helps with updates later.', 'Publishing Practices', 'Question graphic', 'Save this post', 'Pathway 3: Editing, Formatting & Production', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (34, '2026-12-20', 'Morning', 'Not Started', '“Without counsel purposes are disappointed: but in the multitude of counsellors they are established.” (Proverbs 15:22, KJV)', 'Sunday post. Encourage readers to seek trusted counsel and to understand the advice they receive. Close with: Whose counsel do you trust with your book?', 'Faith', 'Scripture graphic', 'Share with someone', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (35, '2026-12-20', 'Evening', 'Not Started', 'What would it feel like to hold your finished book with peace?', 'Evening post. Picture holding the book knowing it was handled with excellence, integrity, and purpose, ready for the readers God placed on your heart.', 'Brand New Day', 'Text post', 'Comment your question', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (36, '2026-12-21', 'Morning', 'Not Started', 'When you hold the first proof, what will tell you the book is ready?', 'Help readers picture a polished book that still sounds like them.', 'Brand New Day', 'Question graphic', 'Comment your question', 'Pathway 3: Editing, Formatting & Production', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (37, '2026-12-21', 'Evening', 'Not Started', 'You asked. Barbara answers.', 'Evening post. Barbara answers one real question from the comments on camera, under 90 seconds. Name the person only with their permission.', 'Recognition', 'Short video (Barbara)', 'Comment your question', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (38, '2026-12-22', 'Morning', 'Not Started', 'When your book is live, who are the first readers you hope will find it?', 'Ask where those readers already gather and how the author could reach them.', 'Brand New Day', 'Question graphic', 'Comment your question', 'Pathway 5: Building Your Author Platform', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (39, '2026-12-22', 'Evening', 'Not Started', 'Your book is live. What keeps it in front of readers next month?', 'Evening post. Distribution, visibility, and ongoing promotion still take attention after launch day.', 'Brand New Day', 'Question graphic', 'Comment your question', 'Pathway 6: The Author Growth Blueprint', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (40, '2026-12-23', 'Morning', 'Not Started', 'What part of your message do you want your readers to hear in your own voice?', 'Invite readers to name the passage they would protect most.', 'Brand New Day', 'Text post', 'Comment your question', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (41, '2026-12-23', 'Evening', 'Not Started', 'Can you name the steps from manuscript to launch, in order?', 'Evening post. Show the general order from editing to production to release, as Barbara teaches it. Barbara confirms the steps before posting.', 'Brand New Day', 'Checklist graphic', 'Save this post', 'Pathway 3: Editing, Formatting & Production', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (42, '2026-12-24', 'Morning', 'Not Started', '“This shall be written for the generation to come.” (Psalm 102:18, KJV)', 'Christmas Eve. Families gather and tell stories. Ask: Whose story in your family deserves to be written down? A gentle nod to Legacy Preservation; no selling.', 'Faith', 'Scripture graphic', 'Share with someone', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (43, '2026-12-25', 'Morning', 'Not Started', '“Write the vision, and make it plain upon tables, that he may run that readeth it.” (Habakkuk 2:2, KJV)', 'Christmas Day. Use this caption exactly: This season we remember that God sent His Word to dwell among us. Some of you have spent years carrying a word He placed on your heart: a testimony, a lesson, a story of how He brought you through. [Verse] If your manuscript is finished, or still waiting to be finished, rest in this today. The message matters. The next steps can wait until after Christmas dinner. Merry Christmas from all of us at Keys On Fire Publishing. Unlocking Truth, Igniting Hearts™', 'Faith', 'Scripture graphic', 'None', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (44, '2026-12-26', 'Morning', 'Not Started', 'What would change if you understood every step before committing to it?', 'Show how knowing what a service delivers gives the author more room to choose.', 'Brand New Day', 'Question graphic', 'Explore the Academy (link)', 'Complete Academy', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (45, '2026-12-26', 'Evening', 'Not Started', 'Publish your book. Be prepared to steward it.', 'Evening post. Authors care for their book after launch: their rights, royalties, accounts, platform, and responsibilities. Ask: What does caring for your book look like after launch day?', 'Brand New Day', 'Text post', 'Comment your question', 'Pathway 6: The Author Growth Blueprint', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (46, '2026-12-27', 'Morning', 'Not Started', '“So teach us to number our days, that we may apply our hearts unto wisdom.” (Psalm 90:12, KJV)', 'Sunday post as the year closes. Encourage readers to spend the coming year wisely on the work God placed on their hearts. Close with: What do you want to do with the days God gives you in 2027?', 'Faith', 'Scripture graphic', 'Share with someone', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (47, '2026-12-28', 'Morning', 'Not Started', 'If your book launched tomorrow, where would you tell people to find it?', 'Talk about having a place to connect with readers before launch day, such as an author page, an email list, or a church or community group. Ask readers where their people already gather.', 'Brand New Day', 'Question graphic', 'Comment your question', 'Pathway 5: Building Your Author Platform', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (48, '2026-12-29', 'Morning', 'Not Started', 'What do you want to be able to do with your book a year after launch?', 'Ask readers to picture updating files, ordering copies, or checking reports.', 'Brand New Day', 'Question graphic', 'Explore the Academy (link)', 'Pathway 6: The Author Growth Blueprint', 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (49, '2026-12-30', 'Morning', 'Not Started', 'Looking back on 2026, what did you finish that you never thought you would?', 'Year-end reflection. Celebrate finished work of any size.', 'Brand New Day', 'Text post', 'Comment your question', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (50, '2026-12-31', 'Morning', 'Not Started', 'If your manuscript is still on your computer, which decision keeps you coming back to it?', 'Morning post. Close the year with one question readers can carry into January.', 'Year-End Bridge', 'Question graphic', 'Comment your question', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
do $post$ declare new_id uuid; begin
insert into public.posts (post_number, post_date, time_slot, status, opening_line, direction, theme, format, call_to_action, pathway, approval)
values (51, '2026-12-31', 'Evening', 'Not Started', 'A new year is a good time to make a decision you’ve been putting off.', 'Evening post. Use this caption exactly: If your manuscript has been sitting on your computer, you don’t have to figure out every step at once. Start by understanding one decision: what kind of review your book needs, what a publishing quote should include, or what you keep when you sign. Knowledge First. Choice Always.™ Drop your question in the comments. I’ll answer as many as I can in January. What’s the one publishing question you want answered this year?', 'Year-End Bridge', 'Text post', 'Comment your question', null, 'Pending')
on conflict (post_number) do nothing returning id into new_id;
if new_id is not null then
  null;
end if;
end $post$;
insert into public.reels (title, planned_date) select 'Traction', '2026-12-08' where not exists (select 1 from public.reels where title = 'Traction');
insert into public.reels (title, planned_date) select 'Manuscript Finished', '2026-12-09' where not exists (select 1 from public.reels where title = 'Manuscript Finished');
insert into public.reels (title, planned_date) select 'Pathway 2', '2026-12-10' where not exists (select 1 from public.reels where title = 'Pathway 2');
insert into public.reels (title, planned_date) select 'Is your resume ready', '2026-12-11' where not exists (select 1 from public.reels where title = 'Is your resume ready');
insert into public.reels (title, planned_date) select 'Before you pay and sign', '2026-12-13' where not exists (select 1 from public.reels where title = 'Before you pay and sign');
insert into public.reels (title, planned_date) select 'Your experience has value', '2026-12-14' where not exists (select 1 from public.reels where title = 'Your experience has value');
insert into public.reels (title, planned_date) select 'Who gets paid when your book sells', '2026-12-15' where not exists (select 1 from public.reels where title = 'Who gets paid when your book sells');
insert into public.reels (title, planned_date) select 'Where will your book actually be for sale', '2026-12-16' where not exists (select 1 from public.reels where title = 'Where will your book actually be for sale');
insert into public.reels (title, planned_date) select 'He was hired on the spot', '2026-12-17' where not exists (select 1 from public.reels where title = 'He was hired on the spot');
insert into public.reels (title, planned_date) select 'Count the cost', '2026-12-18' where not exists (select 1 from public.reels where title = 'Count the cost');
insert into public.reels (title, planned_date) select 'Pathway 1', '2026-12-19' where not exists (select 1 from public.reels where title = 'Pathway 1');
insert into public.reels (title, planned_date) select 'Key Ministries', '2026-12-20' where not exists (select 1 from public.reels where title = 'Key Ministries');
insert into public.reels (title, planned_date) select 'Is your business running on purpose', '2026-12-21' where not exists (select 1 from public.reels where title = 'Is your business running on purpose');
insert into public.reels (title, planned_date) select 'What does customer see', '2026-12-22' where not exists (select 1 from public.reels where title = 'What does customer see');
insert into public.reels (title, planned_date) select 'Hold it with peace', '2026-12-23' where not exists (select 1 from public.reels where title = 'Hold it with peace');
insert into public.reels (title, planned_date) select 'Holy Night', '2026-12-24' where not exists (select 1 from public.reels where title = 'Holy Night');
insert into public.reels (title, planned_date) select 'Joy to the world', '2026-12-25' where not exists (select 1 from public.reels where title = 'Joy to the world');
insert into public.reels (title, planned_date) select 'Academy', '2026-12-26' where not exists (select 1 from public.reels where title = 'Academy');
insert into public.reels (title, planned_date) select 'Your resume opened the door', '2026-12-28' where not exists (select 1 from public.reels where title = 'Your resume opened the door');
insert into public.reels (title, planned_date) select 'KOF Titles with Music', '2026-12-29' where not exists (select 1 from public.reels where title = 'KOF Titles with Music');
insert into public.reels (title, planned_date) select 'KOF titles', '2026-12-30' where not exists (select 1 from public.reels where title = 'KOF titles');
commit;

-- A quick check: you should see 51 posts and 21 reels.
select (select count(*) from public.posts) as posts, (select count(*) from public.reels) as reels;
