-- Content Hub: sync with the updated Excel sheet (Dec 12).
-- Run in Supabase: SQL Editor > New query > paste > Run.
-- Safe to run twice. It:
--   * sets every post's Status to match the sheet
--   * fills in captions ONLY where the caption box is still empty
--   * adds the graphic link ONLY where that link isn't on the post yet
--   * leaves approvals, comments, dates, reels and anything you typed in the app alone
begin;

-- Post 1
update public.posts set status = 'Posted' where post_number = 1 and status <> 'Posted';
update public.captions set body = $kof$You finished your manuscript. What happens after the last page?

First, take a moment to appreciate what you've accomplished. Finishing a manuscript takes time, patience, and dedication.

But once the writing is done, you might find yourself asking:

What's next? Does my manuscript need editing? How do I prepare it for publishing? Where do I even begin?

If you're asking these questions, you're not alone.

Every author's publishing journey starts somewhere, and it's okay not to have all the answers yet.

What's the biggest question on your mind now that your manuscript is finished?

Share it in the comments. Let's start a conversation!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV


#KeysOnFirePublishing #AuthorJourney #WritingCommunity #PublishingJourney #AspiringAuthors$kof$ where post_id = (select id from public.posts where post_number = 1) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$You finished your manuscript. What happens after the last page?

First, take a moment to appreciate what you've accomplished. Finishing a manuscript takes time, patience, and dedication.

But once the writing is done, you might find yourself asking:

What's next? Does my manuscript need editing? How do I prepare it for publishing? Where do I even begin?

If you're asking these questions, you're not alone.

Every author's publishing journey starts somewhere, and it's okay not to have all the answers yet.

What's the biggest question on your mind now that your manuscript is finished?

Share it in the comments. Let's start a conversation!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #AuthorJourney #WritingCommunity #PublishingJourney #AspiringAuthors$kof$ where post_id = (select id from public.posts where post_number = 1) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Finishing your manuscript is a major milestone. But what happens after the last page?

For many authors, completing the writing brings a new set of questions.

Does the manuscript need editing? What comes next? How do you prepare it for publication?

It's completely normal to feel uncertain about the next step.

Every publishing journey is different, and you don't have to figure everything out at once.

If you've finished your manuscript, what's the one question you'd like answered about what comes next?

Share it in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#Authors #PublishingJourney #WritingCommunity #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 1) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Finishing your manuscript is a milestone worth celebrating.

You've spent hours writing, revising, organizing your thoughts, and bringing your ideas to life. Now, you've reached the last page.

But what happens next?

For many authors, this is where a new set of questions begins.

Does the manuscript need editing? Is it ready for someone else to review? What should you prepare before publishing? How do you know which direction is right for your book?

It's perfectly normal not to have all the answers.

Completing your manuscript is one part of the journey. Understanding what comes next is another.

You don't have to make every decision today. Start by identifying what you need to learn and take the next step when you're ready.

Let's start with a question:

You've finished your manuscript. What's the biggest question on your mind about what happens next?

Share it in the comments. Your question might be one another author is trying to answer, too.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Keys On Fire Publishing

Barbara Wrench
Knowledge First. Choice Always.$kof$ where post_id = (select id from public.posts where post_number = 1) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 1), '120326 - Post 2.png', 'https://drive.google.com/file/d/1XNSh8lP2_2s-ZNIahPkWPGppNzCgeOS-/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 1) and url = 'https://drive.google.com/file/d/1XNSh8lP2_2s-ZNIahPkWPGppNzCgeOS-/view?usp=drive_link');
-- Post 2
update public.posts set status = 'Posted' where post_number = 2 and status <> 'Posted';
update public.captions set body = $kof$Editing levels, covers, formatting, ISBNs, copyright, pricing...

Publishing comes with a lot of unfamiliar terms, and it's completely normal if some of them feel overwhelming.

The good news? You don't have to understand everything at once. Each item can be learned one step at a time.

If you're working toward publishing a book, which of these topics would you like to understand better?

Drop your question in the comments. Let's talk about it!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #SelfPublishing #WritingCommunity #PublishingEducation$kof$ where post_id = (select id from public.posts where post_number = 2) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Editing levels, covers, formatting, ISBNs, copyright, pricing...

Publishing comes with a lot of unfamiliar terms, and it's completely normal if some of them feel overwhelming.

The good news? You don't have to understand everything at once. Each item can be learned one step at a time.

If you're working toward publishing a book, which of these topics would you like to understand better?

Drop your question in the comments. Let's talk about it!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #SelfPublishing #WritingCommunity #PublishingEducation$kof$ where post_id = (select id from public.posts where post_number = 2) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Publishing a book involves more than finishing a manuscript.

From editing and cover design to formatting, ISBNs, copyright, and pricing, authors face several decisions along the way.

You don't need to know everything from the beginning. Each part of the publishing process can be learned one step at a time.

Which part of publishing would you like to understand better?

Share your question in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#Publishing #Authors #SelfPublishing #AuthorEducation$kof$ where post_id = (select id from public.posts where post_number = 2) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Finishing your manuscript is a big accomplishment. But once the writing is done, a whole new set of decisions begins.

Editing levels, book covers, formatting, ISBNs, copyright, and pricing are just some of the things authors encounter when preparing to publish.

If these terms feel unfamiliar, you're not alone.

Publishing has many moving parts, and nobody expects you to know everything right away. The important thing is to understand what each step involves, why it matters, and what choices are available to you.

You can learn one thing at a time. You can ask questions. And you can take the time to make decisions that are right for your book.

Let's start with one question:

Which part of the publishing process would you like to understand better?

Share your question in the comments. It might be something another author has been wondering about, too.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 2) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 2), '120426 - Post 1.png', 'https://drive.google.com/file/d/1xLoY66PZtGoWVV0SjsPQApBaAyXcReHR/view?usp=sharing', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 2) and url = 'https://drive.google.com/file/d/1xLoY66PZtGoWVV0SjsPQApBaAyXcReHR/view?usp=sharing');
-- Post 3
update public.posts set status = 'Posted' where post_number = 3 and status <> 'Posted';
update public.captions set body = $kof$Have you ever held back a question because you thought you should already know the answer?

Maybe it's about ISBNs, editing, copyright, publishing costs, or what happens after your manuscript is finished.

Here's your reminder: There is no such thing as a foolish publishing question.

Every author starts somewhere, and asking questions is part of learning.

What's one publishing question you've been hesitant to ask?

Leave it in the comments. We'd love to hear from you!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #AuthorQuestions #WritingCommunity #SelfPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 3) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Have you ever held back a question because you thought you should already know the answer?

Maybe it's about ISBNs, editing, copyright, publishing costs, or what happens after your manuscript is finished.

Here's your reminder: There is no such thing as a foolish publishing question.

Every author starts somewhere, and asking questions is part of learning.

What's one publishing question you've been hesitant to ask?

Leave it in the comments. We'd love to hear from you!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #AuthorQuestions #WritingCommunity #SelfPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 3) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Every author starts somewhere.

Sometimes, the biggest obstacle isn't the publishing process itself. It's not knowing what to ask or feeling that a question might be too basic.

But asking questions is part of becoming an informed author.

Whether it's about editing, publishing costs, ISBNs, or your rights as an author, your questions matter.

What's one publishing question you've been hesitant to ask?

Let's open the conversation.

Knowledge First. Choice Always.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#PublishingEducation #Authors #SelfPublishing #WritingCommunity$kof$ where post_id = (select id from public.posts where post_number = 3) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$When you're new to publishing, it's easy to feel like you should already know certain things.

You might wonder about ISBNs, editing, copyright, publishing costs, or what happens after your manuscript is finished.

Sometimes, you might even hesitate to ask because you think your question is too basic.

But here's something worth remembering: There are no foolish questions when you're learning something new.

Every author starts somewhere. Understanding the publishing process takes time, and asking questions is one of the best ways to make informed decisions about your book.

You don't have to know everything before you begin. You just need to be willing to learn.

So let's open the conversation.

What's one publishing question you've been afraid to ask?

Share it in the comments. Your question might help another author find the answer they've been looking for, too.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 3) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 3), '120426 - Post 2.png', 'https://drive.google.com/file/d/1E-5jLGE87FcITpojcethqp3LlorP39h8/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 3) and url = 'https://drive.google.com/file/d/1E-5jLGE87FcITpojcethqp3LlorP39h8/view?usp=drive_link');
-- Post 4
update public.posts set status = 'Posted' where post_number = 4 and status <> 'Posted';
update public.captions set body = $kof$Your manuscript is finished. But how do you know it's ready for the next step?

Finishing your draft is a wonderful milestone, but it doesn't always mean the manuscript is ready for publication.

Maybe it needs another round of revisions. Perhaps it would benefit from a professional review or a closer look at its structure, clarity, and flow.

Knowing what kind of review your manuscript needs can help you understand what comes next.

You don't have to figure it all out on your own.

If you've finished your manuscript and aren't sure what to do next, send me a message. Let's talk about it!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #ManuscriptDevelopment #AuthorJourney #WritingCommunity #PublishingJourney$kof$ where post_id = (select id from public.posts where post_number = 4) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Your manuscript is finished. But how do you know it's ready for the next step?

Finishing your draft is a wonderful milestone, but it doesn't always mean the manuscript is ready for publication.

Maybe it needs another round of revisions. Perhaps it would benefit from a professional review or a closer look at its structure, clarity, and flow.

Knowing what kind of review your manuscript needs can help you understand what comes next.

You don't have to figure it all out on your own.

If you've finished your manuscript and aren't sure what to do next, send me a message. Let's talk about it!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #ManuscriptDevelopment #AuthorJourney #WritingCommunity #PublishingJourney$kof$ where post_id = (select id from public.posts where post_number = 4) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Completing your manuscript is a significant achievement. But how do you know it's ready for the next step?

A finished draft may still need revisions, structural improvements, or professional review before moving into production.

Understanding what your manuscript needs is an important part of preparing it for publication.

Before moving forward, take the time to evaluate your work and identify the kind of support that would be most helpful.

Have a finished manuscript but aren't sure what comes next? Feel free to send me a message.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#ManuscriptDevelopment #Publishing #Authors #WritingCommunity$kof$ where post_id = (select id from public.posts where post_number = 4) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Finishing your manuscript is a wonderful accomplishment. You've put in the time, effort, and dedication to bring your ideas together.

But once the last page is written, another important question comes up:

How do you know your manuscript is ready for the next step?

A completed draft and a publication-ready manuscript aren't necessarily the same thing.

Your work may need another round of revisions. It might benefit from a closer look at its structure, clarity, and flow. Depending on the manuscript, a professional review may help identify areas that need attention before moving forward.

The important thing is understanding what your manuscript actually needs rather than rushing into the next stage.

Every book is different, and the right next step starts with knowing where your manuscript stands.

You don't have to figure everything out at once. Take the time to understand your options and make informed decisions about your work.

Not sure whether your manuscript is ready for the next step?

Send us a message. We'd be happy to start a conversation.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 4) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 4), '120526 - Post 1.png', 'https://drive.google.com/file/d/1BsKtNKChLtgZWUAoeslwu7F85AOrhiyO/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 4) and url = 'https://drive.google.com/file/d/1BsKtNKChLtgZWUAoeslwu7F85AOrhiyO/view?usp=drive_link');
-- Post 5
update public.posts set status = 'Posted' where post_number = 5 and status <> 'Posted';
update public.captions set body = $kof$You're carrying a dream that matters and making business decisions you were never trained to make.

You started with an idea, a message, or a story you wanted to share. But somewhere along the way, you discovered that bringing a book to life involves much more than writing.

There are decisions about editing, publishing, costs, rights, and everything in between.

And sometimes, it can feel like you're expected to know it all while still trying to protect the heart of your story.

Take a breath. You don't have to make every decision today, and you don't have to figure everything out at once.

If there's a publishing decision weighing on your mind, send me a message. Sometimes, talking it through is a good place to start.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #WritingCommunity #PublishingDecisions #AspiringAuthors$kof$ where post_id = (select id from public.posts where post_number = 5) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$You're carrying a dream that matters and making business decisions you were never trained to make.

You started with an idea, a message, or a story you wanted to share. But somewhere along the way, you discovered that bringing a book to life involves much more than writing.

There are decisions about editing, publishing, costs, rights, and everything in between.

And sometimes, it can feel like you're expected to know it all while still trying to protect the heart of your story.

Take a breath. You don't have to make every decision today, and you don't have to figure everything out at once.

If there's a publishing decision weighing on your mind, send me a message. Sometimes, talking it through is a good place to start.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #WritingCommunity #PublishingDecisions #AspiringAuthors$kof$ where post_id = (select id from public.posts where post_number = 5) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Writing a book is one thing. Navigating the business decisions that come with publishing it is another.

Authors often find themselves making decisions about editing, production, publishing costs, contracts, rights, and distribution without having had the opportunity to learn how these areas work.

It's a lot to carry, especially when your book represents something meaningful to you.

But you don't have to make every decision at once. Taking the time to understand your options can help you move forward with greater confidence.

What's one publishing decision that feels particularly challenging right now?

If you'd rather talk it through, feel free to send me a message.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#AuthorJourney #PublishingIndustry #AuthorEducation #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 5) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$You're carrying a dream that matters. But along with that dream come business decisions you may never have been trained to make.

You started with an idea, a message, or a story you wanted to share with the world.

Then you began discovering everything involved in bringing that book to life.

Editing. Formatting. Cover design. Publishing costs. Contracts. Rights. Distribution.

Suddenly, you're not just the writer anymore. You're also the person expected to make decisions about the business side of publishing.

And that can feel overwhelming.

You may wonder whether you're choosing the right services, spending your money wisely, or understanding what you're agreeing to.

Here's something worth remembering: You don't have to know everything, and you don't have to make every decision today.

Give yourself room to learn. Ask questions. Understand your options before committing to something.

Your dream deserves care, and so do the decisions that help bring it to life.

Let's talk about it.

Which publishing decision feels heaviest for you right now?

If you'd prefer to discuss it privately, send us a message.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 5) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 5), '120526 - Post 2.png', 'https://drive.google.com/file/d/1DGzAZFJyc_ciKPUiGHLnaTkR3n3iELDn/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 5) and url = 'https://drive.google.com/file/d/1DGzAZFJyc_ciKPUiGHLnaTkR3n3iELDn/view?usp=drive_link');
-- Post 6
update public.posts set status = 'Posted' where post_number = 6 and status <> 'Posted';
update public.captions set body = $kof$“Let the redeemed of the LORD say so, whom he hath redeemed from the hand of the enemy.” — Psalm 107:2 (KJV)

Your story matters. Every testimony carries a reminder of God's goodness, faithfulness, and the ways He has brought us through difficult seasons.

Sometimes, the very experience you hesitate to share is the one that could encourage someone else who is facing a similar struggle.

Your testimony doesn't have to be perfect or extraordinary. It simply needs to be told with honesty and purpose.

Never underestimate how God can use your story to touch another life.

Who in your life needs to hear what God brought you through?

Share this with someone who needs the encouragement today. ❤️

#KeysOnFirePublishing #FaithAndWriting #ChristianAuthors #YourStoryMatters #Testimony$kof$ where post_id = (select id from public.posts where post_number = 6) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$“Let the redeemed of the LORD say so, whom he hath redeemed from the hand of the enemy.” — Psalm 107:2 (KJV)

Your story matters. Every testimony carries a reminder of God's goodness, faithfulness, and the ways He has brought us through difficult seasons.

Sometimes, the very experience you hesitate to share is the one that could encourage someone else who is facing a similar struggle.

Your testimony doesn't have to be perfect or extraordinary. It simply needs to be told with honesty and purpose.

Never underestimate how God can use your story to touch another life.

Who in your life needs to hear what God brought you through?

Share this with someone who needs the encouragement today. ❤️

#KeysOnFirePublishing #FaithAndWriting #ChristianAuthors #YourStoryMatters #Testimony$kof$ where post_id = (select id from public.posts where post_number = 6) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$“Let the redeemed of the LORD say so, whom he hath redeemed from the hand of the enemy.” — Psalm 107:2 (KJV)

Every testimony has a story worth telling.

The experiences we've walked through, the lessons we've learned, and the challenges we've overcome can become a source of encouragement for someone else.

Your story doesn't need to be perfect to make a difference. Sometimes, sharing what God has brought you through is exactly what another person needs to hear.

Never underestimate the value of your testimony.

Who in your life needs to hear what God brought you through?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#ChristianAuthors #FaithAndWriting #Testimony #PurposeDrivenWriting$kof$ where post_id = (select id from public.posts where post_number = 6) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$# Your Testimony Is Worth Telling

“Let the redeemed of the LORD say so, whom he hath redeemed from the hand of the enemy;”

Psalm 107:2 (KJV)

Every person has a story. Some chapters are filled with joy, while others carry seasons of uncertainty, loss, struggle, and lessons we never expected to learn.

But through it all, God has been faithful.

Sometimes, we underestimate the power of sharing what we've been through. We may think our experiences are too personal, too ordinary, or not significant enough to tell.

But your testimony matters.

The story of how God carried you through a difficult season may be the encouragement someone else is praying for. The lesson you learned may help another person find hope. The words you share may remind someone that they are not alone.

You don't need a perfect story. You simply need the willingness to tell it honestly and with purpose.

And if you've ever considered putting your testimony into a book, remember that preserving your story can allow its message to reach people beyond the conversations you have today.

A question to reflect on:

Who in your life needs to hear what God brought you through?

Your story may be more meaningful to someone else than you realize.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 6) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 6), '120626 - Post 1.png', 'https://drive.google.com/file/d/1VW6SLQBLc8zPTDV78rs7_9DuTNkTcSkM/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 6) and url = 'https://drive.google.com/file/d/1VW6SLQBLc8zPTDV78rs7_9DuTNkTcSkM/view?usp=drive_link');
-- Post 7
update public.posts set status = 'Posted' where post_number = 7 and status <> 'Posted';
update public.captions set body = $kof$Knowledge First. Choice Always. What does that mean for your book?

For me, it means that every author deserves to understand what they're paying for before making a publishing decision.

You should know what a service includes, why it matters, what it costs, and what you can expect in return.

Publishing is a journey filled with important decisions. You shouldn't feel pressured to say yes to something you don't fully understand.

My goal is to help authors become informed, confident decision-makers so they can choose the path that works best for their book, their goals, and their budget.

Because your book is important, and so are the decisions you make along the way.

What publishing decision would you like to understand better?

Leave your question in the comments!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #KnowledgeFirstChoiceAlways #AuthorEducation #PublishingJourney #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 7) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Knowledge First. Choice Always. What does that mean for your book?

For me, it means that every author deserves to understand what they're paying for before making a publishing decision.

You should know what a service includes, why it matters, what it costs, and what you can expect in return.

Publishing is a journey filled with important decisions. You shouldn't feel pressured to say yes to something you don't fully understand.

My goal is to help authors become informed, confident decision-makers so they can choose the path that works best for their book, their goals, and their budget.

Because your book is important, and so are the decisions you make along the way.

What publishing decision would you like to understand better?

Leave your question in the comments!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #KnowledgeFirstChoiceAlways #AuthorEducation #PublishingJourney #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 7) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Knowledge First. Choice Always.

It's more than a motto. It's the principle behind how I believe authors should approach publishing.

Before investing in a service, authors deserve to understand what it does, why it matters, what it costs, and what they're agreeing to.

An informed decision is a better starting point than making a commitment simply because someone says it's the next step.

Every book has different needs, and every author deserves the opportunity to understand their options before choosing a direction.

That's what Knowledge First. Choice Always. means to me.

What's one publishing decision you'd like to understand better?

I'd love to hear your questions.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#PublishingEducation #AuthorJourney #SelfPublishing #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 7) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$# Knowledge First. Choice Always. What Does That Mean for Your Book?

Knowledge First. Choice Always.

It's more than a motto. It's the principle behind how I believe authors should approach publishing.

When you're preparing to publish a book, you'll encounter many services, recommendations, and decisions. Some may be necessary for your particular project, while others may not be the right fit.

But how can you make a good decision if you don't fully understand what you're agreeing to?

I believe authors deserve to know what they're paying for before making a commitment.

That means understanding:

- What a service does: What exactly will be done for your book?
- Why it matters: Does your manuscript actually need it?
- What it costs: Are you clear about the price and any additional expenses?
- What you receive: What will be delivered, and what will you own or control afterward?

These questions aren't about questioning every person you work with. They're about making sure you understand your options.

Your book represents your time, your ideas, and often a message that means a great deal to you.

You deserve to make decisions with clarity rather than feeling pressured to move forward without understanding the details.

That's what Knowledge First. Choice Always. means to me.

Let's talk about it.

What's one publishing decision you wish someone had explained to you before you made it?

Share your question in the comments. It may be something another author wants to understand, too.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 7) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 7), '120626 - Post 2.png', 'https://drive.google.com/file/d/1LCSyrDlIiKTFl-NNPi9rpD2NpEpUleUQ/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 7) and url = 'https://drive.google.com/file/d/1LCSyrDlIiKTFl-NNPi9rpD2NpEpUleUQ/view?usp=drive_link');
-- Post 8
update public.posts set status = 'Posted' where post_number = 8 and status <> 'Posted';
update public.captions set body = $kof$When five people give you five different answers, what helps you know which advice fits your book?

Publishing advice can come from everywhere. Other authors, friends, online groups, publishing professionals, and even social media.

Sometimes, their recommendations don't agree. And that can leave you wondering which direction to take.

Here's a simple place to start. Before following any advice, ask yourself:

📖 Does this fit my book?
👥 Does this make sense for my intended readers?
💰 Does it work with my budget?

Remember, what works for one author may not necessarily be the right choice for another.

Your book has its own purpose, audience, and goals. Take the time to understand your options before making a decision.

Have you ever received conflicting publishing advice? What's the biggest question you're trying to figure out?

Share it in the comments. We'd love to hear from you!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #AuthorJourney #PublishingAdvice #SelfPublishing #AuthorEducation$kof$ where post_id = (select id from public.posts where post_number = 8) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$When five people give you five different answers, what helps you know which advice fits your book?

Publishing advice can come from everywhere. Other authors, friends, online groups, publishing professionals, and even social media.

Sometimes, their recommendations don't agree. And that can leave you wondering which direction to take.

Here's a simple place to start. Before following any advice, ask yourself:

📖 Does this fit my book?
👥 Does this make sense for my intended readers?
💰 Does it work with my budget?

Remember, what works for one author may not necessarily be the right choice for another.

Your book has its own purpose, audience, and goals. Take the time to understand your options before making a decision.

Have you ever received conflicting publishing advice? What's the biggest question you're trying to figure out?

Share it in the comments. We'd love to hear from you!


🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

#KeysOnFirePublishing #AuthorJourney #PublishingAdvice #SelfPublishing #AuthorEducation$kof$ where post_id = (select id from public.posts where post_number = 8) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$When five people give you five different answers, how do you know which advice is right for your book?

Authors receive recommendations from many sources. Other writers, publishing professionals, online communities, and friends may all have different perspectives.

But not every recommendation will fit your particular project.

Before following advice, consider three questions:

1. Does this fit my book?
2. Does it make sense for my intended readers?
3. Does it work within my budget?

A publishing decision should be based on your book's needs and goals, not simply on what worked for someone else.

Learning to evaluate your options is an important part of becoming an informed author.

Have you ever received conflicting publishing advice? How did you decide which direction to take?

I'd love to hear your experience.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingEducation #AuthorJourney #SelfPublishing #WritingCommunity$kof$ where post_id = (select id from public.posts where post_number = 8) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$# When Everyone Has Different Publishing Advice, Whose Should You Follow?

When you're preparing to publish a book, advice can come from just about everywhere.

Other authors share their experiences. Friends offer suggestions. Online communities recommend different services, and publishing professionals may have their own approaches.

Sometimes, you'll hear five different answers to the same question.

So how do you know which advice actually fits your book?

The first thing to remember is that every book is different.

What worked for another author may not necessarily work for your manuscript, your intended readers, or your publishing goals.

Before following a recommendation, take a moment to consider three things.

1. Does this fit my book?

Every manuscript has different needs. A recommendation should make sense for the type of book you're creating and where you are in the publishing process.

2. Does this make sense for my readers?

Think about the people you want to reach. Will this decision help you present your message in a way that serves those readers?

3. Does it work with my budget?

Publishing involves financial decisions. Understanding the costs and considering your available resources can help you determine whether a recommendation is realistic for you.

You don't have to follow every piece of advice you receive.

Listen, ask questions, compare your options, and take the time to understand why a particular recommendation is being made.

The goal isn't to find the most popular answer. It's to make an informed decision that fits your book.

Let's open the conversation.

Have you ever received conflicting publishing advice? What helped you decide which direction to take?

Share your experience or question in the comments. Another author may be facing the same situation.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 8) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 8), '120726 - Post 1.png', 'https://drive.google.com/file/d/1lZzqu-h_C7slT8Fu1lnaT8IsGc9da9H3/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 8) and url = 'https://drive.google.com/file/d/1lZzqu-h_C7slT8Fu1lnaT8IsGc9da9H3/view?usp=drive_link');
-- Post 9
update public.posts set status = 'Posted' where post_number = 9 and status <> 'Posted';
update public.captions set body = $kof$Before paying for any publishing service, make sure you understand what you're getting.

Whether it's editing, formatting, cover design, or distribution, there are four questions every author should ask:

📌 1. What does it do?
Understand exactly what the service includes.

📌 2. Why might it matter for my book?
Know how it supports your manuscript and publishing goals.

📌 3. What does it cost?
Understand the price and whether there are any additional expenses.

📌 4. What will I own or control afterward?
Know what files, rights, accounts, and decisions remain in your hands.

You deserve to understand what you're paying for before making a commitment.

Keep these four questions handy the next time you consider a publishing service.

Save this post so you can refer to it later!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingTips #AuthorEducation #SelfPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 9) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Before paying for any publishing service, make sure you understand what you're getting.

Whether it's editing, formatting, cover design, or distribution, there are four questions every author should ask:

📌 1. What does it do?
Understand exactly what the service includes.

📌 2. Why might it matter for my book?
Know how it supports your manuscript and publishing goals.

📌 3. What does it cost?
Understand the price and whether there are any additional expenses.

📌 4. What will I own or control afterward?
Know what files, rights, accounts, and decisions remain in your hands.

You deserve to understand what you're paying for before making a commitment.

Keep these four questions handy the next time you consider a publishing service.

Save this post so you can refer to it later!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingTips #AuthorEducation #SelfPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 9) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Considering a publishing service? Before making a commitment, take the time to ask four important questions.

1. What does it do?
Understand exactly what the service delivers.

2. Why might it matter for my book?
Determine whether it supports your manuscript and publishing goals.

3. What does it cost?
Clarify the price and any additional expenses.

4. What will I own or control afterward?
Understand what files, rights, accounts, and decisions remain under your control.

These questions can help authors evaluate their options and make more informed publishing decisions.

The goal isn't simply to find a service. It's to understand what you're agreeing to.

Save these questions for your next publishing conversation.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingEducation #AuthorResources #SelfPublishing #PublishingIndustry$kof$ where post_id = (select id from public.posts where post_number = 9) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Four Questions Every Author Should Ask Before Paying for a Publishing Service

Publishing a book involves many services. You may need editing, formatting, cover design, distribution, or other forms of professional support.

But before paying for any service, it's important to understand exactly what you're getting.

A service may sound helpful, but how do you know whether it's right for your book?

Here are four questions every author should ask.

1. What does it do?

Start by understanding what the service actually includes.

If you're paying for editing, what level of editing will be provided? If you're paying for formatting, does it cover the print version, ebook version, or both?

Don't assume that every service includes the same deliverables.

2. Why might it matter for my book?

Not every service is necessary for every manuscript.

Consider how the service supports your book, your readers, and your publishing goals.

Understanding its purpose can help you determine whether it's something your project actually needs.

3. What does it cost?

Ask for a clear breakdown of the price.

Are there additional charges? Are revisions included? Could there be extra costs if the scope of work changes?

Knowing the financial commitment ahead of time helps you plan your publishing budget.

4. What will I own or control afterward?

This is an important question that authors shouldn't overlook.

Find out what files will be delivered, who controls the relevant accounts, and what rights or responsibilities you'll retain.

Understanding these details can help you make informed decisions about your book beyond the initial service.

Knowledge Before Commitment

You don't have to be an expert in every part of publishing. But you deserve to understand the services you're paying for.

Asking questions isn't being difficult. It's part of being an informed author.

Keep these four questions nearby whenever you're considering a publishing service.

Which of these four questions do you think authors overlook most often?

Share your thoughts in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 9) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 9), '120726 - Post 2.png', 'https://drive.google.com/file/d/1J9rQwojOs4eYQ5DoeU1gufq4_xyjXDK-/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 9) and url = 'https://drive.google.com/file/d/1J9rQwojOs4eYQ5DoeU1gufq4_xyjXDK-/view?usp=drive_link');
-- Post 10
update public.posts set status = 'Posted' where post_number = 10 and status <> 'Posted';
update public.captions set body = $kof$📚 WHICH PUBLISHING PATH IS RIGHT FOR YOU?

Traditional, hybrid, assisted, or DIY? Each comes with different responsibilities, costs, and levels of control.

Before choosing, ask yourself:

🔑 Who does the work?  
💰 Who pays?  
📖 Who makes the decisions?

The answers matter more than you might think.

Not sure which path fits your book? Explore the Publishing Pathways Compass Academy or send us your questions. We're happy to help you understand your options.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #BookPublishing #PublishingPathways #AuthorEducation #AspiringAuthors$kof$ where post_id = (select id from public.posts where post_number = 10) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$📚 WHICH PUBLISHING PATH IS RIGHT FOR YOU?

Traditional, hybrid, assisted, or DIY? Each comes with different responsibilities, costs, and levels of control.

Before choosing, ask yourself:

🔑 Who does the work?  
💰 Who pays?  
📖 Who makes the decisions?

The answers matter more than you might think.

Not sure which path fits your book? Explore the Publishing Pathways Compass Academy or send us your questions. We're happy to help you understand your options.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #BookPublishing #PublishingPathways #AuthorEducation #AspiringAuthors$kof$ where post_id = (select id from public.posts where post_number = 10) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Traditional, Hybrid, Assisted, or DIY: What Should Authors Consider?

Not all publishing paths work the same way.

Before making a decision, every author should understand three things:

- Who is responsible for the work?
- Who pays for the publishing process?
- Who makes the key decisions?

These details can shape your publishing experience and your level of control over your book.

Want to understand the differences before choosing? Explore the Publishing Pathways Compass Academy or reach out with a question.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingIndustry #AuthorEducation #BookPublishing$kof$ where post_id = (select id from public.posts where post_number = 10) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Which Publishing Path Is Right for Your Book?

Traditional, hybrid, assisted, or DIY?

There are several ways to bring a book into the world, but choosing a publishing path involves more than comparing services.

Before making a decision, start with three questions:

1. Who does the work?
2. Who pays?
3. Who makes the decisions?

These questions can reveal important differences in responsibility, financial commitment, and control.

The right choice depends on your goals, resources, and how involved you want to be in the process.

Not sure where to begin? The Publishing Pathways Compass Academy can help you explore the available options and understand what to consider before committing.

Explore the Academy:
https://keysonfirepublishing.com/academy/

Or send us a question. Sometimes, the best place to start is with a conversation.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 10) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 10), '120826 - Post 1.png', 'https://drive.google.com/file/d/1HT6eJ9TDfslElgvYn8FWlul73Z1GsqJ-/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 10) and url = 'https://drive.google.com/file/d/1HT6eJ9TDfslElgvYn8FWlul73Z1GsqJ-/view?usp=drive_link');
-- Post 11
update public.posts set status = 'Posted' where post_number = 11 and status <> 'Posted';
update public.captions set body = $kof$📚 YOU DON'T HAVE TO DO EVERYTHING YOURSELF.

As an author, there will be parts of the publishing journey you can handle, things you may want to learn, and tasks better left to experienced professionals.

The important part is knowing the difference.

What should you do yourself, learn, or hire out?

🧭 Explore the Publishing Pathways Compass Academy to discover what support and options are available to you.

Not sure where to start? Send us your questions!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookPublishing #PublishingEducation #AspiringAuthors$kof$ where post_id = (select id from public.posts where post_number = 11) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$📚 YOU DON'T HAVE TO DO EVERYTHING YOURSELF.

As an author, there will be parts of the publishing journey you can handle, things you may want to learn, and tasks better left to experienced professionals.

The important part is knowing the difference.

What should you do yourself, learn, or hire out?

🧭 Explore the Publishing Pathways Compass Academy to discover what support and options are available to you.

Not sure where to start? Send us your questions!

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookPublishing #PublishingEducation #AspiringAuthors$kof$ where post_id = (select id from public.posts where post_number = 11) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$You Don't Have to Do Everything Yourself to Publish a Book.

Every author has different strengths, resources, and levels of experience.

Some publishing tasks may be manageable on your own. Others may be worth learning, while certain responsibilities may be better handled by a professional.

Knowing where to invest your time and where to seek support can make a difference.

Explore the Publishing Pathways Compass Academy to learn more about your publishing options:

https://keysonfirepublishing.com/academy/

Have questions about your next step? We'd be glad to hear from you.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorEducation #BookPublishing #PublishingPathways$kof$ where post_id = (select id from public.posts where post_number = 11) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$You Don't Have to Do Everything Yourself

Publishing a book involves many moving parts. But that doesn't mean you have to manage every task on your own.

Some things you may enjoy doing yourself. Others may be worth learning. And some may be better handled by someone with the right experience.

The challenge is knowing which is which.

Your time, skills, budget, and publishing goals all play a role in deciding where you need support.

Before taking on every responsibility, take time to understand your options.

The Publishing Pathways Compass Academy can help you explore the publishing landscape and consider the support available along the way.



Not sure what you should handle yourself and where you might need help? Send us a question. Let's start there.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 11) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 11), '120826 - Post 2.png', 'https://drive.google.com/file/d/1wiuIomBaDG37sM-dNoM3ocDIN-3HDVoG/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 11) and url = 'https://drive.google.com/file/d/1wiuIomBaDG37sM-dNoM3ocDIN-3HDVoG/view?usp=drive_link');
-- Post 12
update public.posts set status = 'Posted' where post_number = 12 and status <> 'Posted';
update public.captions set body = $kof$⚠️ BEFORE YOU PAY FOR A PUBLISHING SERVICE, ASK TO SEE THE DETAILS.

A professional-looking package doesn't tell you everything you need to know.

Before committing, make sure you understand:

📄 What's included in writing?
📅 What is the expected timeline?
🔍 What is NOT included?

The details matter. Don't be afraid to ask questions before you invest in your book.

Want to know what else to look for? Explore the Publishing Pathways Compass Academy or send us your questions.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingTips #AuthorEducation #BookPublishing #PublishingPathways$kof$ where post_id = (select id from public.posts where post_number = 12) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$⚠️ BEFORE YOU PAY FOR A PUBLISHING SERVICE, ASK TO SEE THE DETAILS.

A professional-looking package doesn't tell you everything you need to know.

Before committing, make sure you understand:

📄 What's included in writing?
📅 What is the expected timeline?
🔍 What is NOT included?

The details matter. Don't be afraid to ask questions before you invest in your book.

Want to know what else to look for? Explore the Publishing Pathways Compass Academy or send us your questions.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingTips #AuthorEducation #BookPublishing #PublishingPathways$kof$ where post_id = (select id from public.posts where post_number = 12) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Before Paying for Publishing Services, Get the Details in Writing.

Before committing to a publishing package or service, make sure you understand three things:

- The written scope of work
- The expected timeline
- What is excluded from the agreement

Knowing what's included is important. Knowing what's not included is just as important.

Take time to ask questions before making a financial commitment.

Explore more publishing guidance through the Publishing Pathways Compass Academy:

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingIndustry #AuthorEducation #BookPublishing$kof$ where post_id = (select id from public.posts where post_number = 12) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Before You Pay for a Publishing Service, Ask to See This

A publishing package may sound appealing, but do you know exactly what you're paying for?

Before committing to a publisher or publishing service, take a closer look at three important details:

1. The written scope of work
What services are actually included?

2. The timeline
What should you expect, and when?

3. The exclusions
What will require additional services, time, or payment?

These details can make a significant difference in understanding the commitment you're making.

Don't hesitate to ask for clarification. You deserve to know what you're agreeing to before you pay.

Want to learn more about protecting your publishing decisions? Explore the Publishing Pathways Compass Academy.

Or send us a question. We're happy to help you know what to look for.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 12) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 12), '120926 - Post 1.png', 'https://drive.google.com/file/d/1yJv9VF_BHRC2zJ7ohNPd_CqvLdRKgM7H/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 12) and url = 'https://drive.google.com/file/d/1yJv9VF_BHRC2zJ7ohNPd_CqvLdRKgM7H/view?usp=drive_link');
-- Post 13
update public.posts set status = 'Posted' where post_number = 13 and status <> 'Posted';
update public.captions set body = $kof$Have you already completed some of the work on your book?

Maybe you've had your manuscript edited, created a cover, or finished your formatting.

Before purchasing a publishing package, ask whether it includes services you've already completed.

You deserve to understand exactly what you're paying for and what support you actually need.

Know what you're getting before you commit.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 13) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Have you already completed some of the work on your book?

Maybe you've had your manuscript edited, created a cover, or finished your formatting.

Before purchasing a publishing package, ask whether it includes services you've already completed.

You deserve to understand exactly what you're paying for and what support you actually need.

Know what you're getting before you commit.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 13) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Not every author needs the same publishing services.

If you've already completed editing, cover design, or formatting, make sure you understand whether those services are included in the package you're considering.

Ask for a clear breakdown of what's covered and what applies to your book.

A publishing plan should reflect where you are in the process—not make you pay for work you've already completed without understanding why.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingIndustry #AuthorEducation #BookPublishing$kof$ where post_id = (select id from public.posts where post_number = 13) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Does Your Publishing Package Include Work You've Already Done?

You've worked hard to get your manuscript this far. Maybe you've already paid for editing, completed your cover design, or had your book formatted.

So what happens when you consider a publishing package that includes those same services?

Before committing, ask for a breakdown of what's included. Make sure you understand which services you still need, which ones you've already completed, and how the package applies to your current stage.

You shouldn't have to guess what you're paying for.

The right publishing decision starts with understanding your options.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 13) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 13), '120926 - Post 2.png', 'https://drive.google.com/file/d/17d7Un_z3M0D-nIjumYI6RQE7IUt6TGHi/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 13) and url = 'https://drive.google.com/file/d/17d7Un_z3M0D-nIjumYI6RQE7IUt6TGHi/view?usp=drive_link');
-- Post 14
update public.posts set status = 'Posted' where post_number = 14 and status <> 'Posted';
update public.captions set body = $kof$A publishing quote may look straightforward, but do you know exactly what's included?

Before you agree, ask about:

📚 Cover design and any additional costs  
✍️ How many revision rounds are included  
📁 Whether you'll receive your final files  

A clear quote helps you understand what you're paying for and avoid surprises later.

Don't just look at the price. Understand the details.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingTips #SelfPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 14) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$A publishing quote may look straightforward, but do you know exactly what's included?

Before you agree, ask about:

📚 Cover design and any additional costs  
✍️ How many revision rounds are included  
📁 Whether you'll receive your final files  

A clear quote helps you understand what you're paying for and avoid surprises later.

Don't just look at the price. Understand the details.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingTips #SelfPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 14) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$When reviewing a publishing quote, the total price is only part of the picture.

Authors should also understand what's included, whether cover design involves additional costs, how many revision rounds are provided, and whether final files will be delivered.

These details can affect both your budget and your control over the finished book.

Before committing, ask questions and make sure the agreement clearly explains what you're receiving.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingTips #SelfPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 14) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Before You Accept a Publishing Quote, Look Beyond the Price

A publishing quote can tell you how much a service costs, but does it explain exactly what you're getting?

Before agreeing to a package or service, take a closer look at the details.

Consider asking:

- Is cover design included, or will it cost extra?
- How many rounds of revisions are covered?
- Will you receive the final files for your book?
- Are there additional costs you should know about?

These questions may seem small, but they can make a difference in your publishing experience.

You deserve to understand the services you're paying for before making a commitment.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 14) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 14), '121026 - Post 1.png', 'https://drive.google.com/file/d/1SsYXDBHNIerpuerGxXS5yro2r5oqU52l/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 14) and url = 'https://drive.google.com/file/d/1SsYXDBHNIerpuerGxXS5yro2r5oqU52l/view?usp=drive_link');
-- Post 15
update public.posts set status = 'Scheduled' where post_number = 15 and status <> 'Scheduled';
update public.captions set body = $kof$Hearing that your book is “perfect” is encouraging. But before moving forward, do you know what still needs to be done?

It's important to understand the work involved, the expected timeline, and the choices available to you.

Encouragement is a great start. Clear information helps you make confident decisions.

What question would you want answered before taking the next step with your manuscript?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #ManuscriptDevelopment #AuthorJourney #ChristianAuthors #PublishingTips$kof$ where post_id = (select id from public.posts where post_number = 15) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Hearing that your book is “perfect” is encouraging. But before moving forward, do you know what still needs to be done?

It's important to understand the work involved, the expected timeline, and the choices available to you.

Encouragement is a great start. Clear information helps you make confident decisions.

What question would you want answered before taking the next step with your manuscript?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #ManuscriptDevelopment #AuthorJourney #ChristianAuthors #PublishingTips$kof$ where post_id = (select id from public.posts where post_number = 15) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Positive feedback on a manuscript is encouraging, but it shouldn't be the only information an author receives before moving forward.

Authors also need to understand:

- What work remains to be completed?
- What is the expected timeline?
- What decisions will they need to make?
- What options are available?

A clear understanding of the next steps helps authors make informed decisions about their manuscripts.

What's one question you believe every author should ask before moving forward?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingIndustry #AuthorSupport #ManuscriptDevelopment #InformedDecisions$kof$ where post_id = (select id from public.posts where post_number = 15) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Your Book Is “Perfect.” What Happens Next?

Hearing that your manuscript is perfect can feel wonderful, especially after all the time and effort you've invested in writing it.

But positive feedback is only one part of the process.

Before moving forward, it's worth understanding what work may still be needed, how long the next steps could take, and what decisions you'll have to make along the way.

You deserve more than encouragement. You deserve clear information that helps you understand your options and decide what is right for your book.

What's one question you'd want answered before taking the next step with your manuscript?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 15) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 15), '121026 - Post 2.png', 'https://drive.google.com/file/d/165dKbYZ8aQUBK8s6E4hiCT7Z74b3y7XS/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 15) and url = 'https://drive.google.com/file/d/165dKbYZ8aQUBK8s6E4hiCT7Z74b3y7XS/view?usp=drive_link');
-- Post 16
update public.posts set status = 'Scheduled' where post_number = 16 and status <> 'Scheduled';
update public.captions set body = $kof$Your book may need an editor, a cover designer, and a formatter. But who makes sure everyone is working together?

When several professionals are involved, clear communication and coordination matter. You should know who is managing the process, keeping things on track, and making sure each stage connects.

Before moving forward, ask: Who will coordinate the people working on my book?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookPublishing #PublishingTips #ChristianAuthors$kof$ where post_id = (select id from public.posts where post_number = 16) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Your book may need an editor, a cover designer, and a formatter. But who makes sure everyone is working together?

When several professionals are involved, clear communication and coordination matter. You should know who is managing the process, keeping things on track, and making sure each stage connects.

Before moving forward, ask: Who will coordinate the people working on my book?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookPublishing #PublishingTips #ChristianAuthors$kof$ where post_id = (select id from public.posts where post_number = 16) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Publishing a book can involve several professionals, including editors, cover designers, and formatters.

But having the right people involved is only part of the process. Someone also needs to coordinate communication, manage handoffs, and ensure that each stage moves forward with the necessary information.

Authors should understand who is responsible for overseeing that process before committing to a publishing arrangement.

Who coordinates the different professionals working on your book?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#BookPublishing #PublishingIndustry #AuthorSupport #ProjectCoordination$kof$ where post_id = (select id from public.posts where post_number = 16) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Who Makes Sure Everyone Is Working Together on Your Book?

A book may pass through several hands before it's ready for publication.

An editor works on the manuscript. A cover designer creates the visual presentation. A formatter prepares the interior layout.

Each professional has an important role, but who makes sure the work connects?

Authors should understand who coordinates communication, manages the handoffs, and keeps the different stages moving forward.

Without clear coordination, important details can get overlooked or create unnecessary delays.

Before choosing a publishing arrangement, ask who will oversee the process and how communication between the professionals will be handled.

Have you ever wondered who manages all the moving parts of publishing a book?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 16) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 16), '121126 - Post 1.png', 'https://drive.google.com/file/d/1USXrLH_5160NnxBWRR9Gc_PJAAmaqiIz/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 16) and url = 'https://drive.google.com/file/d/1USXrLH_5160NnxBWRR9Gc_PJAAmaqiIz/view?usp=drive_link');
-- Post 17
update public.posts set status = 'Scheduled' where post_number = 17 and status <> 'Scheduled';
update public.captions set body = $kof$Is your publishing timeline based on what your book needs, or someone else's deadline?

It's exciting to have a publication date in mind. But editing, design, formatting, and final reviews all take time.

Before committing to a deadline, make sure there's enough room to complete each step properly.

Your book deserves a timeline that works for its needs.

💬 Are you working toward a specific publishing date, or are you still figuring out your timeline?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookPublishing #PublishingTips #ChristianAuthors$kof$ where post_id = (select id from public.posts where post_number = 17) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Is your publishing timeline based on what your book needs, or someone else's deadline?

It's exciting to have a publication date in mind. But editing, design, formatting, and final reviews all take time.

Before committing to a deadline, make sure there's enough room to complete each step properly.

Your book deserves a timeline that works for its needs.

💬 Are you working toward a specific publishing date, or are you still figuring out your timeline?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookPublishing #PublishingTips #ChristianAuthors$kof$ where post_id = (select id from public.posts where post_number = 17) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$A publishing deadline can help keep a project moving, but is the timeline realistic for the work your book requires?

Editing, cover design, formatting, and final reviews each need time and coordination. Rushing through these stages to meet an arbitrary date may create unnecessary pressure.

Before agreeing to a publication date, understand the work involved and allow enough time for each stage.

A well-planned timeline should support the quality of the finished book, not simply the date on the calendar.

How do you determine a realistic publishing timeline for a book?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#BookPublishing #PublishingIndustry #AuthorSupport #ProjectPlanning$kof$ where post_id = (select id from public.posts where post_number = 17) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Is Your Publishing Timeline Right for Your Book?

Having a publication date in mind can be exciting. It gives you something to work toward and helps make your publishing goal feel real.

But here's an important question: Is your timeline based on what your book actually needs, or are you simply trying to meet someone else's deadline?

Every stage of publishing requires time and attention. Editing, cover design, formatting, revisions, and final reviews all contribute to preparing your book for readers.

When a timeline is too tight, you may feel pressured to rush decisions or move forward before certain details are ready.

Before committing to a publication date, take time to understand the work involved. Ask what needs to be completed, who is responsible for each step, and whether the proposed schedule allows enough room for the process.

Your publication date matters, but so does the quality and readiness of your book.

Are you working toward a specific publishing date, or are you still figuring out what timeline makes sense for your book?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 17) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 17), '121126 - Post 2.png', 'https://drive.google.com/file/d/1zGwVrT4fFwFGM3Rr_7oRdFExyDbAL5VK/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 17) and url = 'https://drive.google.com/file/d/1zGwVrT4fFwFGM3Rr_7oRdFExyDbAL5VK/view?usp=drive_link');
-- Post 18
update public.posts set status = 'Scheduled' where post_number = 18 and status <> 'Scheduled';
update public.captions set body = $kof$Before you sign a publishing agreement, there's one question worth asking yourself:

Can you explain what you keep and what you're granting?

Make sure you understand which rights you're giving permission to use, what control you retain, and what the agreement actually allows.

If a term is unclear, ask for an explanation before you sign. You should feel confident about the choices you're making for your book.

What's one contract question you'd want answered before signing? Share it in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #PublishingContracts #AuthorRights #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 18) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Before you sign a publishing agreement, there's one question worth asking yourself:

Can you explain what you keep and what you're granting?

Make sure you understand which rights you're giving permission to use, what control you retain, and what the agreement actually allows.

If a term is unclear, ask for an explanation before you sign. You should feel confident about the choices you're making for your book.

What's one contract question you'd want answered before signing? Share it in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #PublishingContracts #AuthorRights #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 18) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$A publishing agreement is more than a document to review and sign. It outlines permissions, responsibilities, and the rights connected to your work.

Before signing, make sure you can explain in your own words:

- Which rights are you granting?
- Which rights are you retaining?
- What uses does the agreement permit?
- Are the terms and limitations clear?

If you cannot explain a provision, ask questions and seek appropriate professional guidance before committing.

Authors deserve to understand the agreements they enter into.

What's one question you believe every author should ask before signing a publishing agreement?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingIndustry #AuthorRights #PublishingContracts #IndependentAuthors #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 18) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Before You Sign, Do You Know What Rights You're Granting?

A publishing agreement can shape what happens to your book long after the signing is over.

That's why it's important to understand more than the price, services, or publishing timeline. You also need to understand the rights and permissions described in the agreement.

Before signing, take time to ask:

- What rights am I granting? Understand what the publisher or service provider is being permitted to do with your work.
- What rights do I keep? Know what control and permissions remain with you.
- Are there limitations? Look for terms that explain where, how, and for how long certain rights may be used.
- What happens if the agreement ends? Understand what the agreement says about ending the relationship and the rights connected to your book afterward.

Don't be afraid to ask for clarification. If you cannot explain a term in your own words, it's worth taking another look before you commit.

For legal interpretation or advice about a specific agreement, consult a qualified legal professional.

Here's a question for authors: Before signing a publishing agreement, what's one term you'd want someone to explain clearly?

Share your question. It may be something another author needs to understand, too.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 18) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 18), '121226 - Post 1.png', 'https://drive.google.com/file/d/1tUdaW6m2A8YYzHKxvV9ey5a5HwV2Zj84/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 18) and url = 'https://drive.google.com/file/d/1tUdaW6m2A8YYzHKxvV9ey5a5HwV2Zj84/view?usp=drive_link');
-- Post 19
update public.posts set status = 'Scheduled' where post_number = 19 and status <> 'Scheduled';
update public.captions set body = $kof$If you ever wanted to end your publishing agreement, would you know how?

Before signing, take time to find the section that explains how the agreement can be terminated.

Look for details such as:
- What conditions allow either party to end the agreement?
- How much notice is required?
- What happens to your book, files, and rights afterward?
- Are there any obligations that continue after the agreement ends?

These details matter just as much as the services being offered.

Don't wait until there's a problem to find out what your agreement says.

Save this post as a reminder to review the termination terms before you sign.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #PublishingContracts #AuthorRights #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 19) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$If you ever wanted to end your publishing agreement, would you know how?

Before signing, take time to find the section that explains how the agreement can be terminated.

Look for details such as:
- What conditions allow either party to end the agreement?
- How much notice is required?
- What happens to your book, files, and rights afterward?
- Are there any obligations that continue after the agreement ends?

These details matter just as much as the services being offered.

Don't wait until there's a problem to find out what your agreement says.

Save this post as a reminder to review the termination terms before you sign.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #PublishingContracts #AuthorRights #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 19) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$When reviewing a publishing agreement, authors often focus on what happens when the relationship begins. But have you considered what happens if the relationship needs to end?

Before signing, review the termination section and understand:

- The conditions under which either party can end the agreement.
- Any required notice periods.
- What happens to your publishing rights and book files.
- Whether any responsibilities continue after termination.

Understanding the exit terms is part of understanding the agreement as a whole.

Don't wait until you need to leave to discover the process.

Save this reminder and review the termination provisions before committing to a publishing agreement.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingIndustry #AuthorRights #PublishingContracts #IndependentAuthors #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 19) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$If You Wanted to End Your Publishing Agreement, Would You Know How?

When authors review a publishing agreement, it's natural to focus on what happens next: the services, the timeline, the costs, and the finished book.

But there's another part worth understanding before you sign.

What happens if you ever need to end the agreement?

Take time to locate and review the termination section. It may explain important details such as:

- Conditions for ending the agreement: What circumstances allow either party to terminate it?
- Notice requirements: Does the agreement require written notice or a specific period of notice?
- Your book and files: What happens to the materials created during the publishing process?
- Your rights: What happens to the rights you granted under the agreement?
- Continuing responsibilities: Are there obligations that remain after the agreement ends?

These are general questions to help you review an agreement, not legal advice. If you need help interpreting specific terms, consult a qualified legal professional.

A publishing relationship should be entered into with an understanding of both the beginning and the possible ending.

Before you sign, make sure you know how the agreement works from start to finish.

Save this post so you can revisit these questions when reviewing your next publishing agreement.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 19) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 19), '121226 - Post 2.png', 'https://drive.google.com/file/d/1ZhiqjPLW6y6UxHnzOpFet7zShXblk1Go/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 19) and url = 'https://drive.google.com/file/d/1ZhiqjPLW6y6UxHnzOpFet7zShXblk1Go/view?usp=drive_link');
-- Post 20
update public.posts set status = 'Scheduled' where post_number = 20 and status <> 'Scheduled';
update public.captions set body = $kof$“For which of you, intending to build a tower, sitteth not down first, and counteth the cost, whether he have sufficient to finish it?”

— Luke 14:28 (KJV)

Before building something meaningful, we take time to consider what it will require. The same wisdom applies when preparing to publish a book.

A manuscript may be finished, but the decisions that follow deserve thought and preparation. Understanding the process, the costs, and the choices ahead can help you move forward with greater confidence.

Faith reminds us that planning is not a lack of trust. It is part of being thoughtful about what we have been called to build.

What would you want to know before you begin building?

Share this with someone who is preparing to take the next step with their book.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #FaithAndPurpose #ChristianAuthors #PublishingJourney #KnowledgeFirstChoiceAlways$kof$ where post_id = (select id from public.posts where post_number = 20) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$“For which of you, intending to build a tower, sitteth not down first, and counteth the cost, whether he have sufficient to finish it?”

— Luke 14:28 (KJV)

Before building something meaningful, we take time to consider what it will require. The same wisdom applies when preparing to publish a book.

A manuscript may be finished, but the decisions that follow deserve thought and preparation. Understanding the process, the costs, and the choices ahead can help you move forward with greater confidence.

Faith reminds us that planning is not a lack of trust. It is part of being thoughtful about what we have been called to build.

What would you want to know before you begin building?

Share this with someone who is preparing to take the next step with their book.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #FaithAndPurpose #ChristianAuthors #PublishingJourney #KnowledgeFirstChoiceAlways$kof$ where post_id = (select id from public.posts where post_number = 20) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$“For which of you, intending to build a tower, sitteth not down first, and counteth the cost, whether he have sufficient to finish it?”

— Luke 14:28 (KJV)

Good decisions begin with understanding what lies ahead.

Publishing a book is no different. Completing the manuscript is an important milestone, but there are still decisions to make about the publishing process, services, costs, responsibilities, and long-term goals.

Taking time to understand those details before committing can help authors make informed choices and build a plan they can follow through on.

Planning carefully doesn't take away from the purpose behind the work. It helps give that purpose a thoughtful foundation.

What would you want to know before you begin building?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#Publishing #ChristianAuthors #AuthorJourney #BookPublishing #InformedDecisions$kof$ where post_id = (select id from public.posts where post_number = 20) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Before You Build, Count the Cost

“For which of you, intending to build a tower, sitteth not down first, and counteth the cost, whether he have sufficient to finish it?”

— Luke 14:28 (KJV)

There is wisdom in pausing before we begin building.

When an author finishes a manuscript, it can be tempting to focus only on getting the book published. But the next steps deserve just as much thought as the writing itself.

What will the publishing process involve? What services will be needed? What costs should be expected? Who will be responsible for each part of the work?

These are not questions meant to discourage anyone from moving forward. They are questions that help bring clarity before making important decisions.

A book can carry a meaningful message and a God-given purpose. Giving that message a thoughtful path toward publication is part of preparing to share it well.

Counting the cost doesn't mean giving up on the vision. It means understanding what it takes to see it through.

**What would you want to know before you begin building?**

If someone you know is preparing to publish a book, share this reflection with them.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 20) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 20), '121326 - Post 1.png', 'https://drive.google.com/file/d/1bexkLTDmZZs5H4oexN4avxpHZ59xruq2/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 20) and url = 'https://drive.google.com/file/d/1bexkLTDmZZs5H4oexN4avxpHZ59xruq2/view?usp=drive_link');
-- Post 21
update public.posts set status = 'Scheduled' where post_number = 21 and status <> 'Scheduled';
update public.captions set body = $kof$Your book deserves a publishing pathway that fits.

There isn't one publishing plan that works for every author. The right path depends on more than just the manuscript.

Before choosing your next step, consider these five things:

1. Readiness – Where are you in the process?
2. Purpose – What do you want your book to accomplish?
3. Audience – Who are you trying to reach?
4. Budget – What can you realistically invest?
5. Long-term goals – What do you want this book to make possible?

These details can help shape a publishing plan that reflects your needs, priorities, and vision.

Which one haven’t you thought about yet?

Have a question about your publishing path? Leave it in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingJourney #ChristianAuthors #AuthorResources #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 21) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Your book deserves a publishing pathway that fits.

There isn't one publishing plan that works for every author. The right path depends on more than just the manuscript.

Before choosing your next step, consider these five things:

1. Readiness – Where are you in the process?
2. Purpose – What do you want your book to accomplish?
3. Audience – Who are you trying to reach?
4. Budget – What can you realistically invest?
5. Long-term goals – What do you want this book to make possible?

These details can help shape a publishing plan that reflects your needs, priorities, and vision.

Which one haven’t you thought about yet?

Have a question about your publishing path? Leave it in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingJourney #ChristianAuthors #AuthorResources #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 21) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Your book deserves a publishing pathway that fits.

A publishing plan should reflect the author, the book, and the goals behind it. Choosing a path without considering those factors can lead to decisions that don't match what you actually need.

Here are five areas worth thinking through before moving forward:

- Readiness: Is your manuscript ready for the next stage?
- Purpose: What do you want your book to achieve?
- Audience: Who needs to read your message?
- Budget: What resources are available for the project?
- Long-term goals: How does this book fit into your bigger vision?

These considerations can help you identify the right questions, compare your options, and make more informed publishing decisions.

Which one haven’t you thought about yet?

Share your question in the comments. It may help another author who's working through the same decisions.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#BookPublishing #PublishingStrategy #AuthorJourney #SelfPublishing #InformedDecisions$kof$ where post_id = (select id from public.posts where post_number = 21) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Your Book Deserves a Publishing Pathway That Fits

Every book has a different purpose, and every author comes to the publishing process with different needs.

That's why choosing a publishing pathway should involve more than comparing packages or looking at the price.

Before deciding how to move forward, take a moment to consider five important factors.

1. Readiness
Where are you in the process? Is your manuscript complete, or does it still need editing, revisions, or preparation?

2. Purpose
What do you want your book to accomplish? Are you sharing a message, building a platform, supporting a ministry, or creating something for future generations?

3. Audience
Who are you writing for? Understanding your readers can help guide decisions about presentation, distribution, and how your book reaches them.

4. Budget
What can you realistically invest in publishing? Knowing your budget can help you evaluate options and understand what services are within reach.

5. Long-term Goals
What do you hope this book will make possible? Your goals beyond publication may influence the decisions you make today.

These five areas can give you a clearer starting point. You don't need to have every answer immediately, but knowing what to consider can help you ask better questions and make choices with greater confidence.

At Keys On Fire Publishing, the goal is to help authors understand their options so they can choose a publishing pathway that fits their needs and vision.

Which one haven’t you thought about yet?

Leave your question or thoughts in the comments. It may be something another author needs to consider, too.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 21) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 21), '121326 - Post 2.png', 'https://drive.google.com/file/d/1u3sT-RFbS9SAWYol77lFJtia1cezf2z5/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 21) and url = 'https://drive.google.com/file/d/1u3sT-RFbS9SAWYol77lFJtia1cezf2z5/view?usp=drive_link');
-- Post 22
update public.posts set status = 'Not Started' where post_number = 22 and status <> 'Not Started';
-- Post 23
update public.posts set status = 'Scheduled' where post_number = 23 and status <> 'Scheduled';
update public.captions set body = $kof$Imagine having the chance to ask a publisher one question and receive a completely honest answer.

No confusing explanations. No vague promises. Just a straightforward answer.

What would you ask?

It could be about publishing costs, royalties, book ownership, rights, distribution, or anything else you've always wanted to understand.

Drop your question in the comments. Your question might help shape the conversations we'll be having in January.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingQuestions #AuthorCommunity #BookPublishing #AuthorEducation$kof$ where post_id = (select id from public.posts where post_number = 23) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Imagine having the chance to ask a publisher one question and receive a completely honest answer.

No confusing explanations. No vague promises. Just a straightforward answer.

What would you ask?

It could be about publishing costs, royalties, book ownership, rights, distribution, or anything else you've always wanted to understand.

Drop your question in the comments. Your question might help shape the conversations we'll be having in January.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingQuestions #AuthorCommunity #BookPublishing #AuthorEducation$kof$ where post_id = (select id from public.posts where post_number = 23) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$If a publisher promised to answer one question with complete honesty, what would you ask?

Publishing involves decisions that can affect an author's investment, rights, royalties, and long-term plans.

Sometimes the most important questions are the ones authors hesitate to ask.

Would you ask about:
- What a publishing package actually includes?
- Who owns the book and its files?
- How royalties and payments are handled?
- What rights are granted under an agreement?
- What happens if the publishing relationship ends?

Or is there another question you've always wanted answered?

Share it in the comments. We're gathering questions to help guide our publishing conversations in January.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingEducation #AuthorQuestions #BookPublishing #AuthorCommunity #PublishingIndustry$kof$ where post_id = (select id from public.posts where post_number = 23) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$If You Could Ask a Publisher One Question...

Imagine sitting across from a publisher and being told:

“You can ask me one question. I'll answer it with complete honesty.”

What would you ask?

For some authors, it might be about the money. They may want to know what a publishing package includes, how payments work, or where royalties go.

Others might want to understand ownership, rights, distribution, or what happens if they decide to end an agreement.

And some may have a question they've been holding back because they're afraid it sounds too basic.

But no question about your book is too important to ask.

Understanding the publishing process starts with being willing to ask questions and expecting clear answers.

We want to hear what's on your mind. Your questions can help shape the publishing topics and conversations we'll bring forward in January.

If a publisher promised to answer one question with complete honesty, what would you ask?

Share your question in the comments. We'd love to hear it.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 23) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 23), '121426 - Post 2.png', 'https://drive.google.com/file/d/1K00aLOFY-yDIKh27gQCgeqRjX3d4SQ2I/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 23) and url = 'https://drive.google.com/file/d/1K00aLOFY-yDIKh27gQCgeqRjX3d4SQ2I/view?usp=drive_link');
-- Post 24
update public.posts set status = 'Scheduled' where post_number = 24 and status <> 'Scheduled';
update public.captions set body = $kof$Imagine seeing your book listed for sale online. That's exciting! But then another question comes to mind:

Who can see the sales reports, and where do the payments go?

Before publishing, make sure you understand how the sales side of your book will work.

Ask questions like:

- Whose account is being used to publish and sell your book?
- Who has access to the sales reports?
- Where are the payments sent?
- How can you review your book's sales activity?

Your book being available for purchase is one milestone. Understanding how your sales and payments are managed is another.

Don't be afraid to ask for a clear explanation before moving forward.

Do you know who can access your book's sales information?

Share your questions in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorEducation #BookRoyalties #BookPublishing #AuthorResources$kof$ where post_id = (select id from public.posts where post_number = 24) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Imagine seeing your book listed for sale online. That's exciting! But then another question comes to mind:

Who can see the sales reports, and where do the payments go?

Before publishing, make sure you understand how the sales side of your book will work.

Ask questions like:

- Whose account is being used to publish and sell your book?
- Who has access to the sales reports?
- Where are the payments sent?
- How can you review your book's sales activity?

Your book being available for purchase is one milestone. Understanding how your sales and payments are managed is another.

Don't be afraid to ask for a clear explanation before moving forward.

Do you know who can access your book's sales information?

Share your questions in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorEducation #BookRoyalties #BookPublishing #AuthorResources$kof$ where post_id = (select id from public.posts where post_number = 24) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Your book is listed for sale. But who can see the sales reports, and where do the payments go?

Having a book available for purchase is an important milestone. However, authors should also understand how the accounts and financial reporting behind those sales are managed.

Before publishing, consider asking:

- Whose publishing or retailer account will be used?
- Who has access to sales reports?
- Where are royalties or sales payments directed?
- How can you independently review the sales activity?

These details matter because authors should understand how their book's sales are tracked and how payment information is made available to them.

Don't wait until your book is already on sale to ask these questions. Make sure the arrangements are clear before you commit.

Do you know who can access your book's sales information?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#BookPublishing #AuthorEducation #PublishingBusiness #BookRoyalties #InformedDecisions$kof$ where post_id = (select id from public.posts where post_number = 24) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Your Book Is Listed for Sale. Where Do the Payments Go?

Imagine searching for your book online and finding it listed for sale.

It's a moment worth celebrating. But once the excitement settles, you may start thinking about something just as important:

Who can see the sales reports, and where do the payments go?**

These are questions worth asking before your book is published.

Understand the accounts being used

Find out whose publishing or retailer account will be used to make your book available for sale. Ask who controls that account and who has permission to access it.

Know where to find sales reports

You should understand how sales activity is tracked and who can view the reports. Ask how you will be able to review the information about your book's sales.

Understand how payments are handled

Ask where payments are sent, how the payment arrangement works, and what information you will receive about your book's earnings.

The specific arrangements can vary, so don't assume you know how everything works just because your book is listed online.

The important thing is to understand the setup before you agree to it.

Your publishing journey doesn't end when your book becomes available. Knowing how to access your sales information and understand the payment process is part of being informed about your book.

Do you know who can access your book's sales information?

Share your questions or experiences. It may help another author know what to ask before publishing.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 24) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 24), '121526 - Post 1.png', 'https://drive.google.com/file/d/1JOb7F3B99jFhq4W5ejh7OkyJcOJO_1Ir/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 24) and url = 'https://drive.google.com/file/d/1JOb7F3B99jFhq4W5ejh7OkyJcOJO_1Ir/view?usp=drive_link');
-- Post 25
update public.posts set status = 'Scheduled' where post_number = 25 and status <> 'Scheduled';
update public.captions set body = $kof$Your book is available for sale. But do you know who has the login to the accounts where it's being sold?

It's important to understand who controls the accounts connected to your book.

Before publishing, ask yourself:

- Whose account is being used to publish and distribute your book?
- Who has access to the sales and distribution information?
- Can you access your own reports?
- Do you keep copies of your publishing records?

You don't have to manage every part of publishing yourself, but you should know where your book's information is kept and how to access it.

Do you know who has access to the accounts where your book is sold?

Save this post as a reminder to ask before you publish.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #BookPublishing #AuthorEducation #PublishingTips$kof$ where post_id = (select id from public.posts where post_number = 25) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Your book is available for sale. But do you know who has the login to the accounts where it's being sold?

It's important to understand who controls the accounts connected to your book.

Before publishing, ask yourself:

- Whose account is being used to publish and distribute your book?
- Who has access to the sales and distribution information?
- Can you access your own reports?
- Do you keep copies of your publishing records?

You don't have to manage every part of publishing yourself, but you should know where your book's information is kept and how to access it.

Do you know who has access to the accounts where your book is sold?

Save this post as a reminder to ask before you publish.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #BookPublishing #AuthorEducation #PublishingTips$kof$ where post_id = (select id from public.posts where post_number = 25) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Who has the login to the accounts where your book is sold?

When a book is published, authors should understand who manages the accounts used for sales and distribution.

You may work with a publisher or another professional to handle parts of the process, but that doesn't mean you should be left without access to important information about your own book.

Here are a few things worth clarifying:

- Which account is being used to publish and distribute your book?
- Who owns or controls that account?
- Who has authorized access to sales and distribution reports?
- How can you obtain copies of your records?
- What happens if your working relationship with the publisher or service provider ends?

Knowing where your book is managed and how to access its records can help you stay informed and prepared.

Do you know who has access to the accounts where your book is sold?

Save this as a reminder to review account access before moving forward with a publishing arrangement.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#BookPublishing #AuthorEducation #PublishingBusiness #AuthorRights #InformedDecisions$kof$ where post_id = (select id from public.posts where post_number = 25) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Who Has the Login to the Accounts Where Your Book Is Sold?

Your book is published. It's listed for sale, and readers can now find it.

But there's another important question every author should consider:

Who has the login to the accounts where your book is sold?

Publishing often involves working with other people. A publisher, service provider, or publishing professional may help manage parts of the process. That's understandable.

But authors should still know how their book's accounts are managed and where their important records can be found.

Here are a few questions worth asking:

1. Which accounts are being used?

Find out which retailer or distribution accounts are connected to your book. Understand whose account is being used and who controls it.

2. Who has access?

Ask who has authorized access to those accounts and who can view or manage the information connected to your book.

3. Can you access your records?

Know how you can obtain your sales reports, distribution information, and other important publishing records. Keep your own copies where appropriate.

4. What happens if the working relationship ends?

Understand what access and records you will retain if you stop working with a publisher or service provider.

You don't necessarily have to manage every account yourself. But you should understand who manages them, how your book's information is maintained, and how you can access your records.

Being informed about your book means understanding more than the publishing process. It also means knowing where your book is managed after it becomes available.

Do you know who has access to the accounts where your book is sold?

Save this post as a reminder to ask these questions before publishing.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 25) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 25), '121526 - Post 2.png', 'https://drive.google.com/file/d/11MUCDfmifz6aq5-fTfadoVXpkPxnNvuy/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 25) and url = 'https://drive.google.com/file/d/11MUCDfmifz6aq5-fTfadoVXpkPxnNvuy/view?usp=drive_link');
-- Post 26
update public.posts set status = 'Scheduled' where post_number = 26 and status <> 'Scheduled';
update public.captions set body = $kof$Before signing a publishing agreement, do you understand what these four terms mean?

Rights: What permissions are you giving the publisher to use or distribute your work?

Licensing: What uses of your work are you allowing, and under what conditions?

Exclusivity: Are you agreeing to work with only one publisher or restrict other publishing arrangements?

Termination: What does the agreement say about ending the relationship?

These terms can affect your choices, your book, and your publishing journey. Take time to understand what you're agreeing to before you sign.

Save this post as a reminder to review these details carefully.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingContracts #AuthorRights #PublishingTips #InformedAuthors$kof$ where post_id = (select id from public.posts where post_number = 26) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Before signing a publishing agreement, do you understand what these four terms mean?

Rights: What permissions are you giving the publisher to use or distribute your work?

Licensing: What uses of your work are you allowing, and under what conditions?

Exclusivity: Are you agreeing to work with only one publisher or restrict other publishing arrangements?

Termination: What does the agreement say about ending the relationship?

These terms can affect your choices, your book, and your publishing journey. Take time to understand what you're agreeing to before you sign.

Save this post as a reminder to review these details carefully.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingContracts #AuthorRights #PublishingTips #InformedAuthors$kof$ where post_id = (select id from public.posts where post_number = 26) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$A publishing agreement involves more than the services, costs, and timeline. The terms that define your rights and responsibilities deserve just as much attention.

Before signing, make sure you understand these four areas:

- Rights: What rights are you granting, and how may your work be used?
- Licensing: What permissions are being granted, and what are their limits?
- Exclusivity: Does the agreement restrict you from working with other publishers or using other publishing options?
- Termination: What conditions and procedures apply if either party wants to end the agreement?

The exact meaning and effect of these terms depend on the wording of the agreement. If something is unclear, ask for an explanation before committing. For advice on specific legal terms, consult a qualified legal professional.

Understanding your agreement helps you make informed publishing decisions.

Which of these terms would you want explained more clearly?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingContracts #AuthorRights #BookPublishing #PublishingIndustry #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 26) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Four Publishing Agreement Terms Every Author Should Understand

When reviewing a publishing agreement, it's easy to focus on what the publisher will provide: editing, formatting, cover design, distribution, and other services.

But have you taken the time to understand the terms that determine what happens to your work and your publishing relationship?

Here are four important terms to review before signing.

1. Rights

Rights describe what permissions you are granting to the publisher concerning your work. Understand which rights are included and how they may be used.

2. Licensing

Licensing explains the permissions granted for specific uses of your work. Pay attention to what is permitted, the conditions involved, and any limitations.

3. Exclusivity

An exclusivity clause may restrict you from granting certain rights or working with other publishing providers during the agreement. Make sure you understand what restrictions apply and how long they last.

4. Termination

Termination refers to how the agreement can be ended. Review the conditions, notice requirements, and what happens to your book, files, and rights if the relationship ends.

Don't sign without understanding the terms

These terms can affect your publishing choices and responsibilities. Their actual meaning depends on the language of your agreement, so don't rely on assumptions or verbal explanations alone.

If something is unclear, ask questions and request clarification before signing. For help interpreting specific legal provisions, consult a qualified legal professional.

Which of these four terms would you like to understand better? Share your question. It may be something another author needs to understand, too.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 26) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 26), '121626 - Post 1.png', 'https://drive.google.com/file/d/1HJI_xIASFHD18Y-6uowlJVIUJ1E-SNvW/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 26) and url = 'https://drive.google.com/file/d/1HJI_xIASFHD18Y-6uowlJVIUJ1E-SNvW/view?usp=drive_link');
-- Post 27
update public.posts set status = 'Scheduled' where post_number = 27 and status <> 'Scheduled';
update public.captions set body = $kof$Do you know how your book royalties are calculated and when you’re supposed to be paid?

Your publishing agreement should explain how royalties work, including how they’re calculated, when payments are made, and what information you can access.

If you’re unsure, find the royalty section of your agreement and take time to review it. Don’t hesitate to ask questions about anything you don’t understand.

What’s one question you have about book royalties? Share it in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#BookRoyalties #PublishingQuestions #AuthorEducation #SelfPublishing #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 27) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Do you know how your book royalties are calculated and when you’re supposed to be paid?

Your publishing agreement should explain how royalties work, including how they’re calculated, when payments are made, and what information you can access.

If you’re unsure, find the royalty section of your agreement and take time to review it. Don’t hesitate to ask questions about anything you don’t understand.

What’s one question you have about book royalties? Share it in the comments.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#BookRoyalties #PublishingQuestions #AuthorEducation #SelfPublishing #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 27) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Understanding how royalties work is an important part of making informed publishing decisions.

Before signing a publishing agreement, authors should know:

- How are royalties calculated?
- What sales or revenue are used to determine payment?
- How often are royalty payments issued?
- What reports or statements can authors review?

The answers should be clearly explained in the agreement. If a term is unclear, ask for clarification before moving forward. For questions about legal obligations or contract interpretation, consider consulting a qualified professional.

What do you think authors should understand first about royalty payments?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingIndustry #AuthorResources #BookRoyalties #PublishingEducation #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 27) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Do You Understand How Your Book Royalties Work?

Seeing your book available for sale is exciting. But do you know how much you earn from each sale, how those earnings are calculated, and when you should receive payment?

These are important questions every author should ask.

Your publishing agreement should explain the royalty structure and payment terms. Take time to review the section that covers:

- Royalty calculations: How are your earnings determined?
- Payment schedule: When are payments issued?
- Sales reporting: What statements or reports can you access?
- Deductions and conditions: Are there costs, adjustments, or other conditions that affect your earnings?

If something is unclear, don't assume. Ask the publisher to explain the terms and make sure you understand them.

Knowing how your royalties work helps you make informed decisions about your book and your publishing journey.

What question about book royalties would you like answered?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 27) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 27), '121626 - Post 2.png', 'https://drive.google.com/file/d/196LWuxEu7vZdVg57wO8e_RGAwSTNLIi1/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 27) and url = 'https://drive.google.com/file/d/196LWuxEu7vZdVg57wO8e_RGAwSTNLIi1/view?usp=drive_link');
-- Post 28
update public.posts set status = 'Scheduled' where post_number = 28 and status <> 'Scheduled';
update public.captions set body = $kof$Editing can strengthen a manuscript, but your story should still sound like you.

Your words carry your experiences, your message, and the reason you wrote your book. It's important to understand who reviews and approves changes during the editing process.

A good editing process should respect both the quality of the writing and the author's voice.

What questions would you ask before approving changes to your manuscript?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#EditingYourBook #AuthorVoice #BookPublishing #WritingJourney #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 28) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Editing can strengthen a manuscript, but your story should still sound like you.

Your words carry your experiences, your message, and the reason you wrote your book. It's important to understand who reviews and approves changes during the editing process.

A good editing process should respect both the quality of the writing and the author's voice.

What questions would you ask before approving changes to your manuscript?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#EditingYourBook #AuthorVoice #BookPublishing #WritingJourney #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 28) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Editing is about more than correcting grammar and improving readability. It's also about preserving the author's intended message and voice.

Before beginning the editing process, authors should understand how revisions are handled, who reviews proposed changes, and who gives final approval.

Your manuscript can benefit from professional editing while still reflecting the words and message you intended to share.

What would you want to know about the editing and approval process before handing over your manuscript?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#BookEditing #AuthorResources #PublishingProcess #WritingAndPublishing #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 28) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Who Approves Changes to the Words That Carry Your Story?

Your manuscript carries your message. It reflects your experiences, your perspective, and the reason you chose to write.

Editing can help make that message clearer and easier to follow. But authors should also understand how changes are handled throughout the process.

Before working with an editor or publishing team, consider asking:

- Who will be editing my manuscript?
- How will suggested changes be shared with me?
- Can I review and approve revisions?
- What happens if a suggested change alters the meaning or tone of my words?

Professional editing should help strengthen the manuscript while respecting the author's voice and intention.

Your book deserves careful attention, and you deserve to understand how decisions about your words are made.

What would you want to know before approving changes to your manuscript?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 28) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 28), '121726 - Post 1.png', 'https://drive.google.com/file/d/10Vtj8dR0-Vw1CUNlqVEdldaa_B4INTvK/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 28) and url = 'https://drive.google.com/file/d/10Vtj8dR0-Vw1CUNlqVEdldaa_B4INTvK/view?usp=drive_link');
-- Post 29
update public.posts set status = 'Scheduled' where post_number = 29 and status <> 'Scheduled';
update public.captions set body = $kof$“Commit thy works unto the LORD, and thy thoughts shall be established.”  
— Proverbs 16:3 (KJV)

Sometimes, the next step becomes clearer when we place our plans and efforts in God's hands.

Whatever work He has placed on your heart, commit it to Him and move forward with faith, patience, and purpose.

What work are you committing to the Lord this season?

Share this with someone who may need this reminder today. ❤️

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#Proverbs163 #FaithAndPurpose #TrustInGod #ChristianEncouragement #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 29) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$“Commit thy works unto the LORD, and thy thoughts shall be established.”  
— Proverbs 16:3 (KJV)

Sometimes, the next step becomes clearer when we place our plans and efforts in God's hands.

Whatever work He has placed on your heart, commit it to Him and move forward with faith, patience, and purpose.

What work are you committing to the Lord this season?

Share this with someone who may need this reminder today. ❤️

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#Proverbs163 #FaithAndPurpose #TrustInGod #ChristianEncouragement #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 29) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$“Commit thy works unto the LORD, and thy thoughts shall be established.”  
— Proverbs 16:3 (KJV)

Our plans and responsibilities can sometimes feel overwhelming. This verse reminds us to bring our work before the Lord and trust Him as we move forward.

May we approach the work entrusted to us with faith, wisdom, and purpose.

What work are you committing to the Lord this season?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#Proverbs163 #FaithAtWork #ChristianEncouragement #PurposeDriven #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 29) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Commit Your Work to the Lord

“Commit thy works unto the LORD, and thy thoughts shall be established.”  
— Proverbs 16:3 (KJV)

There are seasons when the work ahead feels bigger than we imagined. We may have plans, responsibilities, and dreams that require patience, courage, and wisdom.

Proverbs 16:3 reminds us to commit our work to the Lord.

As we move through this season, may we remember that our efforts are not simply about reaching a destination. They are also about how we walk through the process—with faith, integrity, and trust in God.

Whatever He has placed on your heart, bring it before Him. Take the next step with faith and allow Him to guide your thoughts and direction.

What work are you committing to the Lord this season?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 29) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 29), '121726 - Post 2.png', 'https://drive.google.com/file/d/1xkqDWGTzrGnZWekutPidjEvhmyA2-rWv/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 29) and url = 'https://drive.google.com/file/d/1xkqDWGTzrGnZWekutPidjEvhmyA2-rWv/view?usp=drive_link');
-- Post 30
update public.posts set status = 'Scheduled' where post_number = 30 and status <> 'Scheduled';
update public.captions set body = $kof$If someone saw your book cover for the first time, would they understand what your book is about?

Your cover is often the first introduction to your story. It should give readers a clear sense of the book's message and invite them to learn more.

The interior matters, too. A well-organized, professionally formatted book helps create a reading experience that feels polished and trustworthy.

What do you think makes a book cover stand out and connect with the right readers?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#BookCoverDesign #BookFormatting #BookPublishing #AuthorJourney #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 30) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$If someone saw your book cover for the first time, would they understand what your book is about?

Your cover is often the first introduction to your story. It should give readers a clear sense of the book's message and invite them to learn more.

The interior matters, too. A well-organized, professionally formatted book helps create a reading experience that feels polished and trustworthy.

What do you think makes a book cover stand out and connect with the right readers?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#BookCoverDesign #BookFormatting #BookPublishing #AuthorJourney #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 30) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$A book cover does more than make a book look appealing. It helps communicate the subject, tone, and message before a reader opens the first page.

The interior design also plays an important role. Clear formatting, consistent layouts, and readable text contribute to a professional reading experience.

Authors should consider whether both the cover and interior accurately represent the work they've created.

If someone encountered your book for the first time, what would you want them to understand immediately?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#BookDesign #PublishingProcess #AuthorResources #BookProduction #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 30) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Would a Stranger Know What Your Book Is About From the Cover Alone?

Imagine someone coming across your book for the first time.

Before reading the description or opening the first page, they see the cover. Does it give them a sense of what the book is about? Does it reflect the message, subject, and tone you want to communicate?

A book cover is an important part of introducing your work to readers. It should feel connected to the content inside rather than simply looking attractive.

The interior deserves the same attention. Readable text, consistent formatting, and thoughtful layouts help create a polished experience for the reader.

As you prepare your book for publication, consider these questions:

- Does the cover reflect the message of the book?
- Is the title easy to read?
- Does the design connect with the intended audience?
- Is the interior clear, consistent, and comfortable to read?

Your book's presentation should support the message you've worked hard to put into words.

If a stranger saw your book today, what would you want them to understand from its cover?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 30) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 30), '121826 - Post 1.png', 'https://drive.google.com/file/d/1IIlkd-8C72FuhBzpO0qIU-vtXjFyYNow/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 30) and url = 'https://drive.google.com/file/d/1IIlkd-8C72FuhBzpO0qIU-vtXjFyYNow/view?usp=drive_link');
-- Post 31
update public.posts set status = 'Work in Progress' where post_number = 31 and status <> 'Work in Progress';
update public.captions set body = $kof$Whose name is listed as the publisher on your book’s ISBN?

An ISBN is more than a number on the back of your book. It identifies the publisher of record—the person or publishing entity listed as the publisher.

Depending on the publishing arrangement you choose, that name may be yours or the company helping you publish.

Before moving forward, ask who will obtain the ISBN and whose name will appear as the publisher of record.

It’s an important detail to understand before choosing your publishing path.

Do you know whose name is listed on your book’s ISBN? Share your questions below.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#ISBN #BookPublishing #AuthorResources #PublishingEducation #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 31) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Whose name is listed as the publisher on your book’s ISBN?

An ISBN is more than a number on the back of your book. It identifies the publisher of record—the person or publishing entity listed as the publisher.

Depending on the publishing arrangement you choose, that name may be yours or the company helping you publish.

Before moving forward, ask who will obtain the ISBN and whose name will appear as the publisher of record.

It’s an important detail to understand before choosing your publishing path.

Do you know whose name is listed on your book’s ISBN? Share your questions below.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#ISBN #BookPublishing #AuthorResources #PublishingEducation #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 31) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$When reviewing your publishing options, don't overlook the ISBN.

An ISBN does more than identify your book. It also identifies the publisher of record—the person or entity listed as the publisher.

Depending on the publishing arrangement, that may be the author or the publishing company. That's why it's worth asking these questions before committing:

- Who will obtain the ISBN?
- Whose name will be listed as the publisher of record?
- What does that mean for the publishing arrangement I'm considering?

Understanding these details can help you make a more informed publishing decision.

Have you checked whose name is listed as the publisher on your book’s ISBN?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#ISBN #PublishingIndustry #AuthorEducation #BookPublishing #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 31) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Whose Name Is Listed as the Publisher on Your Book’s ISBN?

An ISBN may look like just another number associated with your book, but it carries an important detail: it identifies the publisher of record.

So whose name will appear as the publisher?

Depending on the publishing avenue you choose, the publisher of record may be you or the company helping you publish your book.

This is worth understanding before you sign an agreement or pay for a publishing service.

Here are three questions to ask:

1. Who will obtain the ISBN? Make sure you understand who is responsible for securing it.
2. Whose name will be listed as the publisher of record? Don't assume it will automatically be yours.
3. How does this fit the publishing arrangement? Ask the provider to explain what the listing means for the path you're choosing.

Different publishing avenues can handle ISBNs differently. Understanding who is listed as the publisher of record is one part of understanding your publishing options.

Have you checked whose name is listed on your book’s ISBN? What questions do you have about it?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 31) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 31), '121826 Post 2.png', 'https://drive.google.com/file/d/1CSdTD7eSbLgSSE-aW8TjIasmfC4GXKGn/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 31) and url = 'https://drive.google.com/file/d/1CSdTD7eSbLgSSE-aW8TjIasmfC4GXKGn/view?usp=drive_link');
-- Post 32
update public.posts set status = 'Work in Progress' where post_number = 32 and status <> 'Work in Progress';
update public.captions set body = $kof$You’ve reviewed your book proof and approved it. Then your first printed copy arrives, and you notice a layout problem.

What happens next?

Before moving forward, ask:

📘 Who handles corrections after the proof is approved?
💰 Is there an additional charge?
📄 Will you receive another proof to review before printing continues?

A small detail can make a big difference in the finished book. Make sure you understand the correction process before approving your proof.

Save this post as a reminder to ask before you approve.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #BookPublishing #EditingAndFormatting #PublishingTips$kof$ where post_id = (select id from public.posts where post_number = 32) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$You’ve reviewed your book proof and approved it. Then your first printed copy arrives, and you notice a layout problem.

What happens next?

Before moving forward, ask:

📘 Who handles corrections after the proof is approved?
💰 Is there an additional charge?
📄 Will you receive another proof to review before printing continues?

A small detail can make a big difference in the finished book. Make sure you understand the correction process before approving your proof.

Save this post as a reminder to ask before you approve.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #BookPublishing #EditingAndFormatting #PublishingTips$kof$ where post_id = (select id from public.posts where post_number = 32) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$A book proof is an important opportunity to review how your manuscript will look in print. But what happens if you discover a layout problem after approving it?

Before approving a proof, make sure you understand the process for handling corrections.

Ask:
- Who is responsible for making changes?
- Are corrections included in the agreed services?
- Could additional fees apply?
- Will you receive another proof for review?

Understanding these details helps authors make informed decisions and avoid unexpected costs during production.

What would you want clarified before approving your book proof?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingIndustry #AuthorEducation #BookProduction #IndependentAuthors$kof$ where post_id = (select id from public.posts where post_number = 32) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$What Happens If You Find a Problem After Approving Your Book Proof?

You’ve reviewed the proof of your book. Everything looks ready, so you approve it.

Then the printed copy arrives, and you notice a layout problem.

Maybe a heading is out of place, a page looks different than expected, or an element doesn't appear as it did in the proof.

What happens next?

This is something authors should understand before approving their proofs.

Before moving forward, ask your publishing provider:

1. Who handles corrections? Find out who is responsible for making changes if a problem appears after approval.
2. Will there be an additional cost? Understand whether post-approval corrections are included or billed separately.
3. Will you receive another proof? Clarify whether you can review the updated version before the next production step.

The goal isn't to expect problems. It's to understand the process so you can make informed decisions if something needs attention.

Your book deserves careful attention from the manuscript through the final printed copy.

Save this reminder and ask questions before approving your proof.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 32) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 32), '121926 - Post 1.png', 'https://drive.google.com/file/d/1VA-sxIi3uz6rJHbR-kNxkcqXwEhdJVOa/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 32) and url = 'https://drive.google.com/file/d/1VA-sxIi3uz6rJHbR-kNxkcqXwEhdJVOa/view?usp=drive_link');
-- Post 33
update public.posts set status = 'Work in Progress' where post_number = 33 and status <> 'Work in Progress';
update public.captions set body = $kof$Your book is published. Congratulations! But do you know who has the final files?

Your finished book involves more than the printed copies. There are also the files used to create its interior and cover.

As an author, it's worth asking:

📘 Who keeps the final interior file?
🎨 Who has the final cover file?
💾 Can you receive copies for your own records?
🔄 How would you access them if you wanted to make updates later?

Keeping track of your final files can make future revisions, new editions, and other publishing decisions easier to manage.

Don't forget to ask about your files before the publishing process is complete.

Save this reminder for your publishing journey.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #BookPublishing #AuthorRights #PublishingTips$kof$ where post_id = (select id from public.posts where post_number = 33) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Your book is published. Congratulations! But do you know who has the final files?

Your finished book involves more than the printed copies. There are also the files used to create its interior and cover.

As an author, it's worth asking:

📘 Who keeps the final interior file?
🎨 Who has the final cover file?
💾 Can you receive copies for your own records?
🔄 How would you access them if you wanted to make updates later?

Keeping track of your final files can make future revisions, new editions, and other publishing decisions easier to manage.

Don't forget to ask about your files before the publishing process is complete.

Save this reminder for your publishing journey.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorResources #BookPublishing #AuthorRights #PublishingTips$kof$ where post_id = (select id from public.posts where post_number = 33) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Publishing your book doesn't mean your involvement with it is over.

One important question to ask before the process is complete is: Who holds the final files?

Your book's final interior and cover files may be needed if you decide to correct a detail, update information, prepare a new edition, or work with another production provider in the future.

Make sure you understand:

- Who retains the final files.
- Whether you can receive copies for your records.
- How you can request access later.
- Whether any conditions or fees apply.

Knowing where your files are—and how to access them—helps you plan for the long-term care of your book.

Have you ever thought about what happens to your book files after publication?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingIndustry #AuthorEducation #BookProduction #IndependentAuthors$kof$ where post_id = (select id from public.posts where post_number = 33) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Your Book Is Published. Who Holds the Final Files?

Seeing your book published is a milestone worth celebrating. But there's one practical detail authors shouldn't overlook: what happens to the final files after publication?

Your book has a finished interior and cover design. Those files are part of the work that brought your manuscript to life.

Knowing who holds them—and how you can access them—can matter later.

For example, you may want to:

- Correct a small error.
- Update information in a future edition.
- Make changes to the cover.
- Prepare the book for another format or printing arrangement.

Before the publishing process is complete, ask:

1. Who keeps the final interior file?
2. Who keeps the final cover file?
3. Can I receive copies for my own records?
4. What is the process for accessing these files in the future?
5. Are there any conditions or additional fees?

The answers may depend on your publishing agreement and the services you've arranged, so make sure the details are clear.

Your book may be published today, but you may want to work with it again tomorrow. Understanding where your final files are kept is one way to prepare for that future.

An important question for every author: Do you know who holds the final files for your book?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench  
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 33) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 33), '121926 - Post 2.png', 'https://drive.google.com/file/d/12l59tl9sr1sbTTeuLJm8XGKATKAOXaYC/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 33) and url = 'https://drive.google.com/file/d/12l59tl9sr1sbTTeuLJm8XGKATKAOXaYC/view?usp=drive_link');
-- Post 34
update public.posts set status = 'Work in Progress' where post_number = 34 and status <> 'Work in Progress';
update public.captions set body = $kof$“Without counsel purposes are disappointed: but in the multitude of counsellors they are established.” — Proverbs 15:22 (KJV)

Writing a book is a meaningful undertaking, but you don't have to figure out every step alone.

The right counsel can help you ask better questions, understand your options, and make decisions with greater confidence. What matters is knowing whose advice you can trust and taking time to understand the guidance you're given.

As you think about your book and its next steps, remember that seeking wisdom is part of the process.

Whose counsel do you trust with your book?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #Proverbs1522 #ChristianAuthors #WritingJourney #PublishingWisdom$kof$ where post_id = (select id from public.posts where post_number = 34) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$“Without counsel purposes are disappointed: but in the multitude of counsellors they are established.” — Proverbs 15:22 (KJV)

Writing a book is a meaningful undertaking, but you don't have to figure out every step alone.

The right counsel can help you ask better questions, understand your options, and make decisions with greater confidence. What matters is knowing whose advice you can trust and taking time to understand the guidance you're given.

As you think about your book and its next steps, remember that seeking wisdom is part of the process.

Whose counsel do you trust with your book?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #Proverbs1522 #ChristianAuthors #WritingJourney #PublishingWisdom$kof$ where post_id = (select id from public.posts where post_number = 34) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Publishing a book involves decisions that can shape the entire journey—from preparing the manuscript to choosing a publishing path and planning the launch.

You don't need to make every decision without guidance.

Proverbs 15:22 (KJV) reminds us:

“Without counsel purposes are disappointed: but in the multitude of counsellors they are established.”

Good counsel helps authors ask informed questions, consider their options, and move forward with a clearer understanding of the process.

The important part is choosing trusted sources of guidance and taking the time to understand the advice before acting on it.

Whose counsel do you trust when making decisions about your book?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #ChristianAuthors #PublishingJourney #AuthorResources #Proverbs1522$kof$ where post_id = (select id from public.posts where post_number = 34) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$You Don't Have to Make Every Publishing Decision Alone

Writing a book often begins with a personal message, an idea, or a story that has been waiting to be shared. But as the manuscript takes shape, questions begin to surface.

What should happen next? Which publishing path makes sense? What should you understand before making a commitment?

These are important decisions, and you don't have to approach them without guidance.

Proverbs 15:22 (KJV) says:

“Without counsel purposes are disappointed: but in the multitude of counsellors they are established.”

Seeking counsel doesn't mean handing your decisions over to someone else. It means making room for wisdom, asking questions, and taking time to understand the guidance you're receiving.

As an author, look for people who are willing to explain your options clearly, answer your questions honestly, and respect the message you want to share.

The goal isn't simply to move quickly. It's to move forward with understanding and confidence.

Whose counsel do you trust with your book?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 34) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 34), '122026 - Post 1.png', 'https://drive.google.com/file/d/1a_Ze1-h_3sOnFtwhellR6futqm4ErbDc/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 34) and url = 'https://drive.google.com/file/d/1a_Ze1-h_3sOnFtwhellR6futqm4ErbDc/view?usp=drive_link');
-- Post 35
update public.posts set status = 'Work in Progress' where post_number = 35 and status <> 'Work in Progress';
update public.captions set body = $kof$What would it feel like to hold your finished book with peace?

Imagine holding your book and knowing it was handled with care, excellence, and integrity. Every detail has been considered, and the message you've carried is ready to reach the readers God placed on your heart.

Publishing is about more than seeing your name on a cover. It's about preparing your message to be shared with purpose.

When you picture holding your finished book, what would that moment mean to you?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #ChristianAuthors #FaithAndPurpose #PublishingJourney #AuthorsWithPurpose$kof$ where post_id = (select id from public.posts where post_number = 35) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$What would it feel like to hold your finished book with peace?

Imagine holding your book and knowing it was handled with care, excellence, and integrity. Every detail has been considered, and the message you've carried is ready to reach the readers God placed on your heart.

Publishing is about more than seeing your name on a cover. It's about preparing your message to be shared with purpose.

When you picture holding your finished book, what would that moment mean to you?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #ChristianAuthors #FaithAndPurpose #PublishingJourney #AuthorsWithPurpose$kof$ where post_id = (select id from public.posts where post_number = 35) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$For an author, holding a finished book can represent months—or even years—of work, decisions, and dedication.

But the moment means even more when you know the publishing process was handled with care, excellence, and integrity.

A finished book should reflect the message you intended to share and be prepared for the readers you hope to reach.

The journey isn't only about getting a book published. It's about making thoughtful decisions along the way so you can move forward with confidence.

When you imagine holding your finished book, what would give you peace about the journey that brought it there?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #ChristianAuthors #PublishingServices #PurposeDrivenWork$kof$ where post_id = (select id from public.posts where post_number = 35) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$The Peace of Holding Your Finished Book

Imagine the moment you finally hold your finished book.

You turn the pages, look at the cover, and see the message you've spent so much time preparing. It's no longer just an idea or a manuscript on your computer. It's a book ready to be shared.

Now imagine having peace about the journey that brought it there.

You understand the decisions that were made. Your questions were heard. The work was handled with care, excellence, and integrity. And the finished book still reflects the message you wanted to share.

For many authors, that peace matters just as much as seeing the book in print.

Publishing is a process filled with choices. Taking time to understand those choices can help you move forward with greater confidence and keep your purpose in view.

Your message matters. And the readers God has placed on your heart matter, too.

When you picture holding your finished book, what would that moment mean to you?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 35) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 35), '122026 - Post 2.png', 'https://drive.google.com/file/d/1-eSTQMreyQ2-3peaeRON5os8Fi-F49Xe/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 35) and url = 'https://drive.google.com/file/d/1-eSTQMreyQ2-3peaeRON5os8Fi-F49Xe/view?usp=drive_link');
-- Post 36
update public.posts set status = 'Work in Progress' where post_number = 36 and status <> 'Work in Progress';
update public.captions set body = $kof$When you hold the first proof of your book, what will tell you it's ready?

It’s exciting to see your manuscript become a finished-looking book. But before you approve that proof, take time to look closely.

Do the words still sound like you? Is the text easy to read? Does the layout support the message? Are the details correct?

A polished book should look professional without losing the voice and message that made you write it in the first place.

What would you check first when reviewing your book proof?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #BookProof #ChristianAuthors #SelfPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 36) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$When you hold the first proof of your book, what will tell you it's ready?

It’s exciting to see your manuscript become a finished-looking book. But before you approve that proof, take time to look closely.

Do the words still sound like you? Is the text easy to read? Does the layout support the message? Are the details correct?

A polished book should look professional without losing the voice and message that made you write it in the first place.

What would you check first when reviewing your book proof?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #BookProof #ChristianAuthors #SelfPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 36) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$The first proof is an important checkpoint in the publishing process.

It gives authors an opportunity to review how their manuscript translates into a finished book—not just how it looks, but whether it still communicates what they intended.

Before approving a proof, consider checking:

- Whether the text is accurate and complete.
- Whether the layout is clear and consistent.
- Whether the cover and interior reflect the intended presentation.
- Whether the author's voice and message remain intact.

A professional-looking book should still feel like the author's book.

When you review your first proof, what will matter most to you?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #BookProduction #AuthorResources #PublishingJourney #ChristianAuthors$kof$ where post_id = (select id from public.posts where post_number = 36) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Your First Book Proof: What Will Tell You It's Ready?

There is something special about seeing your manuscript become a book for the first time.

The pages are laid out. The cover is in place. Your words are beginning to look like the finished work you've imagined.

But the first proof is more than a preview. It's an opportunity to review the book carefully before approving it.

Start with the words. Do they still sound like you? Is anything missing, repeated, or incorrect?

Then look at the presentation. Is the text easy to read? Are the headings and page numbers consistent? Does the layout make the book comfortable to follow? Does the cover represent the message inside?

Most importantly, does the finished presentation preserve the purpose and voice behind your manuscript?

A polished book should look professional while remaining true to the author and the message.

Take your time with this stage. Careful review can help you identify details that deserve attention before the book moves forward.

When you hold your first proof, what will you check first?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 36) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 36), '122126 - Post 1.png', 'https://drive.google.com/file/d/13KYgeMZQcIsNPclw_YglOFMTfEZv6MBq/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 36) and url = 'https://drive.google.com/file/d/13KYgeMZQcIsNPclw_YglOFMTfEZv6MBq/view?usp=drive_link');
-- Post 37
update public.posts set status = 'Work in Progress' where post_number = 37 and status <> 'Work in Progress';
-- Post 38
update public.posts set status = 'Work in Progress' where post_number = 38 and status <> 'Work in Progress';
update public.captions set body = $kof$Your book is finally live. Now, who are the first readers you hope will find it?

Before thinking about how to promote your book, take a moment to think about the people you wrote it for.

Who needs to hear your message? Where do those readers spend their time? Are they part of a community, a group, a church, or an online space where conversations about your topic already happen?

Knowing your intended readers is an important part of building your author platform. It helps you focus your efforts on reaching the people who may genuinely connect with your work.

Who are the first readers you hope will find your book, and where can you reach them?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorPlatform #ChristianAuthors #BookMarketing #FindYourReaders$kof$ where post_id = (select id from public.posts where post_number = 38) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Your book is finally live. Now, who are the first readers you hope will find it?

Before thinking about how to promote your book, take a moment to think about the people you wrote it for.

Who needs to hear your message? Where do those readers spend their time? Are they part of a community, a group, a church, or an online space where conversations about your topic already happen?

Knowing your intended readers is an important part of building your author platform. It helps you focus your efforts on reaching the people who may genuinely connect with your work.

Who are the first readers you hope will find your book, and where can you reach them?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorPlatform #ChristianAuthors #BookMarketing #FindYourReaders$kof$ where post_id = (select id from public.posts where post_number = 38) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Publishing your book is a major milestone. But once it's available, an important question follows:

Who do you want to reach?

Building an author platform starts with understanding your intended readers. Consider:

- Who would benefit from the message in your book?
- Where do those readers already gather?
- Which communities, professional networks, or online spaces are relevant to your subject?
- How can you participate in those spaces and build genuine connections?

You don't have to be everywhere. A more focused approach can help you spend your time connecting with the readers who are most likely to value your work.

Who are the first readers you hope will find your book, and where can you reach them?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorPlatform #AuthorDevelopment #BookMarketing #ChristianAuthors$kof$ where post_id = (select id from public.posts where post_number = 38) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Your Book Is Live. Who Are You Hoping Will Find It?

Seeing your book become available to readers is a meaningful milestone. After all the writing, editing, and publishing decisions, your message is finally out in the world.

But have you thought about who you want to reach first?

Start by thinking about the people you had in mind when you wrote your book.

Who might benefit from your experience, story, knowledge, or message? What questions are they asking? What communities do they belong to?

Your intended readers may already be gathering in places you know:

- Online communities and discussion groups.
- Churches, ministries, or local organizations.
- Professional networks related to your subject.
- Reading groups and communities built around shared interests.

The goal isn't to promote your book everywhere. It's to understand where meaningful connections can happen and how you can introduce your work to the people who may appreciate it.

This is one part of building your author platform. It involves more than having a social media page. It's about developing a connection with the audience you hope to serve.

Your book has a message. Now consider the people who need to hear it.

Who are the first readers you hope will find your book, and where do you think you can reach them?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 38) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 38), '122226 - Post 1.png', 'https://drive.google.com/file/d/1PQAbcdwvqqwznhfsWs0a-7iWTOAsflOD/view?usp=sharing', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 38) and url = 'https://drive.google.com/file/d/1PQAbcdwvqqwznhfsWs0a-7iWTOAsflOD/view?usp=sharing');
-- Post 39
update public.posts set status = 'Work in Progress' where post_number = 39 and status <> 'Work in Progress';
update public.captions set body = $kof$Your book is live. Congratulations! But what happens after launch day?

Getting your book published is a major milestone, but keeping it visible takes continued attention.

Authors may need to keep sharing their work, connecting with readers, exploring distribution opportunities, and finding ways to bring their books to new audiences.

Your book deserves more than a launch-day announcement.

What are you doing to keep your book in front of readers next month?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookMarketing #AuthorPlatform #PublishingPathways #ChristianAuthors$kof$ where post_id = (select id from public.posts where post_number = 39) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Your book is live. Congratulations! But what happens after launch day?

Getting your book published is a major milestone, but keeping it visible takes continued attention.

Authors may need to keep sharing their work, connecting with readers, exploring distribution opportunities, and finding ways to bring their books to new audiences.

Your book deserves more than a launch-day announcement.

What are you doing to keep your book in front of readers next month?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookMarketing #AuthorPlatform #PublishingPathways #ChristianAuthors$kof$ where post_id = (select id from public.posts where post_number = 39) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$Publishing your book is an important achievement. But a successful launch is not the end of the process.

After publication, authors still need to think about distribution, visibility, audience engagement, and ongoing promotion.

A book can be available for purchase and still need a thoughtful plan to help the right readers discover it.

The question isn't only how to publish your book. It's also how to continue putting it in front of the people who need its message.

What steps are you taking to keep your book visible beyond launch day?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #BookPublishing #AuthorPlatform #BookMarketing #PublishingStrategy$kof$ where post_id = (select id from public.posts where post_number = 39) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Your Book Is Published. Now What?

Seeing your book available to readers is a moment worth celebrating. You've reached an important milestone, but the work of helping readers discover your book continues.

After launch, authors may need to consider how their book will remain visible, where it will be distributed, and how they will continue connecting with their intended audience.

That doesn't mean you have to do everything at once. It means understanding that publication is one step in a longer journey.

A little planning beyond launch day can help you make more informed decisions about what comes next.

What will you do to keep your book in front of readers next month?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 39) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 39), '122226 - Post 2.png', 'https://drive.google.com/file/d/1QthVduqs0hs9Xs48NakzGM7DxoJIBa3Z/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 39) and url = 'https://drive.google.com/file/d/1QthVduqs0hs9Xs48NakzGM7DxoJIBa3Z/view?usp=drive_link');
-- Post 40
update public.posts set status = 'Work in Progress' where post_number = 40 and status <> 'Work in Progress';
update public.captions set body = $kof$✍️ WHAT PART OF YOUR MESSAGE DO YOU WANT YOUR READERS TO HEAR IN YOUR OWN VOICE?

Every book carries something personal. It may be a lesson, a memory, a testimony, or a message you've spent years finding the right words to express.

As your manuscript moves through editing and publishing, preserving your voice matters. The words should be polished, but the heart of your message should still sound like you.

Take a moment to think about the passage that means the most to you.

💬 If there were one passage in your book you would protect above all others, which would it be?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorVoice #WritingJourney #BookPublishing #AuthorJourney #PublishingWithPurpose$kof$ where post_id = (select id from public.posts where post_number = 40) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$✍️ WHAT PART OF YOUR MESSAGE DO YOU WANT YOUR READERS TO HEAR IN YOUR OWN VOICE?

Every book carries something personal. It may be a lesson, a memory, a testimony, or a message you've spent years finding the right words to express.

As your manuscript moves through editing and publishing, preserving your voice matters. The words should be polished, but the heart of your message should still sound like you.

Take a moment to think about the passage that means the most to you.

💬 If there were one passage in your book you would protect above all others, which would it be?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorVoice #WritingJourney #BookPublishing #AuthorJourney #PublishingWithPurpose$kof$ where post_id = (select id from public.posts where post_number = 40) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$A manuscript can be edited, refined, and prepared for publication without losing the author's voice.

Behind every book is a message the author wants readers to understand. It may come from professional experience, a personal lesson, a defining moment, or years of knowledge.

That is why preserving the meaning and intent behind the words is an important part of the publishing process.

As you prepare your manuscript, consider this:

What part of your message do you most want readers to hear in your own voice?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorVoice #BookPublishing #WritingAndPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 40) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$The Words That Matter Most Should Still Sound Like You

Every author has a reason for writing.

Sometimes it's a story that needs to be told. Sometimes it's knowledge gathered through years of experience. And sometimes it's a message the author feels called to share.

Whatever the reason, there are often certain passages that carry the heart of the entire book.

As a manuscript moves through editing and production, those important words deserve thoughtful attention. Editing can help make a message clearer and easier to follow, but the author's meaning, intent, and voice should remain central.

Think about the passage in your manuscript that means the most to you.

Which words would you want readers to remember? Which part of your message would you want them to hear exactly as you intended?

If there were one passage in your book you would protect above all others, which would it be?

I'd love to hear your thoughts.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 40) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 40), '122326 - Post 1.png', 'https://drive.google.com/file/d/1J9N9Cx-2aj3jAPPxS8QwSmwdIy8QR-VV/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 40) and url = 'https://drive.google.com/file/d/1J9N9Cx-2aj3jAPPxS8QwSmwdIy8QR-VV/view?usp=drive_link');
-- Post 41
update public.posts set status = 'Work in Progress' where post_number = 41 and status <> 'Work in Progress';
update public.captions set body = $kof$📚 CAN YOU NAME THE STEPS FROM MANUSCRIPT TO LAUNCH, IN ORDER?

Finishing your manuscript is a big accomplishment. But what happens between the final draft and holding your published book?

There are several stages to understand along the way:

1. Editing – Review and refine your manuscript.
2. Production – Prepare the book's interior and cover.
3. Final review – Check the proof and make sure everything is ready.
4. Release – Make the finished book available to readers.

Knowing what comes next can help you prepare, ask better questions, and make informed decisions throughout your publishing journey.

💬 Did you know these steps already, or is there one you'd like explained further?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingProcess #AuthorEducation #BookProduction #PublishingJourney #AspiringAuthors$kof$ where post_id = (select id from public.posts where post_number = 41) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$📚 CAN YOU NAME THE STEPS FROM MANUSCRIPT TO LAUNCH, IN ORDER?

Finishing your manuscript is a big accomplishment. But what happens between the final draft and holding your published book?

There are several stages to understand along the way:

1. Editing – Review and refine your manuscript.
2. Production – Prepare the book's interior and cover.
3. Final review – Check the proof and make sure everything is ready.
4. Release – Make the finished book available to readers.

Knowing what comes next can help you prepare, ask better questions, and make informed decisions throughout your publishing journey.

💬 Did you know these steps already, or is there one you'd like explained further?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingProcess #AuthorEducation #BookProduction #PublishingJourney #AspiringAuthors$kof$ where post_id = (select id from public.posts where post_number = 41) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$A finished manuscript is an important milestone, but it is only one part of bringing a book to publication.

Authors should understand the stages that follow, including editing, production, final review, and release.

Each stage has its own purpose, and knowing the general sequence can help authors plan ahead, understand what is expected, and ask informed questions before moving forward.

You don't need to know every technical detail on day one. But understanding the process is a useful place to start.

Can you name the steps from manuscript to launch, in order? Which stage would you like to understand better?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #BookPublishing #AuthorEducation #PublishingProcess #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 41) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$From Manuscript to Launch: Do You Know the Steps?

Finishing your manuscript is worth celebrating. But once the writing is complete, what comes next?

Bringing a book to publication involves several stages. Understanding the general process can help you know what to expect and prepare for the decisions ahead.

Here is a simple overview:

1. Editing

Your manuscript is reviewed and refined so the writing is clear, consistent, and ready for the next stage.

2. Production

The book is prepared for publication. This includes work on the interior layout and cover.

3. Final review

The proof gives you an opportunity to review how the finished book looks and check for any issues before release.

4. Release

Your book is made available to readers through the selected publishing and distribution arrangements.

The exact process and order of certain tasks can vary depending on the publishing path and the services involved. The important thing is to understand what each stage includes and what decisions you'll need to make.

Can you name the steps from manuscript to launch, in order? Which one would you like to learn more about?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 41) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 41), '122326 - Post 2.png', 'https://drive.google.com/file/d/1GnE5YNmU0rmlY536NO42XZIQYqV-PVlc/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 41) and url = 'https://drive.google.com/file/d/1GnE5YNmU0rmlY536NO42XZIQYqV-PVlc/view?usp=drive_link');
-- Post 42
update public.posts set status = 'Work in Progress' where post_number = 42 and status <> 'Work in Progress';
update public.captions set body = $kof$“This shall be written for the generation to come.” — Psalm 102:18 (KJV)

Christmas Eve often brings families together. Around the table, we share memories, remember loved ones, and tell stories that have been passed down through the years.

Some stories make us laugh. Others remind us of challenges we've overcome, lessons we've learned, and the faith that carried us through.

Those memories are part of a family's legacy. And sometimes, the stories we hear today are the ones future generations will treasure most.

As you spend time with family this Christmas Eve, take a moment to think:

Whose story in your family deserves to be written down?

Wishing you and your loved ones a blessed and meaningful Christmas Eve. ❤️

#KeysOnFirePublishing #ChristmasEve #FamilyLegacy #LegacyPreservation #FaithAndFamily #StoriesThatMatter$kof$ where post_id = (select id from public.posts where post_number = 42) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$“This shall be written for the generation to come.” — Psalm 102:18 (KJV)

Christmas Eve often brings families together. Around the table, we share memories, remember loved ones, and tell stories that have been passed down through the years.

Some stories make us laugh. Others remind us of challenges we've overcome, lessons we've learned, and the faith that carried us through.

Those memories are part of a family's legacy. And sometimes, the stories we hear today are the ones future generations will treasure most.

As you spend time with family this Christmas Eve, take a moment to think:

Whose story in your family deserves to be written down?

Wishing you and your loved ones a blessed and meaningful Christmas Eve. ❤️

#KeysOnFirePublishing #ChristmasEve #FamilyLegacy #LegacyPreservation #FaithAndFamily #StoriesThatMatter$kof$ where post_id = (select id from public.posts where post_number = 42) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$“This shall be written for the generation to come.” — Psalm 102:18 (KJV)

As families gather this Christmas Eve, stories often become part of the celebration.

We remember the people who came before us, the experiences that shaped our families, and the lessons passed from one generation to another.

These stories hold more than memories. They help preserve family history, values, faith, and the experiences that might otherwise be lost with time.

Today is a good reminder to listen, ask questions, and make room for the stories that deserve to be remembered.

Whose story in your family deserves to be written down for the next generation?

Wishing you and your family a blessed Christmas Eve.

#FamilyLegacy #LegacyPreservation #ChristmasEve #FaithAndFamily #StoriesThatMatter$kof$ where post_id = (select id from public.posts where post_number = 42) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$The Stories We Pass Down

“This shall be written for the generation to come.” — Psalm 102:18 (KJV)

Christmas Eve has a way of bringing families together.

It's a time for shared meals, familiar traditions, laughter, and memories. Someone may tell a story you've heard many times before. Another family member may share something you've never known.

And sometimes, in those simple conversations, we discover just how much of our family history lives in the stories we tell.

There are stories about where we came from, the challenges our loved ones faced, the faith that carried them, and the lessons they hoped the next generation would remember.

Those stories deserve to be heard.

As you spend time with family this Christmas Eve, consider asking an older relative about a memory from their childhood, a turning point in their life, or a lesson they hope their family will carry forward.

You may discover a story that deserves to be preserved for generations to come.

Whose story in your family deserves to be written down?

Wishing you and your loved ones a blessed Christmas Eve, filled with meaningful moments and memories worth keeping.

#ChristmasEve #FamilyLegacy #LegacyPreservation #FaithAndFamily #StoriesThatMatter$kof$ where post_id = (select id from public.posts where post_number = 42) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 42), '122426 - Post 1.png', 'https://drive.google.com/file/d/1nK4-L62AgNML1g3V9J9Ycu43cj6D2YPH/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 42) and url = 'https://drive.google.com/file/d/1nK4-L62AgNML1g3V9J9Ycu43cj6D2YPH/view?usp=drive_link');
-- Post 43
update public.posts set status = 'Work in Progress' where post_number = 43 and status <> 'Work in Progress';
update public.captions set body = $kof$This season we remember that God sent His Word to dwell among us. Some of you have spent years carrying a word He placed on your heart: a testimony, a lesson, a story of how He brought you through.

“Write the vision, and make it plain upon tables, that he may run that readeth it.” — Habakkuk 2:2 (KJV)

If your manuscript is finished, or still waiting to be finished, rest in this today. The message matters. The next steps can wait until after Christmas dinner.

Merry Christmas from all of us at Keys On Fire Publishing. Unlocking Truth, Igniting Hearts.$kof$ where post_id = (select id from public.posts where post_number = 43) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$This season we remember that God sent His Word to dwell among us. Some of you have spent years carrying a word He placed on your heart: a testimony, a lesson, a story of how He brought you through.

“Write the vision, and make it plain upon tables, that he may run that readeth it.” — Habakkuk 2:2 (KJV)

If your manuscript is finished, or still waiting to be finished, rest in this today. The message matters. The next steps can wait until after Christmas dinner.

Merry Christmas from all of us at Keys On Fire Publishing. Unlocking Truth, Igniting Hearts.$kof$ where post_id = (select id from public.posts where post_number = 43) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$This season we remember that God sent His Word to dwell among us.

Some of you have spent years carrying a word He placed on your heart: a testimony, a lesson, a story of how He brought you through.

“Write the vision, and make it plain upon tables, that he may run that readeth it.” — Habakkuk 2:2 (KJV)

If your manuscript is finished, or still waiting to be finished, rest in this today. The message matters. The next steps can wait until after Christmas dinner.

Merry Christmas from all of us at Keys On Fire Publishing. Unlocking Truth, Igniting Hearts.$kof$ where post_id = (select id from public.posts where post_number = 43) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$The Message Matters

This season we remember that God sent His Word to dwell among us.

Some of you have spent years carrying a word He placed on your heart: a testimony, a lesson, a story of how He brought you through.

“Write the vision, and make it plain upon tables, that he may run that readeth it.” — Habakkuk 2:2 (KJV)

If your manuscript is finished, or still waiting to be finished, rest in this today. The message matters. The next steps can wait until after Christmas dinner.

Merry Christmas from all of us at Keys On Fire Publishing. Unlocking Truth, Igniting Hearts.$kof$ where post_id = (select id from public.posts where post_number = 43) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 43), '122526 Post 1.png', 'https://drive.google.com/file/d/1BhxLi6ElGZVxJAsSS0f32QU1nQq4RSCr/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 43) and url = 'https://drive.google.com/file/d/1BhxLi6ElGZVxJAsSS0f32QU1nQq4RSCr/view?usp=drive_link');
-- Post 44
update public.posts set status = 'Work in Progress' where post_number = 44 and status <> 'Work in Progress';
update public.captions set body = $kof$Before committing to a publishing service, do you understand what you're actually getting?

Knowing what each step includes, what it costs, and what decisions remain yours can make a big difference.

You deserve to understand your options before making a commitment. The more you know, the more confidently you can choose your publishing path.

Explore the Publishing Pathways Compass Academy and take time to understand the journey ahead.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingEducation #ChristianAuthors #SelfPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 44) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Before committing to a publishing service, do you understand what you're actually getting?

Knowing what each step includes, what it costs, and what decisions remain yours can make a big difference.

You deserve to understand your options before making a commitment. The more you know, the more confidently you can choose your publishing path.

Explore the Publishing Pathways Compass Academy and take time to understand the journey ahead.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingEducation #ChristianAuthors #SelfPublishing #AuthorJourney$kof$ where post_id = (select id from public.posts where post_number = 44) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$A publishing decision should begin with understanding, not pressure.

Before committing to a service, authors should know what is included, what the costs cover, and which decisions remain theirs.

When you understand the process, you have more room to compare your options and choose a publishing path that aligns with your goals.

The Publishing Pathways Compass Academy helps authors explore the publishing journey and understand the choices ahead.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingIndustry #AuthorEducation #SelfPublishing #PublishingJourney #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 44) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Understand Before You Commit

Publishing a book involves decisions, services, and costs. Before committing to a publishing path, it's important to understand what each step involves.

What does a service actually include? What are you paying for? Which decisions remain yours as the author?

These questions matter. Understanding your options gives you more room to make informed choices and find a path that fits your goals.

The Publishing Pathways Compass Academy is a place to begin exploring those decisions and learning more about the publishing journey.

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 44) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 44), '122626 - Post 1.png', 'https://drive.google.com/file/d/1U5G4aI1wtFdFTG4PdstaBuppTU7RluHh/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 44) and url = 'https://drive.google.com/file/d/1U5G4aI1wtFdFTG4PdstaBuppTU7RluHh/view?usp=drive_link');
-- Post 45
update public.posts set status = 'Work in Progress' where post_number = 45 and status <> 'Work in Progress';
update public.captions set body = $kof$Publishing your book is a major milestone, but what happens after launch day?

Your book may be published, but there are still things to understand and manage:

- Who has access to your publishing accounts?
- Do you understand how your royalties are handled?
- Do you know what rights and responsibilities you retain?
- How will you continue building your author platform?

Publishing is not just about getting your book out into the world. It's also about being prepared to care for it afterward.

What does caring for your book look like after launch day?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookPublishing #AuthorEducation #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 45) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Publishing your book is a major milestone, but what happens after launch day?

Your book may be published, but there are still things to understand and manage:

- Who has access to your publishing accounts?
- Do you understand how your royalties are handled?
- Do you know what rights and responsibilities you retain?
- How will you continue building your author platform?

Publishing is not just about getting your book out into the world. It's also about being prepared to care for it afterward.

What does caring for your book look like after launch day?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookPublishing #AuthorEducation #SelfPublishing$kof$ where post_id = (select id from public.posts where post_number = 45) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$A book launch is a milestone, not the end of an author's responsibilities.

After publication, authors should understand how to manage their publishing accounts, monitor royalties, keep track of their rights, and maintain their author platform.

Being prepared for these responsibilities can help authors make informed decisions long after their books reach readers.

Publishing your book is one step. Knowing how to steward it is another.

What does caring for your book look like after launch day?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#PublishingIndustry #AuthorEducation #BookPublishing #AuthorPlatform #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 45) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Your Book Is Published. What Comes Next?

Seeing your book published is a wonderful milestone. But an author's work doesn't necessarily end when the book becomes available.

There are still important things to understand and manage:

- Publishing accounts: Know who has access and how to review your book's information.
- Royalties: Understand how payments are calculated and where to find your reports.
- Rights and responsibilities: Know what you retain and what you have agreed to.
- Author platform: Continue building connections with the readers who may benefit from your message.

Being prepared for what comes after publication helps you remain informed and involved in your book's journey.

What does caring for your book look like after launch day?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 45) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 45), '122626 - Post 2.png', 'https://drive.google.com/file/d/1P8ZH2KCUhRjOQ80qTNIXQZpnk6_uPAZN/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 45) and url = 'https://drive.google.com/file/d/1P8ZH2KCUhRjOQ80qTNIXQZpnk6_uPAZN/view?usp=drive_link');
-- Post 46
update public.posts set status = 'Work in Progress' where post_number = 46 and status <> 'Work in Progress';
update public.captions set body = $kof$As the year comes to a close, it's a good time to reflect on how we spend the days God gives us.

Some dreams take time. Some assignments require patience, preparation, and faith. But the work God has placed on our hearts is worth giving thoughtful attention to.

“So teach us to number our days, that we may apply our hearts unto wisdom.” — Psalm 90:12 (KJV)

May we enter the coming year with wisdom, purpose, and a heart ready to do the work before us.

What do you want to do with the days God gives you in 2027?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #FaithAndPurpose #ChristianAuthors #Psalm9012 #NewYearReflection$kof$ where post_id = (select id from public.posts where post_number = 46) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$As the year comes to a close, it's a good time to reflect on how we spend the days God gives us.

Some dreams take time. Some assignments require patience, preparation, and faith. But the work God has placed on our hearts is worth giving thoughtful attention to.

“So teach us to number our days, that we may apply our hearts unto wisdom.” — Psalm 90:12 (KJV)

May we enter the coming year with wisdom, purpose, and a heart ready to do the work before us.

What do you want to do with the days God gives you in 2027?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #FaithAndPurpose #ChristianAuthors #Psalm9012 #NewYearReflection$kof$ where post_id = (select id from public.posts where post_number = 46) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$As 2026 comes to a close, this is an opportunity to reflect on how we have used the time and opportunities entrusted to us.

Meaningful work often requires patience, preparation, and consistent effort. The goals we carry into a new year deserve thoughtful attention and wise decisions.

“So teach us to number our days, that we may apply our hearts unto wisdom.” — Psalm 90:12 (KJV)

May 2027 bring renewed purpose and wisdom as we continue the work placed before us.

What do you want to do with the days God gives you in 2027?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#FaithAndPurpose #ChristianAuthors #PurposefulLiving #NewYearReflection #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 46) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Numbering Our Days with Wisdom

As the year comes to a close, it's a good time to pause and reflect.

How have we spent the days God has given us? What have we learned? What work is still waiting for our attention?

Some dreams take time. Some assignments require patience, preparation, and faith. We don't have to accomplish everything at once, but we can choose to approach the days ahead with wisdom and purpose.

“So teach us to number our days, that we may apply our hearts unto wisdom.” — Psalm 90:12 (KJV)

As we look toward 2027, may we give thoughtful attention to the work God has placed on our hearts.

What do you want to do with the days God gives you in 2027?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 46) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 46), '122726 - Post 1.png', 'https://drive.google.com/file/d/19zzuqQ9UJ4ss-5oqHNiAQb0d0yaMi_vu/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 46) and url = 'https://drive.google.com/file/d/19zzuqQ9UJ4ss-5oqHNiAQb0d0yaMi_vu/view?usp=drive_link');
-- Post 47
update public.posts set status = 'Work in Progress' where post_number = 47 and status <> 'Work in Progress';
update public.captions set body = $kof$Imagine your book launches tomorrow. Where would you tell people to find it?

Having a place to connect with readers before launch day can make a difference. It might be an author page, an email list, your church community, or a group that already shares an interest in your message.

You don't have to reach everyone. Start by thinking about the people who would genuinely want to hear what you have to say.

Where do your readers already gather?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorPlatform #ChristianAuthors #BookMarketing #PublishingJourney$kof$ where post_id = (select id from public.posts where post_number = 47) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Imagine your book launches tomorrow. Where would you tell people to find it?

Having a place to connect with readers before launch day can make a difference. It might be an author page, an email list, your church community, or a group that already shares an interest in your message.

You don't have to reach everyone. Start by thinking about the people who would genuinely want to hear what you have to say.

Where do your readers already gather?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorPlatform #ChristianAuthors #BookMarketing #PublishingJourney$kof$ where post_id = (select id from public.posts where post_number = 47) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$If your book launched tomorrow, would you know where to direct potential readers?

Building an author platform before publication gives you a place to connect with people who may be interested in your message.

That could include:
- An author website or page
- An email list
- A professional or community network
- A church or group connected to your book's subject

The goal isn't simply to reach a large audience. It's to build meaningful connections with the readers your book is intended to serve.

Where do your readers already gather?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#AuthorPlatform #BookMarketing #PublishingIndustry #AuthorEducation #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 47) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Where Will Your Readers Find You?

Imagine your book launches tomorrow. Someone hears about it and wants to read it. Where would you send them?

This is worth thinking about before publication.

An author platform gives readers a place to discover your work and stay connected. It might be a website, an author page, an email list, or a community where people already share an interest in your message.

You don't need to be everywhere. Start with the places where your potential readers already gather.

Building those connections before launch day can help you prepare for the moment your book is ready to meet its audience.

Where do your readers already gather?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 47) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 47), '122826 - Post 1.png', 'https://drive.google.com/file/d/1YBWltuIbAG4yL51eZpucyOJohfG6zpn9/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 47) and url = 'https://drive.google.com/file/d/1YBWltuIbAG4yL51eZpucyOJohfG6zpn9/view?usp=drive_link');
-- Post 48
update public.posts set status = 'Work in Progress' where post_number = 48 and status <> 'Work in Progress';
update public.captions set body = $kof$Publishing your book is one milestone. But have you thought about what you want to be able to do with it a year from now?

Maybe you want to update the manuscript, order more copies, review your sales reports, or make changes as your message reaches more readers.

Thinking about those future needs now can help you ask better questions and make more informed publishing decisions.

What do you want to be able to do with your book a year after launch?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookPublishing #ChristianAuthors #PublishingEducation$kof$ where post_id = (select id from public.posts where post_number = 48) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Publishing your book is one milestone. But have you thought about what you want to be able to do with it a year from now?

Maybe you want to update the manuscript, order more copies, review your sales reports, or make changes as your message reaches more readers.

Thinking about those future needs now can help you ask better questions and make more informed publishing decisions.

What do you want to be able to do with your book a year after launch?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #BookPublishing #ChristianAuthors #PublishingEducation$kof$ where post_id = (select id from public.posts where post_number = 48) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$A year after publication, your book may still need your attention.

You might want to update the files, order additional copies, review sales reports, or explore new ways to reach readers.

These are worth considering before choosing a publishing path. Understanding what you can access, manage, and change after publication helps you plan beyond the launch.

Think about your long-term goals, not just the day your book becomes available.

What do you want to be able to do with your book a year after launch?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#AuthorEducation #PublishingJourney #BookPublishing #AuthorPlatform #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 48) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Think Beyond Your Book Launch

Publishing your book is an important milestone, but your plans for it shouldn't stop there.

Imagine looking back a year after launch. What would you want to be able to do?

Perhaps you want to:
- Update your manuscript or book files.
- Order more copies when needed.
- Review your sales and royalty reports.
- Continue reaching new readers.

These possibilities are worth thinking about before you commit to a publishing arrangement. Ask what access you'll have, what changes you can make, and what responsibilities you'll need to manage.

A little planning now can help you make decisions with your long-term goals in mind.

What do you want to be able to do with your book a year after launch?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 48) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 48), '122926 - Post 1.png', 'https://drive.google.com/file/d/1QoUeMfSx1j8QrHREOKIlGVFPIkpTZstP/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 48) and url = 'https://drive.google.com/file/d/1QoUeMfSx1j8QrHREOKIlGVFPIkpTZstP/view?usp=drive_link');
-- Post 49
update public.posts set status = 'Work in Progress' where post_number = 49 and status <> 'Work in Progress';
update public.captions set body = $kof$Before 2026 comes to a close, take a moment to look back.

Maybe you finished your manuscript, published your first book, started writing again, or finally took a step toward something you've been putting off.

Not every accomplishment has to be big to matter. Sometimes, simply starting or refusing to give up is worth celebrating.

Give yourself credit for how far you've come.

Looking back on 2026, what did you finish that you never thought you would?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #YearEndReflection #AuthorJourney #WritingJourney #CelebrateProgress$kof$ where post_id = (select id from public.posts where post_number = 49) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$Before 2026 comes to a close, take a moment to look back.

Maybe you finished your manuscript, published your first book, started writing again, or finally took a step toward something you've been putting off.

Not every accomplishment has to be big to matter. Sometimes, simply starting or refusing to give up is worth celebrating.

Give yourself credit for how far you've come.

Looking back on 2026, what did you finish that you never thought you would?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #YearEndReflection #AuthorJourney #WritingJourney #CelebrateProgress$kof$ where post_id = (select id from public.posts where post_number = 49) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$As 2026 comes to a close, it's worth taking time to recognize what we've accomplished.

Perhaps you completed a manuscript, published a book, developed a new idea, or finally took the first step toward a goal you've carried for years.

Progress doesn't always look like a major milestone. Sometimes, the most meaningful achievement is simply following through.

Before setting new goals for 2027, take a moment to acknowledge the work you've already done.

Looking back on 2026, what did you finish that you never thought you would?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#YearEndReflection #ProfessionalGrowth #WritingJourney #AuthorCommunity #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 49) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$Take a Moment to Celebrate How Far You've Come

Before 2026 comes to a close, take a moment to look back at what you've accomplished.

Maybe you finished a manuscript, published your first book, returned to a writing project, or finally took a step toward an idea you've carried for years.

Sometimes we spend so much time thinking about what still needs to be done that we forget to recognize what we've already completed.

Not every accomplishment has to be big to matter. Starting again, staying committed, and making progress are worth celebrating too.

As you prepare for a new year, give yourself credit for how far you've come.

Looking back on 2026, what did you finish that you never thought you would?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 49) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 49), '123026 - Post 1.png', 'https://drive.google.com/file/d/1Wu9xvb0bWDJtcj9eDtsaRZ4WM4N-oK0_/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 49) and url = 'https://drive.google.com/file/d/1Wu9xvb0bWDJtcj9eDtsaRZ4WM4N-oK0_/view?usp=drive_link');
-- Post 50
update public.posts set status = 'Work in Progress' where post_number = 50 and status <> 'Work in Progress';
update public.captions set body = $kof$As 2026 comes to a close, some manuscripts are still waiting for their next chapter.

Maybe you're unsure about editing, choosing a publishing path, understanding the costs, or simply deciding where to begin.

You don't have to figure everything out today. Sometimes, moving forward starts with identifying the one question you need answered.

If your manuscript is still on your computer, which decision keeps you coming back to it?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #WritingJourney #ChristianAuthors #PublishingQuestions$kof$ where post_id = (select id from public.posts where post_number = 50) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$As 2026 comes to a close, some manuscripts are still waiting for their next chapter.

Maybe you're unsure about editing, choosing a publishing path, understanding the costs, or simply deciding where to begin.

You don't have to figure everything out today. Sometimes, moving forward starts with identifying the one question you need answered.

If your manuscript is still on your computer, which decision keeps you coming back to it?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #AuthorJourney #WritingJourney #ChristianAuthors #PublishingQuestions$kof$ where post_id = (select id from public.posts where post_number = 50) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$As the year comes to a close, it's worth thinking about the projects we've carried with us throughout 2026.

For some authors, the manuscript is complete but the next decision remains unclear. It might involve editing, publishing options, costs, or understanding what happens after signing an agreement.

You don't need to solve every question at once. Identifying the decision that needs attention can be a meaningful first step.

If your manuscript is still on your computer, which decision keeps you coming back to it?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#AuthorEducation #PublishingJourney #WritingGoals #ChristianAuthors #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 50) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$The Decision Still Waiting for You

As 2026 comes to a close, think about the manuscript that may still be sitting on your computer.

Maybe the writing is finished, but you're unsure what comes next. Perhaps you're thinking about editing, comparing publishing options, understanding the costs, or deciding whether you're ready to move forward.

Sometimes, it's not the writing that holds us back. It's the decisions surrounding what happens after the final page.

You don't have to figure everything out at once. Start by identifying the one question that needs an answer.

If your manuscript is still on your computer, which decision keeps you coming back to it?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 50) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 50), '123126 - Post 1.png', 'https://drive.google.com/file/d/1k4l0-iMYTbrS-OC9CUHR4jpRY2biX6-K/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 50) and url = 'https://drive.google.com/file/d/1k4l0-iMYTbrS-OC9CUHR4jpRY2biX6-K/view?usp=drive_link');
-- Post 51
update public.posts set status = 'Work in Progress' where post_number = 51 and status <> 'Work in Progress';
update public.captions set body = $kof$If your manuscript has been sitting on your computer, you don’t have to figure out every step at once.

Start by understanding one decision: what kind of review your book needs, what a publishing quote should include, or what you keep when you sign.

Knowledge First. Choice Always.™

Drop your question in the comments. I’ll answer as many as I can in January.

What’s the one publishing question you want answered this year?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingQuestions #AuthorJourney #ChristianAuthors #PublishingEducation$kof$ where post_id = (select id from public.posts where post_number = 51) and platform = 'Facebook' and body = '';
update public.captions set body = $kof$If your manuscript has been sitting on your computer, you don’t have to figure out every step at once.

Start by understanding one decision: what kind of review your book needs, what a publishing quote should include, or what you keep when you sign.

Knowledge First. Choice Always.™

Drop your question in the comments. I’ll answer as many as I can in January.

What’s the one publishing question you want answered this year?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#KeysOnFirePublishing #PublishingQuestions #AuthorJourney #ChristianAuthors #PublishingEducation$kof$ where post_id = (select id from public.posts where post_number = 51) and platform = 'Instagram' and body = '';
update public.captions set body = $kof$You don't have to understand every part of the publishing process before taking the next step.

Start with one important question.

It might be about the type of review your manuscript needs, what a publishing quote should include, or what rights and responsibilities you retain when signing an agreement.

As we head into 2027, let's make room for better questions and more informed decisions.

Drop your publishing question in the comments. I'll answer as many as I can in January.

What's the one publishing question you want answered this year?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

#AuthorEducation #PublishingIndustry #PublishingQuestions #ChristianAuthors #KeysOnFirePublishing$kof$ where post_id = (select id from public.posts where post_number = 51) and platform = 'LinkedIn' and body = '';
update public.captions set body = $kof$What Is Your One Publishing Question?

If your manuscript has been sitting on your computer, you don’t have to figure out every step at once.

Sometimes the best place to begin is with one question.

What kind of review does your book need? What should a publishing quote include? What do you keep when you sign a publishing agreement?

Understanding one decision at a time can help make the publishing process easier to navigate.

As we move into January, I want to hear what's on your mind. Drop your question in the comments. I'll answer as many as I can in January.

What's the one publishing question you want answered this year?

🌐 Explore Keys On Fire Publishing⁠: https://keysonfirepublishing.com/
▶️ Watch Keys On Fire TV on YouTube⁠: https://www.youtube.com/@KeysOnFireTV

Knowledge First. Choice Always.

Barbara Wrench
Keys On Fire Publishing$kof$ where post_id = (select id from public.posts where post_number = 51) and platform = 'Substack' and body = '';
insert into public.materials (post_id, label, url, position) select (select id from public.posts where post_number = 51), '123126 Post 2.png', 'https://drive.google.com/file/d/1HBbeZN5it2N3khgknqRHzXHye0L4bGLK/view?usp=drive_link', 0 where not exists (select 1 from public.materials where post_id = (select id from public.posts where post_number = 51) and url = 'https://drive.google.com/file/d/1HBbeZN5it2N3khgknqRHzXHye0L4bGLK/view?usp=drive_link');

commit;

-- CHECK 1: you should see Not Started 1, Posted 14, Scheduled 15, Work in Progress 21.
select status, count(*) from public.posts group by status order by status;

-- CHECK 2: posts and captions that DON'T match the sheet. Normally this shows no rows.
-- If a row appears, that caption was edited in the app after the first import, so I kept your edit.
select p.post_number, c.platform from public.captions c join public.posts p on p.id = c.post_id
join (values
(1, 'Facebook', '8ff3366f8512a90adb9aac5340088274'),
(1, 'Instagram', 'd8f649c1b642ee85bbda90a4cc403402'),
(1, 'LinkedIn', 'd079d7b18e904d573c80ae246651677e'),
(1, 'Substack', '1fd45025ea1ac4cdcf4849a0b2842388'),
(2, 'Facebook', 'ddd125ca1cc4aaa760245b58674d3541'),
(2, 'Instagram', 'ddd125ca1cc4aaa760245b58674d3541'),
(2, 'LinkedIn', 'cd728fe6a3eb7c2624ae3f9fc171d60b'),
(2, 'Substack', '1bd3c064e0d07c407e81d074d4c1eae4'),
(3, 'Facebook', 'bac71dd8b48fc4b30a5d73e414a49bf2'),
(3, 'Instagram', 'bac71dd8b48fc4b30a5d73e414a49bf2'),
(3, 'LinkedIn', '4853bda86d7ce81161d9f34f362398c4'),
(3, 'Substack', 'ee93a52a112bb2402d8f94cd311df520'),
(4, 'Facebook', '0e30542a749da0eb51964fa99d2ae8cf'),
(4, 'Instagram', '0e30542a749da0eb51964fa99d2ae8cf'),
(4, 'LinkedIn', '94c9e99d05cc3ce904793511f046eaf8'),
(4, 'Substack', '6d7bd654d2a06f6251267a487b2279b0'),
(5, 'Facebook', '277883e40a14d7bd6972cf6da61d8701'),
(5, 'Instagram', '277883e40a14d7bd6972cf6da61d8701'),
(5, 'LinkedIn', '60d89d59dd7a28167aede209c89df419'),
(5, 'Substack', '39431f35fcec23826ec68220511fcf89'),
(6, 'Facebook', 'ccb3a970e676d1e4c34ec1c8ec441be8'),
(6, 'Instagram', 'ccb3a970e676d1e4c34ec1c8ec441be8'),
(6, 'LinkedIn', 'f207c6ae71b2874ab1dddf7021bb0b6a'),
(6, 'Substack', '8108884e8a7646995706145312b763ae'),
(7, 'Facebook', 'a1356e148f1f3b2ede7e4ea72283cea7'),
(7, 'Instagram', 'a1356e148f1f3b2ede7e4ea72283cea7'),
(7, 'LinkedIn', 'e28e2cf906d4d141f8b4333e4d58a2f0'),
(7, 'Substack', 'feb076283147b44b4e60814d570c4ca6'),
(8, 'Facebook', '91400ebdd80f2d708a16adeed8dae447'),
(8, 'Instagram', '129240b9d682bc7acb5893dc255d9521'),
(8, 'LinkedIn', 'f4697d41ec225a06d3a21a217fc43bcc'),
(8, 'Substack', 'ca4ec6151f63d2a8915e808806716f87'),
(9, 'Facebook', 'e93c798cc41ff70f485e5b34ba5367dc'),
(9, 'Instagram', 'e93c798cc41ff70f485e5b34ba5367dc'),
(9, 'LinkedIn', 'b22b896795886be855ed2c196a337559'),
(9, 'Substack', '729851fdab7450130875b72a568314b4'),
(10, 'Facebook', 'd91b30d2aa06edfb8c49ba807e7daa96'),
(10, 'Instagram', 'd91b30d2aa06edfb8c49ba807e7daa96'),
(10, 'LinkedIn', '7d4f972d3fa2f6ba9abefb8cb8894cac'),
(10, 'Substack', 'a9bf6781636aac6ca6dd2358c02d7bfa'),
(11, 'Facebook', 'acf2426370525cded0eda4ab8c1b77e1'),
(11, 'Instagram', 'acf2426370525cded0eda4ab8c1b77e1'),
(11, 'LinkedIn', '0cfa4c9205d581c97eb43e9210e35188'),
(11, 'Substack', 'e5fa5640db2656c81c2ac99c763c5603'),
(12, 'Facebook', 'e00e10fef2f319665c0dd119d34ba6ad'),
(12, 'Instagram', 'e00e10fef2f319665c0dd119d34ba6ad'),
(12, 'LinkedIn', '2acbe916115d6c32b6494a89462a9e52'),
(12, 'Substack', '864c28461c7c7db342d3924f5a99f3e6'),
(13, 'Facebook', '77e62e6d4f8228543b7c5fa7a8105284'),
(13, 'Instagram', '77e62e6d4f8228543b7c5fa7a8105284'),
(13, 'LinkedIn', '6d4784b2ea93462c8b386502b63241b2'),
(13, 'Substack', '383f2fab5474d08bf7bd9dc71da88cd0'),
(14, 'Facebook', '326d4b3a1ade67800392edff3dd0a852'),
(14, 'Instagram', '326d4b3a1ade67800392edff3dd0a852'),
(14, 'LinkedIn', '69bc7aff8ba120f0582a3fd25f18fe4f'),
(14, 'Substack', '38012cc1b560c672fe4a4e7ba9d18a8d'),
(15, 'Facebook', '3869c1a70f8dffefb49da52f2da50968'),
(15, 'Instagram', '3869c1a70f8dffefb49da52f2da50968'),
(15, 'LinkedIn', '29626cd44975e3fd10f7575b29063cee'),
(15, 'Substack', '017c8ff1e8d6e9603b5957a8a8a98302'),
(16, 'Facebook', '88e7ac203db7a6581d77fc5620636a10'),
(16, 'Instagram', '88e7ac203db7a6581d77fc5620636a10'),
(16, 'LinkedIn', 'e8dba56ca1706af6258af3f0a5db4388'),
(16, 'Substack', 'c5d268f483f353ff808cd69be83471f8'),
(17, 'Facebook', '644b7cdad542f698323095f2355d472b'),
(17, 'Instagram', '644b7cdad542f698323095f2355d472b'),
(17, 'LinkedIn', '66bd7be02c6b0e15d11591432974cd01'),
(17, 'Substack', '0fc941caee1684238cb8f9b75d8aec9a'),
(18, 'Facebook', 'f0e6de9cf175b35e7906e66f95270856'),
(18, 'Instagram', 'f0e6de9cf175b35e7906e66f95270856'),
(18, 'LinkedIn', '63100a0d213076cc8248ded4a0a54e0b'),
(18, 'Substack', '7811fccd1de5ab459a0d369e24d78866'),
(19, 'Facebook', '477cceda5f9005d402186593dfcfe1a9'),
(19, 'Instagram', '477cceda5f9005d402186593dfcfe1a9'),
(19, 'LinkedIn', '31c130bf59771e3040f09d9f167eea24'),
(19, 'Substack', '785add14afc9331e43f3efa8e397e13c'),
(20, 'Facebook', '4de9fa4084e49b303fcea36686014f2b'),
(20, 'Instagram', '4de9fa4084e49b303fcea36686014f2b'),
(20, 'LinkedIn', '530aae94453b0ac6a5e0bad42a7c6fbc'),
(20, 'Substack', '513c15c1e313b22aa62b894294307d81'),
(21, 'Facebook', 'dfeb0831bcec142de232e9f1afa862e4'),
(21, 'Instagram', 'dfeb0831bcec142de232e9f1afa862e4'),
(21, 'LinkedIn', 'f5d124f26d48ecd7d152cde3c0f2faed'),
(21, 'Substack', '5f9de22bbe33e043ffac6bd8429e61ca'),
(23, 'Facebook', '3269cf787da1bdd03fa8b4b4e603cba7'),
(23, 'Instagram', '3269cf787da1bdd03fa8b4b4e603cba7'),
(23, 'LinkedIn', 'fa7d4217168672cea374f8a0a4449ae6'),
(23, 'Substack', '55504449407b195164ba63c6ecece397'),
(24, 'Facebook', '68278d278b0e6b499ed08b002271efcc'),
(24, 'Instagram', '68278d278b0e6b499ed08b002271efcc'),
(24, 'LinkedIn', 'f85d7cd96f1a24b7e2653830cb94e749'),
(24, 'Substack', 'ce7e9c5b4145fecc3a5e4bab173a6f98'),
(25, 'Facebook', 'c5f27e2711d4d63e84d0621c1c493590'),
(25, 'Instagram', 'c5f27e2711d4d63e84d0621c1c493590'),
(25, 'LinkedIn', '7c67a82e72ab976de0e098fa335f6457'),
(25, 'Substack', 'eeec0e7020d6617e9f2f967a4a31b047'),
(26, 'Facebook', '9fcc1f7a1b24a497c7d49bc40ad92d33'),
(26, 'Instagram', '9fcc1f7a1b24a497c7d49bc40ad92d33'),
(26, 'LinkedIn', '629c2ece056e5f5e48d72df7b2d9fefe'),
(26, 'Substack', 'a0b663ac4dc37abd20dc6592ee5732e1'),
(27, 'Facebook', 'e219a2c74143f70e45ac8b1665d1b8c9'),
(27, 'Instagram', 'e219a2c74143f70e45ac8b1665d1b8c9'),
(27, 'LinkedIn', '3e0d279bbbb7ff0e27505450e9e05e0f'),
(27, 'Substack', 'fdbc67ccf811ef219b093a6cfee644a1'),
(28, 'Facebook', '9acb047fa3221410680da42285a05d9f'),
(28, 'Instagram', '9acb047fa3221410680da42285a05d9f'),
(28, 'LinkedIn', 'aaba3a926514159efbf8c21fd2cce23c'),
(28, 'Substack', '494e0d01073614f6bae99116f3efb199'),
(29, 'Facebook', 'e3a3508d4405007cc85cb3e22832aaf8'),
(29, 'Instagram', 'e3a3508d4405007cc85cb3e22832aaf8'),
(29, 'LinkedIn', '82ca34b399d148b9837b49e60b42b548'),
(29, 'Substack', '89765162cf89b4438b1b0ebe2ab83ca5'),
(30, 'Facebook', '7f99029b94189449ec24f4c0aed7c1ec'),
(30, 'Instagram', '7f99029b94189449ec24f4c0aed7c1ec'),
(30, 'LinkedIn', '10be60571949b3e99e2b43ba609f27c4'),
(30, 'Substack', '9529de4d632e45d915cf2e72c4ef2428'),
(31, 'Facebook', '3a2ec22ed5ac770eef5268e700f1a60b'),
(31, 'Instagram', '3a2ec22ed5ac770eef5268e700f1a60b'),
(31, 'LinkedIn', '13384a4cfb42d18dc80f786c5591858e'),
(31, 'Substack', '5d7d273c9d70b7c9e4046334f27dd119'),
(32, 'Facebook', '0e9a88a59e46f46a127523fef1f28a84'),
(32, 'Instagram', '0e9a88a59e46f46a127523fef1f28a84'),
(32, 'LinkedIn', '5738fa791cdef7164c7a0e5ea0afd93c'),
(32, 'Substack', '6363b4c45d3dfb8afd4040a56c274681'),
(33, 'Facebook', 'd670c14a6f8b7bc37644bdd515d6d61d'),
(33, 'Instagram', 'd670c14a6f8b7bc37644bdd515d6d61d'),
(33, 'LinkedIn', '51036c49bc45a0d114a5fb523e152fac'),
(33, 'Substack', '8823c7c16f21d9549b77e4b57e4841fd'),
(34, 'Facebook', '64f4231941dd2f3a28ccecb7c5747f84'),
(34, 'Instagram', '64f4231941dd2f3a28ccecb7c5747f84'),
(34, 'LinkedIn', '9a4374782c23deff7506096e16129ec9'),
(34, 'Substack', '1307b974e0f357e248cb7aa02e283031'),
(35, 'Facebook', 'f4b0a952a51b73e2e8155de759995c8a'),
(35, 'Instagram', 'f4b0a952a51b73e2e8155de759995c8a'),
(35, 'LinkedIn', 'cfcf0f8f7d95e068cfab6c1809d99aa4'),
(35, 'Substack', 'ce589480f0ddb349e3a75da0657a420b'),
(36, 'Facebook', '409e11d117c6768fbbe8395577354b43'),
(36, 'Instagram', '409e11d117c6768fbbe8395577354b43'),
(36, 'LinkedIn', 'e7c9d24e57da70ee48d5827d86b6d56c'),
(36, 'Substack', '05dce0b773db90c4e68ecd042152aa63'),
(38, 'Facebook', '56ac39e40deb34fc70d1e5ffb75deea4'),
(38, 'Instagram', '56ac39e40deb34fc70d1e5ffb75deea4'),
(38, 'LinkedIn', 'd5f067cf3947dbf80d2571dab3c0f406'),
(38, 'Substack', 'b52278ddaca014cd28d572f95297017d'),
(39, 'Facebook', 'f07c402d53d63042f50d273ab5b3c8d6'),
(39, 'Instagram', 'f07c402d53d63042f50d273ab5b3c8d6'),
(39, 'LinkedIn', 'e99a0605a49133fb7d7525afd3a52b1e'),
(39, 'Substack', 'd472c09ade195aad8de3107a0b503086'),
(40, 'Facebook', '2dc96e153af7276ba33f62491d09a482'),
(40, 'Instagram', '2dc96e153af7276ba33f62491d09a482'),
(40, 'LinkedIn', '9a3344a1378bbd3c40aa6d1fa0c303a7'),
(40, 'Substack', 'd94b86797e75d04c62a9add85514a936'),
(41, 'Facebook', 'd5df21fa9366cb8658d129cb87737695'),
(41, 'Instagram', 'd5df21fa9366cb8658d129cb87737695'),
(41, 'LinkedIn', '942f64f232edab9f190632933a9d0e47'),
(41, 'Substack', 'fc1fa4cbe2a9f929d464641c378949be'),
(42, 'Facebook', '8fcb257f3cf45bd5afd05d22061212c5'),
(42, 'Instagram', '8fcb257f3cf45bd5afd05d22061212c5'),
(42, 'LinkedIn', '6507d893062ab608e18ee4bd64025104'),
(42, 'Substack', 'f3b9638779603d44672e4e2c86bd1484'),
(43, 'Facebook', 'dce637ec3baccc3e657a0e89ae1844d2'),
(43, 'Instagram', 'dce637ec3baccc3e657a0e89ae1844d2'),
(43, 'LinkedIn', 'c4e6e963f656413bd7918c01a1f94689'),
(43, 'Substack', '72f6b478cb0dd240a153a913284fa4fd'),
(44, 'Facebook', '89b1218d85b4d1f54804f1eaeebd09b5'),
(44, 'Instagram', '89b1218d85b4d1f54804f1eaeebd09b5'),
(44, 'LinkedIn', 'c06e596c891dd73409a1b3a7f4a3a0e9'),
(44, 'Substack', '92cda95f3c0c985a13fe029d39954778'),
(45, 'Facebook', '2c7d51e57d34d5e19a3ef11cb3b00e01'),
(45, 'Instagram', '2c7d51e57d34d5e19a3ef11cb3b00e01'),
(45, 'LinkedIn', 'f929daa7c40688e96d99efe20aeca3c8'),
(45, 'Substack', '4bb34bb245fa008fc0cc4218ae79ab4a'),
(46, 'Facebook', 'bd124c5004e7975a02269648f42fd837'),
(46, 'Instagram', 'bd124c5004e7975a02269648f42fd837'),
(46, 'LinkedIn', 'b9d7ff853af85c43ef5d62085dfa377b'),
(46, 'Substack', 'a341056407681345518f731db030933a'),
(47, 'Facebook', 'dedb69b4913edc677a2c04986f9d6618'),
(47, 'Instagram', 'dedb69b4913edc677a2c04986f9d6618'),
(47, 'LinkedIn', 'ad3391843bc85809c7ef2c8374facd49'),
(47, 'Substack', '66b5e9cf9a0b208b46a0abbb905d307b'),
(48, 'Facebook', '2c770a56962dfe9be3ed4e9a24746da8'),
(48, 'Instagram', '2c770a56962dfe9be3ed4e9a24746da8'),
(48, 'LinkedIn', '68434b7a6bd64c9957238e23ff48916c'),
(48, 'Substack', 'e0f2451c7198b7b4b51df7f86fe742f3'),
(49, 'Facebook', 'df6c3440586dd793bd892db36031296c'),
(49, 'Instagram', 'df6c3440586dd793bd892db36031296c'),
(49, 'LinkedIn', 'eba3059c34629ff140c839b1593b2347'),
(49, 'Substack', '10c4bd5c0fe0b100cadda91a44c7b155'),
(50, 'Facebook', '799dcde486ef45f80c130f5207444514'),
(50, 'Instagram', '799dcde486ef45f80c130f5207444514'),
(50, 'LinkedIn', 'e082d76619c0253750ac632692e3706e'),
(50, 'Substack', 'fd9806916cc226c9dca610ebd8da097f'),
(51, 'Facebook', 'd7debffdd43553183a1870794c16aef7'),
(51, 'Instagram', 'd7debffdd43553183a1870794c16aef7'),
(51, 'LinkedIn', 'c0cf220313c94862f906a54d7a8f386c'),
(51, 'Substack', 'e811316b57ebfd574397fb2ad9e10b44')
) as s(n, platform, h) on s.n = p.post_number and s.platform = c.platform
where md5(c.body) <> s.h order by 1, 2;
