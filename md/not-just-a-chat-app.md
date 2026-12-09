ownl# Not just a chat app

I hope everyone reading this book has previously chatted with ChatGPT, Claude or Gemini. The great thing about these products is how simple they are: go to a website, type a question and you're ready to go.

::: {.callout-note title="Sam's practice: a question or a piece of work"}
Sam is checking a client's invoices with ChatGPT. The client's bookkeeping firm bills monthly, and three invoices sit in a folder next to the fee schedule both sides agreed. Asking ChatGPT what a "pay run" is takes one exchange; that's a question. Checking every invoice against the fee schedule and listing each charge that doesn't match is a piece of work. It spans four files, and in a chat window Sam carries each of them in and each answer back out.
:::

Work like Sam's invoice check is what this book is about, and you can start on it today. It takes some setup first. Claude and ChatGPT both have desktop apps that open a folder, work through a task for minutes at a time and save finished files where you can check them. In Chapter 2, we saw why software engineering got there first. This chapter covers those tools and the one-time setup that connects them to your own work. It's harder than opening a website, but you mostly do it once, and it pays you back every time after.

But first, I want to show you what working only in a chat app costs, even when it goes well. Then we'll set up in five steps, and once you've run your first real task, we'll look at what you've unlocked.

## What working in a chat app costs

When somebody says "AI did it," most people picture a reply in a chat box, copied into a document or an email. For one question, that works fine. The trouble starts when the work outgrows a single reply: a chat can produce good text and still leave you moving it between files by hand.

That's also where a lot of AI slop comes from. Some of it is laziness or greed, or people unwilling to stand behind their own work. But it's just as much a review and workflow problem. If you can't meaningfully edit what comes back, and you can't shape it beyond typing another prompt by hand, you won't do the work of making it good. There has to be a better way, and thankfully there is. My own story shows the problem first.

::: {.callout-note title="Case study: what working in a chat app cost me"}
In the Introduction, I described drafting a design document of more than a hundred pages in about three days. Here's what the process was like.[^knowledge-stack]

The document had to live in Google Docs in a preset format, alongside a slide deck for the review meeting and a spreadsheet tracking the implementation plan, which was the original source of truth for what we would build. At the time, ChatGPT could write none of those files directly, and my company didn't give it access to our Drive. So every section went through the same loop: draft it in ChatGPT, copy it into Google Docs, repair the formatting, then find the matching slide and row and make sure they still agreed. I called it the copy-paste tax. By the end, I reckoned I'd spent more time on formatting than on anything else.

Getting the work back *into* the conversation was just as hard. As a chat grows, earlier material fades, so I pasted large sections of the document back in, losing their formatting each time and wrapping them in tags like `<section>` to help the model keep them apart. Some chats grew so large they stopped responding, and a fresh chat started from scratch. The chat didn't have *state*, a record that stays put between sessions, the way a file on your computer does.
:::

There was one ironic upside. Because I had to touch every section to get it into its final form, I kept reading, and I caught errors I would otherwise have missed. But that's a silver lining on a poor workflow. Modern desktop apps put the parts worth checking within easy reach: you can watch each step as the agent takes it, preview the files it creates and open the files themselves.[^review-tools] You don't need a chore to make you pay attention; you need the habit of looking, and we'll start building it in the next chapter.

As for the copy-paste tax, the fix isn't a better prompt. It's giving the agent the files themselves, and that takes some setup.

## What you'll set up

Here are the five setup steps you'll need to complete, each followed by why it matters.

1. **Get a paid subscription.** Agent work uses far more of your plan's allowance than chat, and free plans run out fast.
2. **Install a desktop app.** The desktop app is what can open a folder and return files.
3. **Make a work folder, back it up and give it a project.** The folder is a sandbox for the agent, the backup is your undo and the project keeps the folder attached.
4. **Connect one service.** That's how the agent reaches your email, calendar, documents or chat.
5. **Run one real task and check it.** Prove the setup works before you rely on it.

I'll show examples in the Claude desktop app on Windows, working through a sample version of the invoice review. It's all basically the same in ChatGPT, and I'll note the differences where they matter.

## Step 1: Get a subscription

::: {.callout-note title="The lesson: a subscription is part of the setup"}
Agentic work is far more intense than regular chat, so a paid plan is essential for real agent work, not an upgrade for later.
:::

A question about one charge takes a single exchange with the model. Checking three invoices against a fee schedule takes dozens. The agent lists the folder, opens each file, compares each line, runs a little code to do the arithmetic, writes the table and reads it back.[^runs-code] Each step sends text to the model and gets text back, measured in tokens, the units we met in Chapter 1, and you pay for both directions. Anthropic put a number on the difference: "agents typically use about 4× more tokens than chat interactions, and multi-agent systems use about 15× more tokens than chats."[^token-use]

So what should you do? Pick a provider, and if your employer has approved one, use that. For client work, check two terms with whoever approves your tools: whether your conversations can be used to train future models, and how long the provider keeps a copy, which can be longer than you keep yours. Business plans generally have stricter terms than individual ones, which is often why an employer pays for them.[^data-use] Choose the lowest paid tier that includes the desktop agent features. For Claude, that's Pro at $20 a month; Max at $100 and Ultra at $200 raise the limits. ChatGPT Plus is also $20 a month, with Pro tiers at $100, $200 and $500, and its free plan includes a limited taste of Work, the app's agent mode.[^claude-pricing][^openai-pricing] Both companies cap your use over a window of hours and over a week, and the amounts change regularly. Both apps show where you stand under **Settings > Usage**, so you can watch the meter and budget as you go. When you keep hitting the limit, move up a tier, or buy extra usage and set a spending cap.[^allowances]

Paying per use is the alternative: the same models are also sold by the token, which is how developers pay for them. A flat monthly fee can buy far more agent work than the same money spent at those prices, and it's safer than an open-ended bill: when you hit the limit, the work stops and you decide what happens next.

Expect your agent work to grow more intense over time. As you trust the setup, you hand it bigger jobs, and Chapter 9 runs several agents at once. The extremes show where that road leads. Suppose an agent takes one step a minute, and each step sends 100,000 tokens of input and gets back 1,500 tokens of output. At Claude Opus 5.5's published prices, one step comes to about 8.8 cents.[^usage-prices] At 60 steps an hour, that's $5.28 an hour. One agent working a normal month of eight-hour days costs about $929. Ten agents running around the clock for a month cost about $38,000. Subscriptions hide usage like this: Anthropic once said a single user had consumed tens of thousands of dollars' worth of model usage on a $200 plan.[^heavy-use]

Many people and firms already use more than one vendor. The venture capital firm Menlo Ventures found the average American AI user now uses three general AI assistants, up from 2.2 a year earlier. Among businesses on Ramp's spending platform in October 2026, 44.8% paid Anthropic and 40.6% paid OpenAI, while only 56.8% paid for any AI at all, so a large share must be paying both.[^multi-vendor] None of this means you should start big. It means you should budget for AI the way you would for a professional tool or outside help, and compare the cost with the value of your time and the work you can now take on, not with zero.

## Step 2: Install a desktop app

::: {.callout-note title="The lesson: the desktop app is where the work happens"}
The website is a conversation. The desktop app can open your folder, run a task for minutes at a time and save files you can inspect.
:::

Download the Claude, ChatGPT or Gemini desktop app, sign in with your paid account and look for where a task starts. In Claude, on a paid plan, it's a single input box (Figure 3.1). In ChatGPT, switch the app to its Work mode.[^claude-desktop][^work-desktop]

![The Claude desktop app. It looks like a chat, but the sidebar lists projects, scheduled tasks, design tools and connected services, which you'll meet later in this chapter.](images/ch03-app-overview.png)

It looks like the chat you already know, which is why it's easy to miss what has changed: this box starts work that reads and writes your files and keeps going until the job is done. For that, the agent needs a place to work.

## Step 3: Make a work folder and a project

::: {.callout-note title="The lesson: limit side effects, not exploration"}
Give the agent one backed-up work folder and let it read freely inside it. The folder limits what the agent can change; the backup lets you undo it.
:::

Create one top-level folder for all your agent work. I call mine **AI Work**, and it lives in OneDrive, which keeps a version history of every file. Inside it, make a subfolder for each piece of work, what a lawyer would call a matter and a consultant an engagement, plus a **Shared** folder for templates and reference material. Inside each matter, keep three folders apart: **Sources** for the originals, **Drafts** for anything the agent writes and **Decisions** for what's been approved. My sample invoice review has the fee schedule and the three invoices in **Sources**, and nothing else yet.

There's no standard layout for knowledge work, and you don't need one. The best-known system is Tiago Forte's PARA, from *Building a Second Brain*, which sorts material by what you'll do with it: projects have a goal and an end, areas need ongoing attention, resources are useful references and archives hold what's inactive.[^forte] My layout is a small version of it, with matters as projects and **Shared** as resources. A popular template on GitHub, a site where people share and track files, mostly code, pairs Claude with a notes folder. It offers PARA as one of four ways to file notes, and whichever you choose, it keeps an untouched copy of every source apart from what's written about it.[^layouts] That's the rule worth keeping, whatever names you choose.

Now give the folder to the agent through a project, a home for long-running work. A project keeps its folders attached, so every new conversation in it starts with them, along with its own instructions and its own memory of what Claude learned in earlier sessions.[^projects] ChatGPT's projects work the same way in its desktop app.[^chatgpt-work]

Choose **Projects** in the sidebar, then **New project**. Name it after the folder, and describe what it's for (Figure 3.2).

![Creating the project. The name matches the folder, and the description says what the folder holds. Leave **Context** for the next step.](images/ch03-project-create.png)

The new project opens on its own page (Figure 3.3). Every conversation you start from its box belongs to the project. On the right are three things the project can keep: **Instructions**, **Context** and **Scheduled**. All three are empty for now. We'll come back to this page as the book goes on and fill each one.

![A new, empty project. Conversations start from the box on the left; the project's standing **Instructions**, its **Context** and its **Scheduled** tasks live on the right.](images/ch03-project-page.png)

To link the folder, choose **Add** next to **Context**, then **Link local folder**. The other options upload copies of files, which is the chat habit we're leaving behind. Pick the top-level **AI Work** folder, not one matter inside it, so the agent can see all your work. When Claude asks whether it may change files there, read the warning: Claude "can edit, delete, and share these files with connected tools." That's why the folder you choose matters so much.

Choose **Always allow**. Back on the project page, **Context** now reads "1 linked folder," and the box for a new session already shows **AI Work** without your adding it (Figure 3.4). Open the project, start a conversation, and the agent has your folder.

![The project with its folder linked. Every new session starts with **AI Work** attached.](images/ch03-project-linked.png)

Last, check the permission mode, to the right of the model name (Figure 3.5). I leave it on **Auto**.

![The permission mode. **Manual** asks before the agent uses a new tool or opens a new website; **Auto** keeps working and stops to ask only if something looks unsafe.](images/ch03-permission-mode.png)

### Why it's set up this way

A project gives the work a home with state, which is exactly what my design document lacked. The rest of the setup decides what the agent can reach from that home.

#### The folder is a sandbox

A sandbox is a closed-off space where a program can work without touching anything outside it. It limits side effects: what the agent can change, delete or send. Remember the year of lecture notes from Chapter 1 that Claude deleted while their owner was at lunch. If an agent mistakes a signed copy for an old draft, you want the damage to stop at the work folder, so never give it your home folder or a whole drive. Claude reads and writes only in folders you've added and asks before deleting anything permanently. One feature, computer use, lets Claude operate your other applications and goes around that boundary; Anthropic warns it "has no sandbox between Claude and your applications," so leave it off for now.[^claude-sandbox]

#### One folder, open for reading

The boundary limits what the agent can change, not what it can read. Freedom to explore is what lets it find last month's decision, the right template or the earlier memo on the same supplier. That's why everything goes in one folder and one project. Engineers call the idea a *monorepo*: Google keeps the vast majority of its source code in a single repository shared by tens of thousands of engineers.[^google-monorepo] The scale isn't the point. One folder gives you one copy of each template, one thing to back up and one history to search. The alternative is a project per matter, with shared material added to each by hand. That works; it's just more fiddly. It's the right choice only when confidentiality or a conflict of interest means a matter must stay walled off, and Chapter 6 shows how to design those boundaries. Whatever the matter, keep passwords out of the folder, and put client material there only if your firm's policies and your plan's terms allow it. If you're not sure where client files may live, ask before you copy them.

#### Your files still leave your computer

On individual plans, the agent runs in a temporary environment on Anthropic's servers and fetches a copy of each file it needs through the desktop app.[^claude-sandbox] In ChatGPT, you choose whether each task runs on your computer or in OpenAI's cloud, but even a local task sends prompts and file excerpts to OpenAI.[^chatgpt-work] Either way, the plan terms from Step 1 matter. The internet is limited too: in my settings, the agent can download only from what the app calls "standard download sites" (Figure 3.6).[^other-sandboxes]

![Network settings under **Settings > Capabilities**. Mine keeps downloads to standard download sites; the app itself warns that going online "has security risks."](images/ch03-settings-internet.png)

#### Auto mode is the right default

In **Manual** mode, the agent stops and asks you to allow or deny each new kind of action. In **Auto** mode, it "runs without asking you, unless an automated check flags the action as risky." That check is built into the app and reviews each action before it runs; when it blocks something, Claude looks for a safer way or asks you.[^auto-mode] Manual mode now mostly costs you time, and a stream of approval prompts teaches people to click yes without reading. The check "can miss risky actions," so the boundary and the backup still matter, and connecting services gets a condition of its own in Step 4. Avoid the third mode, **Skip all approvals**, which turns the check off. ChatGPT's equivalents are **Ask for approval**, **Approve for me** and **Full access**.[^chatgpt-work]

#### The backup is your undo

No agent app can undo everything it does, and stopping a task doesn't reverse what it already did. Sync alone won't help either, because it faithfully copies a bad edit to every device you own. Version history lets you bring back yesterday's file. OneDrive comes with Windows and runs on a Mac, and Google Drive is a good place to start if your work already lives there.[^file-history] A Git history on GitHub, which Chapters 1 and 2 described, is the stronger version of the same idea.

## Step 4: Connect one service

::: {.callout-note title="The lesson: connect what the task needs"}
A connected service lets the agent reach the applications where your work already lives. Start with one, and start with reading.
:::

Chapter 1 introduced connectors: the links that let an agent reach your email, calendar, documents and workplace chat. In Claude, they're under **Plugins** in the sidebar, alongside skills, which Chapter 4 covers (Figure 3.7). In ChatGPT, look under **Customize > Plugins**.[^connectors]

![The **Plugins** page. Each connector names who built it: check that before you give it access to your mail.](images/ch03-plugins.png)

Choose one service, sign in and look closely at the actions you're granting; reading messages and sending them are different permissions. Then test it with one lookup tied to your work, such as finding the email where the bookkeeping firm confirmed its rates.

Here's the condition from Step 3. With the permission mode on Auto, start with a service the agent can read but can't send from, until you've watched it work through a few tasks. A wrong edit to a file can be restored from your backup. A sent email can't be recalled. For the same reason, don't set a connector's sending tools to **Always allow**: in Auto mode, those tools skip the automated check unless the connector marks them as destructive. And since the folder grant lets Claude share your files with connected tools, every service you add is another place they can go. Connect what the task needs and nothing more.

## Step 5: Run one real task and check it

::: {.callout-note title="The lesson: test the setup before you rely on it"}
Run one task whose answer you can check, then check it. That's how you know the setup works.
:::

Chapter 2 borrowed an engineering rule: if you liked it, you should have put a test on it. Your setup deserves one too, and so does every task you hand to an agent, because handing over the task doesn't hand over responsibility for the result. If the agent gets a figure wrong, it's still your figure. Andy Grove made the same point to managers: "delegation without follow-through is abdication."[^abdication] The first follow-through is on the setup itself. Before you trust it with real work, try it on a task whose answer you can check for yourself. Use a small piece of your own work, or download my sample invoice review from the book's [GitHub repository](https://github.com/michaelquinn32/ai-for-knowledge-work) and put it in your work folder.

Open your **AI Work** project, start a new session and describe the task. Name the files to compare, where the result should go and what the agent must leave alone (Figure 3.8). I asked for a Markdown file, the plain-text format from Chapter 1, which ends in `.md`. Claude previews it, and any text editor opens it.

![A task, typed in a new session in the **AI Work** project. The folder is already attached. Naming `Drafts/discrepancies.md` puts the result in your backed-up folder where you can find it, and "Don't change anything in Sources" protects the originals.](images/ch03-task-prompt.png)

Then watch it work. Each step appears as it runs (Figure 3.9).

![The agent at work. "Running a command on your computer" is the agent reaching into your folder through the desktop app.](images/ch03-task-running.png)

When my run of the sample finished, the agent reported three discrepancies (Figure 3.10). Invoice 1002 bills the quarterly tax filing at $950, against $900 in the fee schedule. Invoice 1003 bills a year-end planning session, a service the fee schedule doesn't list. And invoice 1003's total says $2,250, while its lines add up to $2,350. It also flagged something worth asking about: invoice 1003 bills three pay runs, where the other two bill two.

![The finished task. The summary in the conversation is a claim; the table it saved in **Drafts** and the invoices in **Sources** are the evidence to check it against.](images/ch03-task-done.png)

Now do the checking. Open the fee schedule and confirm the $900 rate. Add up invoice 1003's lines yourself. Make sure nothing in **Sources** changed. Each check takes a minute, and the point isn't distrust: the agent's summary is a claim, and the files are the evidence. Chapters 7 and 8 build checks like these into the work.

::: {.callout-note title="Sam's practice: the same check, set up"}
Set up, Sam's invoice check is the run above: one request, nothing to paste and a table waiting in **Drafts**. The checking is still Sam's.
:::

## What you just unlocked

::: {.callout-note title="The lesson: the same box does much more than chat"}
Once the agent can work in your folder, it can produce finished deliverables and run on a schedule. Reviewing the result is still your job.
:::

The invoice table was small, but the same arrangement scales: the agent can work through a long task and return a document, a spreadsheet or a deck instead of a reply you have to paste. When I wrote that design document, carrying text out of a chat and reformatting it was simply how the work got done. Here the agent writes the file itself.

Decks are the next thing worth trying. Claude can build one from your material and export it to PowerPoint or PDF.[^design] They're also good practice for reviewing, because a polished layout makes weak content easy to miss. Chapter 4 uses a deck as its example of a piece of work, start to finish.

Claude and ChatGPT can also run tasks on a schedule; in Claude, that's the **Scheduled** row on your project page. A scheduled task that uses your folder runs only while your computer is awake and the app is open.[^scheduled] Run a task by hand and review the result before you put it on a schedule. Chapter 9 covers work that starts without you.

## Build your context over time

::: {.callout-note title="The lesson: leave the next task a usable record"}
Save the notes, sources and decisions you'll want again as files in your work folder. Keep them current.
:::

Your work folder is also where the agent learns what you already know. Say Sam's client disputes the planning session on invoice 1003, and the bookkeeping firm agrees to drop it. The firm's confirmation belongs in **Sources**. A short, dated note in **Decisions** can say what was agreed, who confirmed it and where the confirmation lives. When next quarter's invoices arrive, the agent has an answer to start from and a way to check whether it still holds. A bare note saying "drop the planning fee" has the confidence of a rule without saying when it applies.

The same layout works for the rest of your notes. A decision about one supplier belongs with that matter; guidance that applies across clients belongs in **Shared**. Don't start by sorting everything you've ever saved. Start with the notes you wish you'd had the last time you opened a piece of work.

Keep those notes as files, not inside an app. Steph Ango puts the case in "File over app": "Apps are ephemeral, but your files have a chance to last."[^ango] Plenty of notes apps work this way. Right now I'd suggest Obsidian, because it "stores your notes locally as plain text Markdown files" in a folder you choose.[^obsidian] Put that folder inside **AI Work**, and the agent can read your notes like any other file.

AI researcher Andrej Karpathy's "LLM Wiki" shows where this can go: the agent keeps its own Markdown pages summarizing your sources, while the sources stay untouched.[^karpathy-wiki] The idea worth borrowing now is that a record and the agent's account of it are different things. When a decision changes, mark the old note superseded and point to the new one; a stale note misleads an agent as easily as a colleague. Chapter 6 takes up what the agent needs to know and what should stay out.

## Where this goes next

::: {.callout-note title="The lesson: start with one real task"}
A paid plan, a backed-up work folder, one connection and a place for notes are enough to start. Improve the setup in response to work you actually do.
:::

You now have what most people who say "AI did it" don't. Start using it on one piece of work where you can tell whether the result is any good.

As your skill grows, you may want more: several agents at once, tools for reviewing their changes, agents from different vendors working side by side. We'll get to all of that later on.

Chapter 4 starts with the loop you just ran: gather context, plan the work, have the agent do it and use feedback to revise. It also shows how to carry what you learn into the next round, with standing instructions, commands and skills, kept together in your project.

[^knowledge-stack]: Michael Quinn, ["The Knowledge Stack: Claude Cowork and the Future of AI Work"](https://msquinn.com/blog/2026/01/17/knowledge-stack/), 17 January 2026, especially "The Bad: The Copy-Paste Tax" and "The Ugly: Context Decay." The difficulties and time spent are my account of one project.

[^review-tools]: Anthropic, ["Get started with Claude Cowork"](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork) ("Progress indicators" show each step; outputs can be previewed and downloaded) and ["Use Claude Cowork on web, desktop, and mobile"](https://support.claude.com/en/articles/15520349) ("Preview files Claude creates"), Claude Help Center, accessed 29 November 2026. Anthropic documents no file-by-file comparison of changes in Cowork; its coding app, Claude Code, has one.

[^token-use]: Anthropic, ["How we built our multi-agent research system"](https://www.anthropic.com/engineering/multi-agent-research-system), 13 June 2025. A vendor figure for one kind of work, not a way to predict a bill.

[^runs-code]: Anthropic, ["Get started with Claude Cowork"](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork), Claude Help Center, accessed 29 November 2026: Cowork "runs code and shell commands in an isolated environment on Anthropic's servers," and lists statistical analysis and data transformation among its uses.

[^claude-pricing]: Anthropic, ["Claude pricing"](https://claude.com/pricing), accessed 27 November 2026. Monthly US prices before tax.

[^openai-pricing]: OpenAI, ["ChatGPT pricing"](https://chatgpt.com/pricing) and ["About ChatGPT Pro tiers"](https://help.openai.com/en/articles/9793128-about-chatgpt-pro-tiers), OpenAI Help Center, accessed 27 November 2026. Monthly US prices before tax.

[^allowances]: Anthropic, ["Understanding usage and length limits"](https://support.claude.com/en/articles/11647753-usage-and-length-limits) (a five-hour session limit and weekly limits; "Verified Ultra accounts don't have a five-hour limit"; usage under **Settings > Usage**), ["Usage limit best practices"](https://support.claude.com/en/articles/9797557-usage-limit-best-practices) and ["Usage credits for paid Claude plans"](https://support.claude.com/en/articles/12429409), Claude Help Center; OpenAI, ["Pricing"](https://learn.chatgpt.com/docs/pricing.md) (local messages per five-hour period on Plus; "Weekly limits may also apply"), ["About ChatGPT Pro tiers"](https://help.openai.com/en/articles/9793128-about-chatgpt-pro-tiers) (usage under **Settings → Usage**) and ["Using credits for flexible usage in ChatGPT"](https://help.openai.com/en/articles/12642688); accessed 27 to 29 November 2026. ChatGPT Work and Codex "share usage limits" ([Use ChatGPT](https://learn.chatgpt.com/docs/use-chatgpt.md)).

[^usage-prices]: Anthropic, ["Pricing"](https://platform.claude.com/docs/en/about-claude/pricing), Claude Platform documentation, accessed 27 November 2026. An illustration, not a bill: it assumes 90% of each step's input is reused and billed as a cache hit ($0.20 per million tokens), with new input at $4 and output at $20 per million tokens, and it excludes cache creation charges. Per step: 4 cents for new input, 1.8 cents for reused input and 3 cents for output. A normal month is eight hours a day for 22 days; around the clock is 24 hours a day for 30 days.

[^heavy-use]: Anthropic, [post on X](https://x.com/anthropicai/status/1949898511287226425), 28 July 2025. A first-party statement, not an audited cost figure. OpenAI's Sam Altman made a similar point about ChatGPT Pro in a [post on X](https://x.com/sama/status/1876104315296968813) on 6 January 2025.

[^multi-vendor]: Menlo Ventures, ["2026: The State of Consumer AI"](https://menlovc.com/perspective/2026-the-state-of-consumer-ai/), 16 September 2026, which measures use, not payment; Ramp, ["AI Index"](https://ramp.com/data/ai-index), data through October 2026, which measures paid transactions by businesses on Ramp. The overlap between Anthropic and OpenAI is my arithmetic from Ramp's figures (44.8 + 40.6 - 56.8 = 28.6 percentage points at least), not Ramp's statement; Ramp's June 2026 report put it as "AI-pilled firms use multiple AI vendors."

[^data-use]: Anthropic, ["How long do you store my data?"](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data) and [commercial training policy](https://privacy.claude.com/en/articles/7996868), Anthropic Privacy Center; OpenAI, ["Data Controls FAQ"](https://help.openai.com/en/articles/7730893-data-controls-faq) and ["Enterprise privacy"](https://openai.com/enterprise-privacy); accessed 27 November 2026.

[^claude-desktop]: Anthropic, ["Claude Cowork and chat are now one Claude"](https://claude.com/blog/cowork-is-now-claude), 16 September 2026; ["Get started with Claude Cowork"](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork), Claude Help Center, accessed 27 November 2026. Screens observed in the Windows desktop app on a paid plan, 29 November 2026; the free plan's input box differs.

[^work-desktop]: OpenAI, ["ChatGPT for your most ambitious work"](https://openai.com/index/chatgpt-for-your-most-ambitious-work/), 9 July 2026; ["ChatGPT Work and Codex"](https://help.openai.com/en/articles/20001275-chatgpt-work-and-codex), OpenAI Help Center, accessed 27 November 2026.

[^file-history]: Microsoft, ["Restore a previous version of a file stored in OneDrive"](https://support.microsoft.com/en-us/office/restore-a-previous-version-of-a-file-stored-in-onedrive-159cad6d-d76e-4981-88ef-de6e96c93893); Google, ["Check activity and file versions"](https://support.google.com/drive/answer/2409045); Dropbox, ["Version history overview"](https://help.dropbox.com/delete-restore/version-history-overview); accessed 27 November 2026. How long each keeps old versions depends on the plan.

[^layouts]: AgriciDaniel, ["claude-obsidian"](https://github.com/AgriciDaniel/claude-obsidian), GitHub repository, MIT license, about 16,800 stars, accessed 29 November 2026. Its filing modes are Generic ("Sources, concepts, entities and sessions"), LYT, PARA ("Projects, Areas, Resources and Archives") and Zettelkasten.

[^projects]: Anthropic, ["Projects"](https://claude.com/docs/cowork/guide/projects), Cowork documentation, accessed 29 November 2026: a project starts each session "with that project's folders mounted and instructions applied," and "Files Claude creates land in the project's folders." The same page says projects "live on your computer."

[^chatgpt-work]: OpenAI, ["Projects"](https://learn.chatgpt.com/docs/projects.md) ("A local project gives chats access to one or more folders on your computer"), ["Permission modes"](https://learn.chatgpt.com/docs/permission-modes.md), ["Auto-review"](https://learn.chatgpt.com/docs/sandboxing/auto-review.md) ("Auto-review sends eligible approval requests to a separate reviewer agent"), ["Get started with Work mode"](https://learn.chatgpt.com/docs/get-started-with-work.md) and ["ChatGPT Work local security"](https://learn.chatgpt.com/docs/enterprise/chatgpt-work-local-security.md) ("Local files can remain on the device, but relevant file excerpts, prompts, screenshots, browser content" are sent to OpenAI), ChatGPT documentation, accessed 29 November 2026.

[^claude-sandbox]: Anthropic, ["Use Claude Cowork safely"](https://support.claude.com/en/articles/13364135), ["Use Claude Cowork on web, desktop, and mobile"](https://support.claude.com/en/articles/15520349), ["Use Claude Cowork on Team and Enterprise plans"](https://support.claude.com/en/articles/13455879) and ["Let Claude use your computer in Cowork"](https://support.claude.com/en/articles/14128542), Claude Help Center, accessed 27 November 2026. Team and Enterprise plans can run tasks on your own computer instead.

[^auto-mode]: Anthropic, ["Get started with Claude Cowork"](https://support.claude.com/en/articles/13345190-get-started-with-claude-cowork) (Auto "runs without asking you, unless an automated check flags the action as risky"; "It can miss risky actions") and ["Use Claude Cowork safely"](https://support.claude.com/en/articles/13364135), Claude Help Center; ["Cowork changelog"](https://claude.com/docs/cowork/changelog.md), entries of 12 and 19 November 2026, which describe "Auto mode's built-in safety check" and say "A model applies these rules"; accessed 29 November 2026. Connector tools set to "Always allow" aren't screened unless the connector marks them destructive.

[^other-sandboxes]: Anthropic, ["Network access for shell commands"](https://claude.com/docs/cowork/guide/network-access.md), Cowork documentation, accessed 29 November 2026; OpenAI, ["ChatGPT Work local security"](https://learn.chatgpt.com/docs/enterprise/chatgpt-work-local-security.md) and ["Sandboxing"](https://learn.chatgpt.com/docs/sandboxing.md), ChatGPT documentation, accessed 27 November 2026. ChatGPT Work applies its own sandbox and approval settings to local files.


[^google-monorepo]: Rachel Potvin and Josh Levenberg, ["Why Google Stores Billions of Lines of Code in a Single Repository"](https://doi.org/10.1145/2854146), *Communications of the ACM*, July 2016; Titus Winters, ["Version Control and Branch Management"](https://abseil.io/resources/swe-book/html/ch16.html), in *Software Engineering at Google*, O'Reilly, 2020, which describes "a single repository (monorepo) shared among roughly 50,000 engineers."

[^connectors]: Anthropic, ["Use connectors to extend Claude's capabilities"](https://support.claude.com/en/articles/11176164), Claude Help Center; OpenAI, ["Get started with Work mode"](https://learn.chatgpt.com/docs/get-started-with-work.md), ChatGPT documentation; accessed 27 November 2026. The app labels connectors **Plugins**; Anthropic's help pages still say "connectors."

[^design]: Anthropic, ["Claude Design"](https://claude.com/product/claude-design), product page, accessed 27 November 2026.

[^scheduled]: Anthropic, ["Schedule recurring tasks in Cowork"](https://support.claude.com/en/articles/13854387-schedule-recurring-tasks-in-cowork), Claude Help Center; OpenAI, ["Automations"](https://learn.chatgpt.com/docs/automations.md) ("Keep the computer on and the app running when a scheduled task needs local files"); accessed 29 November 2026. Tasks that don't touch your folder can run in the cloud.


[^forte]: Tiago Forte, [*Building a Second Brain*](https://www.netgalley.com/catalog/book/248906), Atria Books, 2022; ["The PARA Method"](https://fortelabs.com/blog/para/), Forte Labs, 24 February 2023, updated 15 April 2026.

[^ango]: Steph Ango, ["File over app"](https://stephango.com/file-over-app), 1 July 2023.

[^obsidian]: Obsidian, ["Obsidian"](https://obsidian.md/), product page, accessed 27 November 2026, which also says it "uses open file formats, so you're never locked in."

[^karpathy-wiki]: Andrej Karpathy, ["LLM Wiki: A pattern for building personal knowledge bases using LLMs"](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f), GitHub Gist, 4 April 2026. A practitioner pattern, not an evaluation.

[^abdication]: Andrew S. Grove, *High Output Management* (Random House, 1983), 60.
