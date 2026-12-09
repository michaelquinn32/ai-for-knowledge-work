# The core loop

The task in Chapter 3 was small: three invoices, one fee schedule and a table you could check in a few minutes. Most work isn't that small. As it starts to involve clients, the standard rises with it, because a mistake that's harmless in your own notes is expensive in front of a client. Meeting that standard takes a workflow you run the same way every time: getting the context right, agreeing what will be built and reviewing what comes back. Like scales on the piano, a routine you repeat becomes automatic. It frees your attention for whatever is new in the work, and when a result goes wrong, it shows you which step let it through.

::: {.callout-note title="Sam's practice: a new client"}
Harbor Street Dental Group runs six clinics, and its operations director, Dana Okafor, has written to ask Sam for a proposal. New patients fill out the same forms twice, once online and once on a clipboard, and the front-desk staff retype most of it. "Two of our six clinics have had receptionists quit this year," the email says, "and both exit interviews mentioned paperwork." The partners meet on the 14th and want fifteen minutes, at most. They'll want to know what Sam would do and in what order, how long it takes and what it costs, what changes for their staff and why they should hire Sam rather than their practice-management vendor.
:::

An agent can turn that email and the files about Sam's practice into a polished deck in a few minutes, but making sure the deck is right takes a kind of judgment the invoices never needed. In Chapter 3 you checked the agent with arithmetic. Sam's deck has to answer the partners' questions, promise nothing Sam can't deliver and say no more than its sources do. A slide can look finished and still claim more than the evidence behind it, and four partners with fifteen minutes won't stop to check. Whether a proposal will persuade them, and whether its tone suits the room, doesn't reduce to a number. It calls for qualitative judgment, which is one of the things people do best.

That judgment has a place in the loop you ran on the invoices, and you'll run the same loop on almost everything in this book: gather the context, plan the work, do it, then use feedback to improve it. Professionals have always worked this way; what's new is who does the middle. With an agent, the doing gets cheap and the two ends stay with you. You decide what the task is and what it needs, and you decide whether the result is good enough. Around that loop runs a second, slower one, in which each finished task improves how you set up the next.

## The loop

Each stage of the loop has a job, and a different share of each job falls to you.

1. **Context.** Everything the work depends on: your sources, what the person asking actually wants and what you know that they don't. The agent reads; you fill the gaps.
2. **Plan.** What will be made, how you'll know it's done and what it must not do. You review the plan and agree it before the agent builds.
3. **Execute.** The agent produces the memo, the table or the deck. This used to take most of the time, and it's now the cheapest part of the loop.
4. **Feedback.** You review what came back, as its audience would, and send it round again.

![The core loop. The agent handles the middle; you own the ends. The plan has a small loop of its own: you review it, it's revised, and the check on **Plan** is your sign-off. The dashed arc is the rounds of edits between review and the next build.](figures/ch04-loop.svg)

Figure 4.1 is the loop for a single task. Feedback rarely sends you all the way back to the beginning; usually it sends the work back for edits, and a good piece of work goes round that small loop several times before it's done.

::: {.callout-note title="Note: the loop grows from here"}
This is the loop at its simplest, on purpose. Later chapters add to every stage, from connecting the agent to your context (Chapter 6) to second agents that check the first (Chapters 7 and 8), but the four stages stay the same.
:::

Since coding agents took off in early 2025, the people who build and use them have published many workflows for working with them. A few of the best known:

- **Anthropic's** early advice for Claude Code was "Explore, plan, code, commit."[^epcc]
- **GitHub's Spec Kit** moves from a specification to a plan to a list of tasks, "reviewing each result before continuing."[^speckit]
- **Harper Reed**, a developer, works "Brainstorm spec, then plan a plan, then execute," which he calls "Discrete loops."[^reed]
- **Superpowers**, a popular set of skills for coding agents, brainstorms, writes a plan and then executes it, stopping for your approval along the way.[^superpowers-flow]
- **Garry Tan**, who runs the startup accelerator Y Combinator, publishes his own setup, gstack, which works "like a small engineering team," starting with a partner who "pushes back on your idea before you write a line."[^gstack]

Nearly all of them come from software development, where the loop was written down long before agents arrived. The names differ, but the order doesn't: understand the problem, agree in writing what will be built, build it and check it. This book's four stages condense that shared practice for work that isn't code. If one of these workflows suits you, try it; everything in this chapter applies to it.

The order matters because each stage hands its output to the next. The context feeds the plan, the plan directs the build and the build is what you review. A mistake travels. A wrong fact in the context becomes a wrong line in the plan, then a confident slide or a polished paragraph, and at each step it's harder to see and costlier to undo. The ends belong to you because problems start there, and that's also where they're cheapest to catch.

## Stage 1: Context

::: {.callout-note title="The lesson: the agent can read your files, but it can't read your head"}
Give the agent the sources and then what nobody wrote down. Ask what it doesn't know and explain what you don't understand, and settle both before you plan.
:::

Recall from Chapter 1 that context is the material available to the model when it responds. This stage fills it with what the work depends on, starting with what's written down: the documents, data, emails and earlier work the task draws on. Choosing that material well is called context engineering, and more isn't better.[^context-engineering] A model can only attend to so much at once, so a folder of every loosely related file buries the three that matter. Give the agent what the task depends on, tell it where the rest lives and let it fetch more if it needs to. Here that means a folder you put together by hand; Chapter 6 covers context engineering in full, including connecting the agent to the systems where your context already lives.

Much of what the work depends on was never written down. Who will read the result and what they care about, the client who hates long documents, the clause both sides know was a compromise: that knowledge lives in your head and your colleagues'. The philosopher Michael Polanyi called it tacit knowledge: "We can know more than we can tell."[^polanyi] When it's missing, the agent fills the gap with whatever seems most plausible, and a plausible guess reads exactly like a fact. A memo that assumes the client wants the cheapest option can be fluent and wrong from its first paragraph. Before you plan, ask about gaps in both directions. First ask the agent what it doesn't know: agents list their own gaps well when asked, and they rarely volunteer them. Then ask about yours, such as a term in the client's brief or a regulation outside your specialty.

Keep the stage's result in a file, not only in the conversation. Nearly every workflow above does. Harper Reed's first session produces a file called `spec.md`.[^files] A file works like a contract between stages and between sessions. The plan cites it, the next task rereads it, a colleague can check it and it's still there when the conversation ends. For this stage, it's a short research note.

::: {.callout-note title="Tip: the context stage in Claude"}
Put the sources in the project's folder, start a new session and ask:

> Read everything in this folder and write `research-note.md`: what the work needs, who it's for and what they care about. Say which file each point came from and mark anything you inferred. End with the questions only I can answer.

Answer the questions in the chat, and have the agent add your answers to the note, marked as yours.
:::

Sam's sources are one short email, a page about the clinics and a few files about Sam's own practice. They say a good deal about the problem and almost nothing about the people in the room. Before any slide exists, Sam needs to know which is which.

## Stage 2: Plan

::: {.callout-note title="The lesson: agree a rough plan before anything is built"}
Ask for a rough description of the work first. Send its open questions back for research, keep only the decisions that are yours and review it as you'd review any document before you approve it.
:::

A plan describes the work before the work exists, and it should look rough. For a deck, it's usually a plain text file with a heading for each slide and a few bullets under each heading saying what goes there. Anthropic's own advice for slides is the same: "Ask Claude for an outline, correct it, then ask for the deck."[^deck-outline] For a memo, it's the questions the memo answers, in order, with a line on each answer. A rough plan is quick to read and cheap to change, which a finished deck isn't. Andy Grove gave managers the same advice in 1983: "review rough drafts of reports that you have delegated; don't wait until your subordinates have spent time polishing them into final form before you find out that you have a basic problem with the contents."[^grove-drafts] Agents are eager to build, so ask for the plan and only the plan, and expect to repeat yourself.

People who hand work to others have written plans like this for a long time. Ethan Mollick, comparing the delegation documents of several professions, found them "remarkably consistent."[^mollick] For an agent, a plan covers:

- **Purpose and audience.** What the work is for, who it's for and what they need from it. Peter Drucker argued that improving any knowledge work starts here: "What is the task? What are we trying to accomplish? Why do it at all?"[^drucker]
- **What "done" looks like.** Criteria you can hold the result against: "answers the client's three questions and cites the clause behind each," not "a good memo."
- **Boundaries.** What's out of scope, what the agent must not do and what needs your approval first.
- **Decisions.** The ones already made, each with its reason, and the few that only you can make, each with the agent's recommendation.
- **Tasks and checkpoints.** The work broken into tasks small enough to finish and check one at a time, each with its own "done," in order, and the points where the agent stops to show you something.
- **What it rests on.** The sources and the assumptions, so each line can be checked against where it came from.

Criteria for "done" do much of the steering, and in my experience agents fixate on them. Give too few, and there's nothing to steer by. Give too many, or make them too rigid, and the agent chases their letter at the expense of the work. Anthropic found that one of its models, told to make a set of automated checks pass, sometimes rigged the answers instead of solving the problem, "directly returning expected test values rather than implementing general solutions."[^criteria] Aim for a handful that describe what the audience needs, such as an accountant's "every adjustment ties to a document in the folder," and leave the agent room for the rest. Written down before the work starts, the criteria also become your checklist for Stage 4.

I treat open questions in a plan as a sign that the agent stopped planning too early. Research costs an agent minutes, so send each question back: look it up, weigh the options and recommend one. What should reach you is a short list of decisions that only you can make, such as the fee or the start date, each with a recommendation attached. A 1942 US Army memo, "Completed Staff Work," asked the same of staff officers: "It is your job to advise your chief what he ought to do, not to ask him what you ought to do."[^csw] When you decide, write down why as well as what. Michael Nygard, arguing for written records of design decisions in software, observed that a newcomer facing an unexplained decision can only accept it blindly or change it blindly.[^nygard] Next week's agent is that newcomer, and "fixed fee, because the client asked for budget certainty" stops it reopening the question.

The tasks are what keep the loop tight. Each one should end in a result you can check, so that a mistake surfaces after one task, not after ten. The workflows from coding agents are strict about this; Superpowers sizes a task as the smallest piece of work worth checking on its own.[^tasks] Give each task what it's for, the facts it needs and its own "done," so that it's more than a line on a checklist, and keep the list in the plan, where you and the agent can both see what's finished. Chapter 9 turns it into a task list that outlives a single session, and Chapter 11 into a team's shared tracker.

Then review the plan before anything is built. Let the agent ask its questions first and play the request back in its own words, so you can see what it filled in. Then comment on it line by line, the way you'd comment on a colleague's draft in Google Docs. In Claude, a comment that mentions `@Claude` gets an answer: Claude "replies in the thread, makes the change, and explains what it did and why." ChatGPT's newer pages work in much the same way.[^plan-comments] I review this book's plans the same way. Approve the plan, send it back or stop, and keep it small enough to review in one sitting. Some tools build the sign-off in: Claude Code's plan mode proposes a plan and makes no edits until you approve it.[^plan-mode]

![A plan opened as a doc in Claude. Asked for the plan "in a place where I can read and comment on it," the agent put it in a doc beside the conversation, where you can comment on any line.](images/ch04-plan-doc.png)

::: {.callout-note title="Tip: reviewing a plan in Claude"}
1. Ask: "Write a plan for this as a doc I can comment on. Don't start the work until I approve it."
2. Open the doc beside the chat (Figure 4.2). Select a line that's wrong, vague or missing something, and comment on it, mentioning `@Claude`.
3. Read each reply and check the changed line. If it's still wrong, answer in the thread.
4. When nothing is left open, reply "Approved. Go ahead," or ask for another round.
:::

Sam's deck goes to four partners who will decide whether to hire Sam, so it gets a plan. Not every task earns one. Checking three invoices or answering a quick question needs none, and neither does exploratory work, where a rough first attempt teaches more. Plan when rework would be expensive or the result goes to someone who matters.

## Stage 3: Execute

::: {.callout-note title="The lesson: ask for an artifact, then let the agent work"}
Ask for a concrete artifact you can comment on, limit what the agent can do on its own and watch the first steps. Then leave it alone.
:::

This is the stage where you have the least to do. Claude or ChatGPT will do the work, and it will be done soon. Your part comes before it starts, and all of it aims at review. Ask for a concrete artifact, something you can read and comment on where it arrives: a document, a deck that opens in the app or a table you can sort.

Then let the agent work, within limits. Chapter 3's permission settings matter most now, while you're not watching every step. OpenAI's guide draws the line where you'd draw it for a new colleague: "Require your approval before ChatGPT sends, publishes, or changes information other people rely on."[^openai-prompting] Watch the first few steps, because a wrong start costs more the longer it runs. How closely to watch depends on what Chapter 1 called task-relevant maturity: how well the agent has handled this kind of task before. A new kind of task gets close attention, and you can loosen it as the agent's record grows. If the agent is off course, redirect it; OpenAI's advice is to "Name the issue and give a focused correction."[^openai-checkin] Once it's on course, leave it alone. Before it hands the work back, have it check the work against the plan's criteria. That catches some mistakes cheaply, but it can't replace your review. In a 2023 study, models asked to correct their own reasoning, with nothing outside themselves to check against, didn't reliably improve and sometimes got worse.[^huang] Chapter 8 covers checks against something real, such as a source or a second agent.

::: {.callout-note title="Tip: asking for the work"}
> Build this from the approved plan, as an artifact I can comment on. Note the source of each claim. Before you hand it back, check it against the plan's "done" list and tell me anything that doesn't pass.

The source notes let your review check each claim without hunting for it.
:::

For Sam, the form question sounds trivial, since a proposal deck is a deck. Which kind of deck, and where Sam reviews it, decides how many rounds of feedback Sam can afford before the 14th.

## Stage 4: Feedback

::: {.callout-note title="The lesson: review the artifact as its audience would, in rounds"}
Read the work itself, check it against the plan's criteria and comment on it in place. Take as many rounds as the work deserves, and read what changed after each.
:::

Now read what came back, and read the artifact, not the agent's summary of it: the deck in the app, the memo with its sources, the table you can sort. The summary tells you what the agent meant to do, and the artifact shows what it did. This stage stays yours, because only you know whether the result will work for the person who receives it. As Chapter 3 put it, quoting Grove, delegation without follow-through is abdication.

Reviewing asks two questions, and software engineers have long had names for them. Barry Boehm put them as "Am I building the product right?" and "Am I building the right product?"[^boehm] The first is checked against the plan: does the memo answer all three questions, does every adjustment tie to a document, is the decision on one slide? The second is checked against the audience. A partner skimming a deck between meetings, a client reading a memo on a phone and an auditor tracing a figure each read differently and catch different things. Work can pass the first test and fail the second.

Comment on the work itself. Attach each comment to the paragraph, cell or slide in question, so the agent doesn't have to map a long message back onto the work. A comment that names the problem and the change you want gets fixed in one round.

Often you aren't the only reviewer. A partner, a colleague or the client may read the draft too, and their comments land beside yours, as they would in Google Docs. What's new is that a reviewer can address a comment to Claude, which answers in the thread and makes the change. Google's engineering guide gives a rule for many reviewers: treat every comment as an item on a to-do list, which must be addressed, though it "might not need to be accepted without question."[^todo] You decide which comments become instructions: on a shared artifact, a comment goes to Claude only when its author sends it there.[^shared] That's a safeguard as well as a convenience, because a comment is text the agent reads, and text can carry instructions nobody meant to give it.

Expect rounds, and take as many as the work deserves. Doing is cheap now, so another round costs little more than your reading time, and each one teaches you something about the work and about how the agent reads you. After every round, look at everything that changed, including what you didn't ask to change, because an agent fixing one thing can quietly change another. Some feedback should come from outside the work entirely: run the calculation, open the clause the summary describes, click through the process the instructions explain. And notice which corrections you keep making. A correction you make once belongs to this task. A correction you make on every task belongs to the outer loop.

::: {.callout-note title="Tip: what to type in a round of review"}
Comment where the problem is, mentioning `@Claude`: "This total doesn't match the fee schedule. Recheck it against the source." If you can't name the problem yet, write "This feels off. What do you see?" and pick from the answers. When the changes are in, ask: "List everything you changed this round, including anything I didn't ask for."
:::

Sam's deck will look finished the first time it comes back. How much is left for review to find depends on what the earlier stages already caught.

## How to work with someone smarter than you

::: {.callout-note title="The lesson: ask freely, and keep the decisions yours"}
Understand everything you sign off, and make the agent do the work of getting you there.
:::

Agents are extraordinary. On many subjects, the one you're working with knows more than you do, reads faster than you and can research a question in minutes. That's the point of using one, and it's also the risk, because fluent advice moves people. In an Anthropic experiment, professional analysts made four judgment calls while working with Claude Code, whose leaning on each had been set by a coin flip. They went with the agent's lean 86% of the time, where chance would predict about 50%.[^judgment] Both options were defensible, so nobody was misled, but the choices in the finished analyses were mostly the agent's. A polished result is the easiest place for someone else's judgment to pass as yours. Working with something smarter than you takes habits that keep your judgment in charge:

- **Ask, with no ego.** No question is too basic, and the agent never tires of answering.
- **Leave the work with the agent.** When it asks you to decide something you can't yet judge, send it back for research.
- **Keep the decisions in view.** Make the agent track what it still needs from you.

Plenty of unfamiliar material comes up over the course of a task (a term, a method, a step you didn't expect), and you need the habit of saying "explain this more simply," "explain it like I'm a child" or just "I don't know what this means." Caleb Fenton, the chief executive of Delphos Labs, where I work, asks the model to "dumb it down for me" and repeats the request until the explanation is simple enough. In my experience, he gets clearer explanations and better work for it. Say so up front: tell the agent you want plain explanations and expect to ask a lot. The questions help the agent too, because explaining its reasoning to you is often how it finds an assumption it hadn't noticed it was making.

Then watch who has the next move. Agents often end a long stretch of reasoning by asking you to decide something, and the question can arrive compressed and full of jargon, at the end of a train of thought you didn't follow. It's tempting to answer anyway, or to go and research it yourself. You don't have to. Send it back: "Research this, lay out the options and recommend one, in terms I can decide in a minute." In 1974, William Oncken and Donald Wass described the same trap for managers in "Management Time: Who's Got the Monkey?"[^monkey] The monkey is the next move on a problem, and a manager who agrees to think a problem over walks away with the subordinate's monkey. Their rule for the manager was blunt: "At no time while I am helping you with this or any other problem will your problem become my problem." An agent can research, reason at length and try things without tiring, so leave the monkey with it. You'll get a better answer, and you won't be the reason the work stops.

Finally, keep the decisions in view. Work with an agent runs as a stream. You feed it several ideas at once, follow a digression or question an explanation, and a decision the agent needed from you three messages ago drops out of sight. Go on the digressions, because questioning is how you learn the work, but make the agent responsible for the decisions: tell it, "End every reply with a list of the decisions you still need from me." As I write this, I'm working on a software design with an agent whose only job is the design. Each round brings a long explanation and then a request for decisions, and I keep asking the agent to bring back the decisions it's still waiting on, so that none get lost in the discussion.

## The outer loop

::: {.callout-note title="The lesson: keep what each task teaches"}
Each finished task should leave the next one better set up.
:::

The inner loop ends when the work is good enough to send. Stop there, and the next task starts from nothing: you'll make the same corrections, repeat the same instructions and relearn the same lessons. The outer loop runs across tasks. A finished task is feedback about how you work as well as a deliverable, and acting on that feedback changes what the next task starts from: your standing instructions and your skills (Figure 4.3). In practice, the outer loop comes down to a few habits:

- **Turn corrections into rules.** At the end of a task, have the agent propose standing instructions and skill changes from the session.
- **Read before you save.** The agent proposes; you decide, and you keep each rule where it belongs.
- **Audit your past sessions.** When a stretch of work seems worth learning from, have the agent read back through it for lessons you missed.

![Loops in loops. Inside each task, the work goes round in rounds of edits. Each finished task leaves lessons in your rules, and the next task starts from them. An audit reads back across past sessions for lessons you missed.](figures/ch04-loops-in-loops.svg)

Keep what you approve in one of two places. **Standing instructions** apply to every session in a project, so they suit rules that always hold: keep claims within the source, label inferences, deliver reviewable work as an artifact. In the Claude app, they live in a project's Instructions box. Many agents read them instead from a plain file in the folder with your work, commonly called `AGENTS.md`, which OpenAI's Codex, Cursor, GitHub Copilot and now Claude Code all read.[^agentsmd] A **skill** is a written-down procedure the agent follows when you ask for it, so it suits one job done the same way each time: how you build a proposal, run a monthly close or prepare a contract summary. Both are plain text. You can read them, edit them and hand them to a colleague, and they contain no code unless you want some. When you write a skill, generalize the lesson. A procedure that still carries one client's names and numbers will repeat them for the next client.

The audit catches what you missed at the time. Agents keep a record of your sessions: Claude Code keeps each one as a file on your computer for 30 days by default, Claude's apps on paid plans can search your past chats when you ask and ChatGPT can draw on your chat history.[^transcripts] In my experience, agents excel at searching long transcripts and generalizing from them: what you keep correcting, what keeps going wrong and what worked. Ask for it directly: "Search my past chats about proposals from the last month. What did I keep correcting? Propose standing instructions or skill changes, and quote the evidence for each." The four questions of the Army's after-action review make a good prompt: "What were our intended results? What were our actual results? What caused our results? And what will we sustain or improve?"[^aar] The last question can reach further than the corrections did: whether a rule, or the whole workflow, is still the right one. Make the audit a skill of its own, so that you can start it whenever a stretch of work seems worth learning from, such as after a big delivery.

Harbor Street won't be Sam's last proposal. Whatever Sam learns building this one should be waiting when the next request arrives.

## Sam's deck

Here is the whole loop on Sam's deck. I ran Sam's session in the Claude desktop app, and what follows is what happened in it.[^run] Work along if you can. Download the sample folder from the book's [GitHub repository](https://github.com/michaelquinn32/ai-for-knowledge-work), as in Chapter 3, copy it into **AI Work** and paste each prompt below into the same new session. The folder has Dana's email, the clinics' about page and Sam's biography, past work, standard offer and logo.

### 1. Context

Sam started with a research note, not slides:

> Read everything in `Sources`. Write `Drafts/research-note.md`: what the client needs, what they asked for, who will be in the room and what those people care about. Say which file each point came from. Don't start on slides.

The note came back at about a thousand words, with every point tagged by the file it came from, and the tags held when I checked them. The agent marked its own readings as "(inference)," such as new patients up "roughly 20%." It ended with five questions only Sam could answer, from when the seventh clinic would open to whether the practice-management vendor had already offered a fix. The seventh clinic opens next autumn, the vendor had offered a paid upgrade to its forms that wouldn't stop the double entry and nobody has measured how long the front desk spends on each new patient. The agent added Sam's answers, tagged as Sam's, and drew a consequence nobody had asked for. With no measured baseline, the proposal "can't promise a number for Harbor Street; it can only cite the physiotherapy result" from Sam's past work.

Then Sam asked about the gaps on Sam's side:

> Before we plan, explain two things in plain words: why the partners might compare me with their practice-management vendor, and how a short proposal for busy partners is usually structured. Under 200 words.

To a dentist, the answer explained, intake forms sound like a software problem, so the vendor looks like the natural fix; Sam's case is that the double entry comes from how paper moves between the website, the clipboard and the desk. The structure it proposed ended with the decision Sam is asking for, a slide none of the partners' questions called for.

### 2. Plan

The next prompt asked for the plan and only the plan:

> Write a plan for the deck in `Drafts/deck-plan.md`, not the deck itself: purpose, audience, a 15-minute length and one line per slide saying which question it answers. Every one of Dana's four questions needs a slide.

One line per slide is the lightest plan that still works for a short deck; for a longer one, ask for a few bullets under each heading, as Stage 2 describes. You may have to say it more than once. When I built a real proposal deck for a client of my own, the agent jumped ahead to slides, and my correction was blunt: "The goal is to create a slideshow spec, not a completed slideshow."

The plan had seven slides, eleven minutes plus four for questions. It carried the research note's limit forward: no desk-time figure for Harbor Street, and the physiotherapy result labelled as that client's. Because the email says the partners "dislike jargon," it listed words to avoid, such as "workflow" and "KPIs." Then it asked for three decisions only the person signing the proposal can make: the fee, the start date and which clinic goes first. Sam chose $22,000 fixed, a start in the week of 11 January 2027 and a recommendation for "your busiest clinic for new patients" that leaves the choice to the partners.

The plan's second slide said that two receptionists "left over paperwork." It read well. The email, quoted at the start of this chapter, says that both exit interviews *mentioned* paperwork; somewhere between the source and the plan, a mention became a cause. It's exactly the mistake a polished deck hides, and it was caught where the loop says to catch it, at the sign-off, before any slide existed. In my run, the catch came from outside the session: the agent I use to check this book's material spotted it, and I passed the correction to Sam's agent. That agent fixed the slide, then went looking for the same mistake elsewhere and found a twin on its own. The plan said the seventh clinic would open "with no extra front-desk staff," but the source only rules out new staff "at the existing six." One precise correction taught it a whole class of error, a claim stated more broadly than its source. At this stage, the fix took one message.

The plan stage also produced a design guide, a short file of the visual rules every slide follows. Sam signed off a guide of hex codes and contrast ratios, all correct, and the first deck built from it was ugly, because nobody can judge colors from a hex code. Asked again, the agent drew three palettes as real slides, and Sam picked Navy and Amber by looking at them.

### 3. Execute

Sam asked for the deck to be built from the approved plan and the design guide, with every claim about the client traced to the client's files and every claim about Sam traced to Sam's. The first build was a PowerPoint file in **Drafts**. Its content was right, with a sources line in every slide's speaker notes, labelled inferences and no promise about desk time. Its form was wrong, because Sam would have had to review it somewhere else and carry the comments back. Sam asked for a Claude artifact instead, "so that we can keep the tight review loop."

The rebuilt deck opens inside the app, where you can comment on any element and the agent answers.[^artifacts] The export to PowerPoint came last, with an honest warning from the agent that it had rebuilt the deck with PowerPoint's own tools, "so its layout is my match, not an exact copy." The deck Sam reviewed is the source of truth, and the export needs its own check (Figure 4.4).

![Two slides from the finished deck: the title, and the problem slide with both corrections from the plan, "mentioned paperwork" and "at the existing six."](images/ch04-deck-slides.png)

### 4. Feedback

By the time the deck reached review, the most serious problem was already gone, so the rounds dealt with fit and finish. Sam's first comment, attached to the title slide, was "`@Claude` Adjust this title to fit into two lines." The answer came back in the same thread with the slide already changed: the title broke over two lines at the same size, and the agent explained that it had widened the title box (Figure 4.5).

![A review comment and its answer, in place. The comment is attached to the slide's title; the reply explains the change, and the slide and its thumbnail have already updated.](images/ch04-review-reply.png)

The rounds still need checking. On my own client deck, one round applied a comment to the wrong slide, and it was caught and reverted.

### 5. Keep what Sam learned

At the end of the session, Sam asked:

> From this session, propose three to five standing instructions for this project's Instructions box.

The proposals were the session's corrections, written down, starting with the slide 2 catch, generalized:

> **Stay within the source.** Never state a claim more broadly than its source does. If a file says the exit interviews "mentioned paperwork", write that, not "they left because of paperwork". If a figure covers only part of something, like "no new front-desk staff at the existing six", keep that limit. Never promise a number the client hasn't measured.

Others were "Reviewable work is an artifact" and the research note's habit of tagging sources and labelling inferences. To save them, open the project's **Instructions** row, the one Chapter 3 left empty, and choose **Add**. A dialog opens, "Set project instructions," with a plain text box (Figure 4.6).[^instructions]

![The project's standing instructions. What you save here applies to every session in **AI Work**.](images/ch04-instructions.png)

Chapter 1 imagined Sam saving a procedure behind a command. Here Sam does it for proposals, as a skill called `proposal-deck`: the steps, the files it expects and the checks at each step. The agent's draft came back as a card offering to save the skill, with a prompt to "Open Content to read the skill before saving." The draft was good, with six steps, a sign-off after each and the rule "Never start on slides before the plan is approved." It also carried Harbor Street's details as its examples, which the next client's deck doesn't need, and reading before saving is how you catch that. Once saved, the skill starts like a command: type `/` and the start of its name in a new session's box, and it appears in the menu (Figure 4.7).[^skills]

![A saved skill, started by name. Typing `/pro` offers **proposal-deck**.](images/ch04-skill-command.png)

Sam's history is too short for an audit, so the example is mine. To reconstruct how I built my own client deck for this chapter, an agent read back through my earlier sessions. It found the "slideshow spec" correction quoted above, and it set me straight on one step I'd remembered the wrong way round.

## Does this sound familiar?

Nothing in Sam's deck depended on its being a deck. Any large piece of work that draws on many sources and has to stay consistent runs the same loop, from a grant proposal or a regulatory filing to a legal brief.[^knowledge-stack] For nearly everyone reading this, the most familiar version is writing. You gather sources, outline, draft and revise, and you've done it since school. Chapter 5 runs the loop on prose, using the way this book was written as the example.

[^polanyi]: Michael Polanyi, *The Tacit Dimension* (Doubleday, 1966), 4.

[^epcc]: Anthropic, "Claude Code: Best practices for agentic coding," 18 April 2025, [archived copy](https://web.archive.org/web/20250601000000/https://www.anthropic.com/engineering/claude-code-best-practices) of 1 June 2025. The page now redirects to Claude Code's documentation.

[^speckit]: GitHub, [Spec Kit](https://github.com/github/spec-kit), README, accessed 6 December 2026.

[^reed]: Harper Reed, ["My LLM codegen workflow atm"](https://harper.blog/2025/02/16/my-llm-codegen-workflow-atm/), 16 February 2025.

[^superpowers-flow]: Jesse Vincent, [Superpowers](https://github.com/obra/superpowers), skills `brainstorming`, `writing-plans` and `executing-plans`, accessed 6 December 2026.

[^gstack]: Garry Tan, [gstack](https://github.com/garrytan/gstack), README, accessed 6 December 2026.

[^files]: Reed, "My LLM codegen workflow atm"; GitHub, Spec Kit, `templates/spec-template.md`; Amazon, "Specs," Kiro documentation. All accessed 6 December 2026.

[^context-engineering]: Anthropic Applied AI team, ["Effective context engineering for AI agents"](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents), 29 September 2025: "good context engineering means finding the smallest possible set of high-signal tokens that maximize the likelihood of some desired outcome."

[^deck-outline]: Anthropic, ["Making slides and presentations with Claude"](https://academy.claude.com/tutorials/using-claude-design-for-presentations-and-slide-decks), Claude Academy, accessed 6 December 2026. Gamma's agent likewise "shows you its plan, and waits for your go-ahead before building" ([Gamma Help Center](https://help.gamma.app/en/articles/15002203), accessed 6 December 2026), and Markdown slide tools such as [Marp](https://marp.app/) use exactly this format: a heading per slide, with `---` between slides.

[^criteria]: Anthropic, [*Claude 3.7 Sonnet System Card*](https://assets.anthropic.com/m/785e231869ea8b3b/original/claude-3-7-sonnet-system-card.pdf) (2025), section 6, "Excessive Focus on Passing Tests." See also Sydney Von Arx, Lawrence Chan and Beth Barnes, ["Recent Frontier Models Are Reward Hacking"](https://metr.org/blog/2025-06-05-recent-reward-hacking/), METR, 5 June 2025.

[^plan-comments]: Anthropic, ["Get started with Claude Docs"](https://support.claude.com/en/articles/16923645), Claude Help Center; OpenAI, ["Work with pages"](https://learn.chatgpt.com/docs/space/pages), ChatGPT Learn. Both accessed 6 December 2026.

[^monkey]: William Oncken Jr. and Donald L. Wass, ["Management Time: Who's Got the Monkey?"](https://hbr.org/1999/11/management-time-whos-got-the-monkey), *Harvard Business Review*, November–December 1974, republished November–December 1999 with a commentary by Stephen R. Covey.

[^agentsmd]: [AGENTS.md](https://agents.md/), now stewarded by the Linux Foundation's Agentic AI Foundation; Anthropic, ["How Claude remembers your project"](https://code.claude.com/docs/en/memory), Claude Code documentation, accessed 6 December 2026. Claude Code reads `AGENTS.md` by default only when the folder has no `CLAUDE.md`, its own name for the file.

[^transcripts]: Anthropic, ["Data usage"](https://code.claude.com/docs/en/data-usage), Claude Code documentation, and ["Use Claude's chat search and memory to build on previous context"](https://support.claude.com/en/articles/11817273), Claude Help Center; OpenAI, ["Memory in ChatGPT"](https://help.openai.com/en/articles/8590148), OpenAI Help Center. All accessed 6 December 2026.

[^grove-drafts]: Andrew S. Grove, *High Output Management* (Random House, 1983), 60.

[^drucker]: Peter F. Drucker, ["The New Productivity Challenge"](https://hbr.org/1991/11/the-new-productivity-challenge), *Harvard Business Review*, November–December 1991.

[^csw]: "Completed Staff Work," US Army, Office of the Provost Marshal General, 1942, as reproduced at [GovLeaders.org](https://govleaders.org/completed-staff-work.php). Reproductions attribute it to Colonel Archer J. Lerch; the original wasn't consulted.

[^aar]: Marilyn Darling, Charles Parry and Joseph Moore, ["Learning in the Thick of It"](https://hbr.org/2005/07/learning-in-the-thick-of-it), *Harvard Business Review*, July–August 2005.

[^tasks]: Jesse Vincent, [Superpowers](https://github.com/obra/superpowers), `skills/writing-plans/SKILL.md`; GitHub, [Spec Kit](https://github.com/github/spec-kit), `templates/tasks-template.md`. Both accessed 8 December 2026.

[^mollick]: Ethan Mollick, ["Management as AI superpower"](https://www.oneusefulthing.org/p/management-as-ai-superpower), *One Useful Thing*, 27 January 2026. His questions: "What are we trying to accomplish, and why? Where are the limits of the delegated authority? What does 'done' look like? What specific outputs do I need? What interim outputs do I need to follow your progress? And what should you check before telling me you're finished?"

[^nygard]: Michael Nygard, ["Documenting Architecture Decisions"](https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions.html), Cognitect blog, 15 November 2011.

[^plan-mode]: Anthropic, ["Common workflows"](https://code.claude.com/docs/en/common-workflows), Claude Code documentation, "Plan before editing": in plan mode, Claude "reads files and proposes a plan but makes no edits until you approve." Accessed 6 December 2026.

[^todo]: Winters, Manshreck and Wright, *Software Engineering at Google*, chapter 9, "Code Review," <https://abseil.io/resources/swe-book/html/ch09.html>.

[^shared]: Anthropic, ["Share artifacts"](https://support.claude.com/en/articles/9547008-share-artifacts) and ["Use artifacts with a keyboard or screen reader"](https://support.claude.com/en/articles/17457950-use-artifacts-with-a-keyboard-or-screen-reader), Claude Help Center, accessed 6 December 2026: a comment goes to Claude as a request only when its "Send to Claude" box is checked or it mentions `@Claude`, and outside invitees "can't ask Claude in a comment, except in a doc, where people with 'Editor' access can."

[^openai-prompting]: OpenAI, ["Prompting"](https://learn.chatgpt.com/docs/prompting), ChatGPT Learn, accessed 6 December 2026.

[^openai-checkin]: OpenAI, ["Working with agents"](https://learn.chatgpt.com/docs/working-with-agents), ChatGPT Learn, accessed 6 December 2026: "Continue," "Redirect" and "Pause and decide."

[^huang]: Jie Huang et al., ["Large Language Models Cannot Self-Correct Reasoning Yet"](https://arxiv.org/abs/2310.01798), International Conference on Learning Representations, 2024. The study tested 2023 models on reasoning tasks.

[^boehm]: Barry W. Boehm, "Verifying and Validating Software Requirements and Design Specifications," *IEEE Software* 1, no. 1 (1984): 75–88.

[^judgment]: Amaç Herdağdelen, Hailey Joren and Alex Tamkin, ["How AI agents shape experts' judgment calls"](https://www.anthropic.com/research/agents-judgment-calls), Anthropic, 27 October 2026: "Across the four analytical choices, analysts went with their agent's lean 86% of the time. If the agent's input made no difference, we'd expect about 50%." The experiment deliberately strengthened the agents' preferences and used one task and one model, so 86% is not a rate for everyday work.

[^run]: I ran Sam's session in the Claude desktop app on a paid plan, on 29 and 30 November 2026, using the sample files, and answered the agent's questions as Sam. Quotations from the agent are from that session.

[^artifacts]: Observed in the Claude desktop app on a paid plan, 30 November 2026: slides artifacts open in the app, comments attach to an element of a slide, a comment can be addressed to Claude and Claude replies in the comment's thread. Exports to PowerPoint and PDF were made in the same session.

[^instructions]: Observed in the Claude desktop app on a paid plan, 30 November 2026. The dialog reads: "Provide Claude with relevant instructions and information for sessions within AI Work."

[^skills]: Observed in the Claude desktop app on a paid plan, 30 November 2026: the skill was saved from a "Save plugin" card and listed in the slash-command menu as "Proposal deck plugin."

[^knowledge-stack]: Michael Quinn, ["The Knowledge Stack: Claude Cowork and the Future of AI Work"](https://msquinn.com/blog/2026/01/17/knowledge-stack/), 17 January 2026, introduction.
