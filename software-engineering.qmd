# What happened to software engineering

Between early 2025 and late 2026, the field of software engineering was turned upside down. Anthropic puts Claude's share of the code merged into its codebase before Claude Code's release in February 2025 “in the low single digits.” By May 2026, Claude wrote more than 80% of it.[^anthropic-rsi] In October 2026, Gergely Orosz summed up what he was seeing in *The Pragmatic Engineer*: practically nobody writes code by hand anymore.[^pe-state] An engineer can now spend a whole day making software and hardly touch the code.

In February 2026, I described the change in my own day: “I used to spend most of my day deep in implementation.” I was figuring out how programs fit together, tracking down errors and rewriting code until it felt right. “Now I spend that time on process and specification.”[^all-the-way-down] What does a task description need to say so that the agent doesn't make assumptions I'll have to unwind? That question used to feel like overhead. Now answering it is work I can't afford to skip.

In *Software Engineering at Google*, Titus Winters gives a definition that makes sense of the change: “Software engineering is programming integrated over time.”[^google-definition] Writing a working program is one thing. Keeping it useful as people depend on it, requirements change and the original authors move on is another. Agents took the programming; the engineering remains. And on teams that work this way, every engineer now does the senior engineer's job: describing the work, delegating it and reviewing what comes back. That is management.

Working with an agent often means writing code now, if you know what to ask, and the agent frequently writes code to finish a request without your noticing. In that sense, everyone can be a software engineer. Andrej Karpathy, a founding member of OpenAI, named the casual version of this in February 2025: *vibe coding*, in which you “fully give in to the vibes, embrace exponentials, and forget that the code even exists.” He meant it for “throwaway weekend projects.”[^vibe] I think the dismissive connotations of the term are undeserved when it lets someone build what they could not make before. A year later, he noted that professionals were making agents their default way to program, “except with more oversight and scrutiny,” and offered a name for it: *agentic engineering*. You are “orchestrating agents who do and acting as oversight,” and “there is an art & science and expertise to it.”[^agentic-engineering] That shift, from vibes to engineering, is the one this book asks you to make in your own work. As Karpathy put it a few weeks later: “It's not magic, it's delegation.”[^karpathy-delegation]

## Software engineering is knowledge work

::: {.callout-note title="The lesson: work in reviewable changes"}
Software engineering is knowledge work with a few extra habits. Requests are written down, work moves in small changes and every change is reviewed before it counts. Review on real work is also how the field trains its people, and it's how you'll train your agents.
:::

Software engineering is a field of knowledge work, one flavor among many. Like a lawyer or an analyst, an engineer spends the day reading, discussing, deciding and writing, and some of that writing happens to be code. How much? Nearly 6,000 Microsoft developers who described their previous workday reported spending about 15% of it reading and writing code, roughly as much as they spent in meetings, with debugging, testing and code review counted separately.[^meyer] Think of a lawyer who spends an afternoon reading before drafting a single clause; the drafting takes minutes, and the rest of the afternoon is what makes the clause do what the lawyer intends. Code was the clause. It was the part only engineers could write, and the rest of the process was organized around it.

Engineers call the whole sequence, from deciding what to make through keeping it working, the *software development lifecycle*. A team plans what it wants to accomplish and designs a way to do it. It builds and tests the change, reviews it and releases it. After release the team maintains what it built, and what it learns from people using it informs the next round of planning.[^marginal] You can draw those activities around a circle, but they don't all happen at the same speed.

![The software development lifecycle before agents. Writing code is at the center of a fast inner loop of testing, reviewing and merging changes. Planning, design, release and monitoring connect that work to a slower outer loop of learning from use.](figures/software-lifecycle.svg){#fig-lifecycle fig-alt="Two nested loops. The outer loop runs from plan (tickets) and design (design documents) into an inner loop, then to release and monitoring, and returns to planning. The inner loop, labeled hours to days, runs from writing code, marked as the scarce skill, through testing with automatic checks, review in a pull request and merging into version history, then back to writing code."}

In the fast *inner loop*, you can try a fix, see it fail and try again before anyone outside the team sees it. In the slower *outer loop*, you learn whether the team made the right change in the first place. This pair of loops is the seed of the book's central idea; Chapter 4 turns it into a loop for any kind of knowledge work.

Work can start with a *ticket*: a request written down as a unit someone else can pick up and finish.[^all-the-way-down] Tickets usually live in a work management system such as Jira or Linear, which records much more than the request itself: who owns it, its priority and status, the project it belongs to, what it depends on or blocks, the discussion around it and links to the changes that resolved it. “Improve search” might get a conversation going, but it doesn't tell someone what to hand back. “Make it possible to find closed accounts by account number” is closer. A ticket is knowledge stored outside anyone's head, where the next worker can find it. Deciding what a worker needs to know, and where they will find it, becomes a large subject later in the book, under the name *context engineering*.

Chapter 1 introduced branches and GitHub. Once a change on a branch is ready to show, the engineer opens a *pull request*: the proposed edit and its explanation, submitted to be accepted, or *merged*, into the shared code.[^pull-requests] Inspecting it is *code review*. A reviewer can point to the exact line that concerns them; the author revises, and the team approves the new version before it counts. The changes are small. In Caitlin Sadowski and colleagues' study of Google, the median developer authored about three changes a week, and the median change modified 24 lines.[^sadowski] That's what lets the reviewer think about the work instead of merely getting through it.[^google-review]

The pull request is worth learning even if you never write code. It treats work as a series of changes, each explained, checked and recorded before it counts, and that habit fits a contract, a report or a book as well as it fits software. Push the history to a *forge*, a hosted service such as GitHub, and it becomes an independent backup of your work too.

Repeat that cycle thousands of times and it becomes a system for teaching: engineers get feedback constantly, on real work, from people who know more than they do. A reviewer can show a newcomer a better way precisely when the newcomer has a reason to care.[^google-review] Learning scientists call this *apprenticeship*. Allan Collins, John Seely Brown and Ann Holum describe the old pattern: "the expert shows the apprentice how to do a task, watches as the apprentice practices portions of the task, and then turns over more and more responsibility." Their aim was to make experts' thinking visible, which a review comment on a real change does line by line.[^apprenticeship] Chapter 7 applies the same idea to improving an agent's work.

I used to joke that Google would make you into a software engineer whether you liked it or not. I was a data scientist; to do that job I had to learn build systems, command-line tools, code editors and cloud computing platforms. Google was a software company, and its engineers had set the pattern for how the organization worked. I led the volunteer team that maintained R, a programming language for statistics, at Google, wrote much of the infrastructure that made it work and taught other Googlers how to use R and deal with Google's development quirks. The Google book gives this kind of work a whole chapter, *knowledge sharing*, because a team's expertise is only useful if it spreads beyond the people who happen to have it.[^google-knowledge]

Teaching, reviewing and coordinating took more of an engineer's attention as they grew senior. An early-career engineer might implement a clearly defined change; a *technical lead* might write down the design, decide which parts different people should take on and review how those parts fit together. Ben Collins-Sussman puts it this way in the Google book: “Your job becomes more about high-level strategy rather than how to solve any specific engineering task.”[^google-leadership] There was already a job in software engineering that depended on other people doing most of the programming.

## What the job became

::: {.callout-note title="The lesson: your work moves to the two ends"}
When an agent does the making, your time goes to the start and the end of the job. Describe the work well enough that a capable stranger could act on it, then review what comes back against a standard you can defend. Expect review to become the slow step.
:::

In August 2025, an OpenAI team started an empty project with one rule: no code written by hand. Ryan Lopopolo reports that over five months, with three engineers directing the Codex agent, the team opened and merged roughly 1,500 pull requests and shipped an internal beta. Early progress was slower than expected. Codex didn't have the tools and structure it needed to act on broad instructions. The engineers had to “design environments, specify intent, and build feedback loops.”[^harness] They could have typed their way around a difficulty. Instead, they had to work out what would let the next agent get past it too.

Go back to the ticket. A colleague can supply much of what it leaves unsaid, from last week's agreement to which customers rely on the old behavior. An agent needs more of that context spelled out. The ticket becomes a *specification*: a statement of what must be true when the work is done, where to find the relevant decisions and what the worker must leave alone. You needn't prescribe every step, but you do need to decide which choices you're handing over. A good specification is the first tool of context engineering: the knowledge a worker needs, written where the worker will find it.

One level up is the *design document*. For a substantial project, it gives people something to argue over before they start building: the approach, the reasons for it and the tradeoffs the team accepts. At Google, most teams required one to be approved before major work began.[^google-docs] For an agent-driven team, the approved design becomes a working reference across many tickets, the project-sized version of Chapter 1's standing instructions. This is what I meant when I wrote, “Documentation is now the single most important thing that an engineer can deliver.”[^all-the-way-down] A design can survive hundreds of changes. So can a bad assumption that nobody wrote down plainly enough to challenge.

The payoff is how much more gets done. Patrick McKenzie, who writes the *Bits about Money* newsletter and hosts the *Complex Systems* podcast, had put off fixing how his business recovered failed payments, a job he estimated at one to three full days of his own work. In January 2026, he reported that Claude Code wrote 809 lines across seven files in a single pass. “The world does not appreciate how seismic an advance this is,” he said.[^patio11-claude] By November 2026, he described the adoption of Claude Code and similar tools as having “completely disrupted the entire profession of engineering in less than 12 months.”[^patio11-s1]

Software engineering is in takeoff.

Anthropic engineers and researchers estimated that 27% of their Claude-assisted work “wouldn't have been done otherwise.”[^anthropic-work] Engineers call the pile of work like McKenzie's billing fix *technical debt*: in the Google book's words, “things that ‘should’ be done, but aren't yet.”[^google-definition] Every office has its own: the template nobody updated, the reconciliation everyone works around. At Google, three developers used an AI-assisted system to carry out 39 migrations of identifiers across shared software in a year, submitted as 595 separately reviewed changes.[^migrations] Break a large job into pieces that can be checked one at a time and you can review all of it; it's also how agents work in parallel, a subject for later in the book.

At the other end of the ticket is review, and it has become the bottleneck. In a National Bureau of Economic Research (NBER) working paper, Mert Demirer, Leon Musolff and Liyuan Yang estimate that by the time developers adopted autonomous coding agents, successive generations of AI coding tools had raised recorded code changes by 240% but releases by only 30%.[^demirer] Something between writing code and shipping it is holding work back. Fiona Chen and James Stratton's study of 655 firms points to one place it gets stuck. Twelve months after agents arrived, the firms opened about 36% more pull requests, while the time a change waited between submission for review and acceptance rose 56%.[^chen-stratton]

If agents bring you five changes while you're reading the first, which questions deserve your close attention? An automated check can tell you whether an export still opens. It won't settle whether the team has promised two customers incompatible things. Decide what evidence you need before the agent writes any code.[^marginal]

Gregor Ojstersek, writing about Anthropic after interviewing engineering leader Katelyn Lesse, describes the change in who leads: “In a traditional team, you had 1 tech lead,” he writes. “Today, almost every engineer is expected to take on a tech lead role if needed.” According to the article, an eight-engineer team that used to take on one or two projects at a time can now potentially run four or five.[^el-anthropic] Describing, delegating and reviewing used to belong to whoever led the team. Now they belong to each engineer directing agents. Anthropic found that what it calls meta-work, such as specifying tasks for agents and arranging checks on their work, rose from 10% to 22% of the average employee's interactive Claude sessions between fall 2025 and spring 2026. A fifth of April survey respondents described their role as shifting from doing work to managing Claude.[^anthropic-employment] Some of the directions that used to travel with a person now have to travel with the assignment.

“Everyone becomes a manager,” Anthropic's Jack Clark told Ezra Klein in February 2026. Part of the job, he said, is building tools to monitor the agents, “making that visible to us.”[^clark] Engineers call this *observability*: arranging for a system to leave enough evidence of what it is doing that you can investigate what happened. With agents, it means seeing which assignments are waiting for approval and which keep failing the same check, the first requirement for supervising many at once.

I have watched this happen to my own career. My team uses Rust, a language I had never programmed in before and still don't really understand. Writing it is a detail for the agents.[^legibility] Some technical knowledge gained value instead. Understanding how a system works is worth far more to me now. Take Google's build system, Bazel, which turns source code into working programs. It insists that every file a step depends on be declared up front, like a closing checklist that won't proceed until every document is listed. Knowing why it insists on that tells me what to ask the agents for and how to judge what comes back. My team adopted Bazel, a tool that is supposed to require a team of specialists, because agents could grind through the toolchain work against its strict checks. What kept its value was the other half of what Google taught me: how to write a design down, how to review a change and where a team's knowledge should live. I work across systems I couldn't have understood or explained before, and I'm far better at this job than I was at any job before it. My very small team now merges hundreds of pull requests a week, the kind of output that would be impressive for a team ten times our size.

## Why software went first

::: {.callout-note title="The lesson: write the checks and the rules down"}
Software went first because its results can be checked automatically and its methods are written down. Borrow both: checks that run early, and one maintained copy of how the work is done.
:::

Start with the checks. Take an invoice for $100 with 8% tax. The export should show $108. A small program can generate the invoice, inspect the export and flag anything other than $108. That's an automated *test*, and software teams run theirs automatically on every proposed change, so the invoice test runs even on an edit that appears to have nothing to do with tax.[^google-ci] The Google book calls the principle behind this the Beyoncé Rule: if you liked it, you should have put a test on it.[^google-definition] Care about something? Write a check for it. Last month's check tells you nothing about what this morning's edit broke. AI amplifies whatever a team already has. DORA, Google's research program on software delivery, found that AI “magnifies the strengths of high-performing organizations and the dysfunctions of struggling ones.”[^dora]

“Code solutions are verifiable through automated tests,” Anthropic wrote in its early guide to building agents,[^anthropic-agents] and on *Odd Lots* Noah Brier drew the contrast, calling code verifiable in a way that “most other work is not.”[^oddlots] A failed test tells an agent which result fell short, and it tells whoever is working on the change before any reviewer or customer sees the problem. Engineers call moving a check earlier *shifting left*, after the left-to-right diagrams in which later stages sit farther to the right.[^google-definition][^google-review][^google-ci]

But the invoice test doesn't tell you whether 8% is the right rate for this customer. If the same mistaken assumption supplies both the code and the expected answer, the check passes every time.[^legibility] A machine can run the check while you do something else, but it still matters who set the answer and on what grounds.

Building checks like this for work that isn't code is the hardest problem in the book.

Google's process had another advantage: so much of it was written down. There were style guides for every major language and documentation for the tools people had to use, and Codelabs walked newcomers through a tool step by step. Google's C++ “Tips of the Week” became, in the words of the team that later published them, “a canon within Google itself, cited thousands of times per week in code reviews.”[^totw] Review was also how the rules were taught. In Google's *readability* process, experienced practitioners teach a language's conventions through actual changes; the Google book calls it “standardized mentorship.”[^google-knowledge]

Much engineering work starts with this groundwork: reading the relevant guides, earlier designs and code before planning anything. Because the rules exist in writing, an agent can be sent to one instead of being asked to infer it from examples. The Google book argues that a team needs a *canonical source* for important information: an authoritative place to look, with someone responsible for keeping it right.[^google-knowledge] Give an agent three conflicting documents and no way to tell which one governs, and it'll inherit the confusion, not the rule. Choosing what goes into that groundwork, for a person or an agent, is the heart of context engineering.

Finally, the work itself was in a form machines could read. Source code is text, and it lives with the version control history we met in Chapter 1. An agent can compare the current version with an earlier one instead of reconstructing the difference from two screenshots or guessing which attachment someone approved.[^anthropic-agents][^harness] The guides say how the work should be done; the files and their history show what actually changed.

## Make your work more like software

::: {.callout-note title="The lesson: borrow the machinery"}
You don't have to wait for your field to change. Tickets, specifications, design documents, version history and early checks work on contracts, reports and audits too.
:::

Look back at the machinery: the lifecycle, tickets and design documents, review before a change counts, automatic checks and a recorded history of every version. Engineers call the formal side of this *change management*: how a team proposes, approves and records a change. This isn't the organizational change management consultants know; it's closer to an auditor's change control. Most professions have pieces of it; few have the whole package. You can build much of it yourself.

Ethan Mollick's executive MBA students included working doctors and managers, few of whom had ever written code. With coding agents they built working prototypes that went much further than earlier classes had managed. To get there they had to give instructions another worker could act on, and in doing that, Mollick wrote, “you are basically reinventing management.”[^mollick]

Three things still separate most fields from software.

The first barrier is distance from the people building the tools. Software accounted for nearly half the actions agents took through tools that Anthropic measured on its public developer interface,[^autonomy] so builders see engineers' problems first. Claude Code's own builders used Claude Code to build it. In January 2026, *Fortune* reported that about 90% of the tool's own code was written this way.[^fortune] Engineers call using your own product *dogfooding*. The people who can change the tool are the people held up when it fails, so this week's frustration becomes next week's improvement. That distance is closing. Cowork brings Claude Code's approach to knowledge work beyond coding; OpenAI reports fast-growing use of Codex outside software development.[^cowork][^codex-work] Notion's field guide to working with agents starts from the same gap and reaches a similar answer: a shared, organized place for what a team knows, and shared agents that a few people build and everyone uses.[^notion-shape] The rest of the gap closes when you learn how these workflows actually run. That's what this book is for.

The second barrier is working habits, and here you can borrow directly. Law has redlines, audit has engagement review and actuarial standards call for model validation, so review isn't new to you.[^asop56] What's usually missing is the structure around it. Take an assignment you already know how to review and write it up as a ticket. Does the request leave room for choices that would cost you later? Turn it into a specification. For a project with several related assignments, put the common decisions in a design document. One page can be enough. Keep your working files with a history, preserve the version the reviewer actually saw and don't let a later revision inherit an approval it hasn't earned. Then dogfood the process on your own work: when the same correction comes back twice, put the rule where the worker will find it.

The third barrier, verification, is the hardest. Varun Magesh and colleagues found that three commercial legal research tools hallucinated on 17% to 33% of their benchmark queries.[^legal-tools] In medicine, Elham Asgari and colleagues recruited 50 doctors to annotate nearly 13,000 sentences just to build a way of evaluating errors in clinical notes.[^npj] Accounting comes closest to software, because accounts reconcile or they don't, although agreement doesn't tell you whether a transaction was classified correctly. Shift left where you can: check figures against an approved source before anyone reads the explanation built on them.

I think there's a real chance this barrier comes down too. In mathematics, a program called Lean can check each step of a proof against explicit rules, which is *formal verification*: using a machine to confirm that a precisely stated claim follows, rather than trying a selection of examples. The mathematician Thomas Hales insists that a person must still check whether the formal statement says what was intended, a task he calls “generally massively easier than checking the proof itself.”[^hales] Some legal work may allow the same division. Catala is a programming language for expressing legislation precisely enough to calculate its consequences, and in 2026 France's national family benefits fund committed to using it for benefits calculations.[^catala][^cnaf] Statisticians and actuaries already check procedures against simulated data and models against historical results.[^calibration][^asop56] Chapter 15 takes up where this could lead.

Put together, this is the senior engineer's job in a form you can use, and it comes down to a few habits:

1. **Agents took the programming; the engineering remains.** The job is now describing the work, delegating it with limits and reviewing what comes back. That is management. Expect the same to spread to other fields as the barriers above fall: agents drafting the brief, building the deck and reconciling the accounts while you direct and check the work. Chapter 4 shows the workflow.
2. **Write the request down.** A ticket or a specification is knowledge stored outside your head, where any worker, human or agent, can find it. Chapter 6 builds on this.
3. **Work in reviewable changes.** Small changes, each explained, checked before it counts and recorded afterward, let you trust a fast worker. Chapter 10 builds on this, for review across a team.
4. **Check early and automatically.** If you care about a result, write a check for it and run it on every change. Chapter 7 builds on this.
5. **Improve the process, not only the output.** Treat a correction you keep making as a gap in the instructions, and fix the instructions. Chapter 4 builds on this.

In Chapter 3, we'll look at the tools themselves and at what it takes to give them access to the files and applications where you already work.

[^anthropic-rsi]: Marina Favaro and Jack Clark, ["When AI builds itself: Our progress toward recursive self-improvement, and its implications"](https://www.anthropic.com/institute/recursive-self-improvement), The Anthropic Institute, June 2026. The measure counts lines merged to production that can be attributed to Claude, not all code the company writes.

[^pe-state]: Gergely Orosz, ["The state of the tech industry in 2026"](https://newsletter.pragmaticengineer.com/p/the-state-of-the-tech-industry-in), *The Pragmatic Engineer*, 6 October 2026. The claim about writing code by hand is his observation, not a survey result.

[^vibe]: Andrej Karpathy, [post on X](https://x.com/karpathy/status/1886192184808149383), 2 February 2025.

[^agentic-engineering]: Andrej Karpathy, [post on X](https://x.com/karpathy/status/2019137879310836075), 4 February 2026.

[^karpathy-delegation]: Andrej Karpathy, [reply on X](https://x.com/karpathy/status/2026735109077135652), 25 February 2026.

[^all-the-way-down]: Michael Quinn, ["It's Agents All the Way Down"](https://msquinn.com/blog/2026/02/14/agents-all-the-way-down/), 14 February 2026.

[^google-definition]: Titus Winters, ["What Is Software Engineering?"](https://abseil.io/resources/swe-book/html/ch01.html), in *Software Engineering at Google*, edited by Titus Winters, Tom Manshreck and Hyrum Wright, O'Reilly, 2020. Technical debt is defined in the chapter's note 2; the Beyoncé Rule appears under “Policies That Scale Well.”

[^meyer]: Andre N. Meyer, Earl T. Barr, Christian Bird and Thomas Zimmermann, ["Today Was a Good Day: The Daily Life of Software Developers"](https://doi.org/10.1109/TSE.2019.2904957), *IEEE Transactions on Software Engineering* 47(5), 2021. Self-reports about the previous workday from 5,928 Microsoft developers.

[^marginal]: Michael Quinn, ["Everything has a cost. Everything has a benefit."](https://msquinn.com/blog/2026/04/18/marginal-analysis/), 18 April 2026. The task-level and product-level loops are the framing used there.

[^pull-requests]: GitHub, ["About pull requests"](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/about-pull-requests), GitHub Docs, undated.

[^sadowski]: Caitlin Sadowski, Emma Söderberg, Luke Church, Michal Sipko and Alberto Bacchelli, ["Modern Code Review: A Case Study at Google"](https://sback.it/publications/icse2018seip.pdf), *International Conference on Software Engineering: Software Engineering in Practice*, 2018, section 5.2. The Google study counts changes authored, not releases, and its changes are deliberately small.

[^google-review]: Tom Manshreck and Caitlin Sadowski, ["Code Review"](https://abseil.io/resources/swe-book/html/ch09.html), in *Software Engineering at Google*, O'Reilly, 2020.

[^google-knowledge]: Nina Chen and Mark Barolak, ["Knowledge Sharing"](https://abseil.io/resources/swe-book/html/ch03.html), in *Software Engineering at Google*, O'Reilly, 2020.

[^google-leadership]: Brian Fitzpatrick, ["How to Lead a Team"](https://abseil.io/resources/swe-book/html/ch05.html), and Ben Collins-Sussman, ["Leading at Scale"](https://abseil.io/resources/swe-book/html/ch06.html), in *Software Engineering at Google*, O'Reilly, 2020.

[^harness]: Ryan Lopopolo, ["Harness engineering: leveraging Codex in an agent-first world"](https://openai.com/index/harness-engineering/), OpenAI, 11 February 2026. This is the team's account of one internal project built from scratch; human review of each individual change was not required.

[^google-docs]: Tom Manshreck, ["Documentation"](https://abseil.io/resources/swe-book/html/ch10.html), in *Software Engineering at Google*, O'Reilly, 2020, “Design Docs.”

[^el-anthropic]: Gregor Ojstersek, ["How Anthropic Builds AI-Native Engineering Teams"](https://newsletter.eng-leadership.com/p/how-anthropic-builds-ai-native-engineering), *Engineering Leadership*, 1 July 2026, interview with Katelyn Lesse. The project count describes potential capacity, not a measured average.

[^anthropic-employment]: Nathan Wilmers, Regina Catipon, Maxim Massenkoff and Peter McCrory, ["How employment is changing at Anthropic"](https://www.anthropic.com/research/employment-at-anthropic), Anthropic, 16 October 2026. The findings describe one company.

[^clark]: Jack Clark, interviewed by Ezra Klein, ["How Fast Will A.I. Agents Rip Through the Economy?"](https://www.youtube.com/watch?v=lIJelwO8yHQ), *The Ezra Klein Show*, *The New York Times*, 24 February 2026. Publisher captions, approximately 26:24, 29:09 and 33:37.

[^legibility]: Michael Quinn, ["Agentic coding assistants are a route for increased legibility"](https://msquinn.com/blog/2026/07/03/legibility-agents/), 3 July 2026.

[^patio11-claude]: Patrick McKenzie, ["Claude Code makes several thousand dollars in 30 minutes"](https://www.complexsystemspodcast.com/episodes/claude-code/), *Complex Systems*, 29 January 2026. McKenzie's own estimate and account of the work, not a timed comparison.

[^patio11-s1]: Patrick McKenzie with Zvi Mowshowitz, ["Reading the Anthropic S-1"](https://www.complexsystemspodcast.com/episodes/reading-the-anthropic-s-1-with-zvi-mowshowitz/), *Complex Systems*, 6 November 2026. McKenzie's characterization of adoption, not an industry statistic.

[^chen-stratton]: Fiona Chen and James Stratton, ["Artificial Intelligence in the Firm: Bottlenecks in Software Production"](https://fion.ac/jellyfish.pdf), Harvard University job market paper, version of 19 November 2026. Estimates come from 655 firms tracked by Jellyfish.

[^anthropic-work]: Saffron Huang et al., ["How AI is transforming work at Anthropic"](https://www.anthropic.com/research/how-ai-is-transforming-work-at-anthropic), Anthropic, 2 December 2025. The finding is self-reported by Anthropic engineers and researchers in an August 2025 survey.

[^migrations]: Celal Ziftci, Stoyan Nikolov, Anna Sjövall, Bo Kim, Daniele Codecasa and Max Kim, ["Migrating Code At Scale With LLMs At Google"](https://arxiv.org/html/2504.09691v1), arXiv, 13 April 2025, table 1. The totals cover twelve months; 93,574 includes both human and model edits. See also Michael Quinn, ["Everything has a cost. Everything has a benefit."](https://msquinn.com/blog/2026/04/18/marginal-analysis/), 18 April 2026, “Monitoring, observability, and maintenance.”

[^demirer]: Mert Demirer, Leon Musolff and Liyuan Yang, ["Writing Code vs. Shipping Code: Productivity Effects Across Generations of AI Coding Tools"](https://www.nber.org/papers/w35275), NBER Working Paper 35275, May 2026, revised September 2026. The 240% estimate is the cumulative effect at the autonomous-agent stage in a matched study of GitHub developers; releases are not a measure of use.

[^dora]: DORA, ["State of AI-assisted Software Development 2025"](https://services.google.com/fh/files/misc/2025_state_of_ai_assisted_software_development.pdf), Google Cloud, 2025. The report found higher delivery throughput alongside greater instability with AI adoption.

[^fortune]: Beatrice Nolan, ["Top engineers at Anthropic, OpenAI say AI now writes 100% of their code"](https://fortune.com/2026/01/29/100-percent-of-code-at-anthropic-and-openai-is-now-ai-written-boris-cherny-roon/), *Fortune*, 29 January 2026. In the article an Anthropic spokesperson gives a company-wide figure of 70% to 90%; the 90% figure for Claude Code follows without attribution and is not an independent measurement.

[^google-ci]: Rachel Tannenbaum, ["Continuous Integration"](https://abseil.io/resources/swe-book/html/ch23.html), in *Software Engineering at Google*, O'Reilly, 2020. Which checks run on each proposed change depends on their scope, reliability and cost.

[^anthropic-agents]: Erik Schluntz and Barry Zhang, ["Building effective agents"](https://www.anthropic.com/engineering/building-effective-agents), Anthropic, 19 December 2024, coding-agents appendix.

[^oddlots]: Noah Brier, interviewed by Tracy Alloway and Joe Weisenthal, ["Why the Tech World Is Going Crazy for Claude Code"](https://omny.fm/shows/odd-lots/why-the-tech-world-is-going-crazy-for-claude-code), Bloomberg's *Odd Lots*, January 2026.

[^totw]: Abseil, ["C++ Tips of the Week"](https://abseil.io/tips/), introduction, accessed 20 November 2026. The tips were first written for Google engineers and later published externally.

[^autonomy]: Miles McCain et al., ["Measuring AI agent autonomy in practice"](https://www.anthropic.com/research/measuring-agent-autonomy), Anthropic, 18 February 2026. The figures cover tool calls on Anthropic's public application programming interface, not the agent market as a whole.


[^cowork]: Anthropic, ["Cowork research preview"](https://claude.com/blog/cowork-research-preview), Anthropic, accessed 30 November 2026.
[^codex-work]: Drew Johnston, David Holtz, Alex Martin Richmond, Christopher Ong, Prasanna Tambe and Aaron Chatterji, ["The Shift to Agentic AI: Evidence from Codex"](https://openai.com/index/how-agents-are-transforming-work/), OpenAI, June 2026. Based on OpenAI's own usage data; the finding is about use, not productivity.

[^notion-shape]: Notion Labs, [*A New Shape for Work*](https://www.notion.com/a-new-shape-for-work), field guide, version 1.0, 2026, sections 2.1 and 4.1, accessed 21 November 2026. A vendor's guide; it recommends Notion as the shared store but says the approach does not depend on any one product.

[^asop56]: Actuarial Standards Board, ["Actuarial Standard of Practice No. 56: Modeling"](https://www.actuarialstandardsboard.org/wp-content/uploads/2020/01/asop056_195-1.pdf), effective October 2020, sections 3.6.1 to 3.6.3.

[^legal-tools]: Varun Magesh, Faiz Surani, Matthew Dahl, Mirac Suzgun, Christopher D. Manning and Daniel E. Ho, ["Hallucination-Free? Assessing the Reliability of Leading AI Legal Research Tools"](https://doi.org/10.1111/jels.12413), *Journal of Empirical Legal Studies* 22(2), 2025. The rates apply to the tools and questions in the study, not to every legal query.

[^npj]: Elham Asgari et al., ["A framework to assess clinical safety and hallucination rates of LLMs for medical text summarisation"](https://www.nature.com/articles/s41746-025-01670-7), *npj Digital Medicine* 8:274, May 2025. The doctors annotated sentences for an evaluation framework, not to certify an automated clinical checker for deployment.

[^hales]: Thomas Hales, ["What mathematicians should know about the Lean theorem prover"](https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/), guest post on Terence Tao's blog, 9 October 2026. A proof depends on how the statement was formalized and on the reliability of the checker.

[^catala]: Denis Merigoux, Nicolas Chataing and Jonathan Protzenko, ["Catala: A Programming Language for the Law"](https://doi.org/10.1145/3473582), *Proceedings of the ACM on Programming Languages* 5 (ICFP), August 2021.

[^cnaf]: Catala project, ["Catala"](https://catala-lang.org/), adoption notes, accessed 20 November 2026. The project records the French national family benefits fund's 2026 commitment, not a completed rollout.

[^calibration]: Sean Talts, Michael Betancourt, Daniel Simpson, Aki Vehtari and Andrew Gelman, ["Validating Bayesian Inference Algorithms with Simulation-Based Calibration"](https://arxiv.org/abs/1804.06788), arXiv, 2018, revised 2020. An example of checking a statistical algorithm with simulated data, not of checking if a model fits the real world.

[^mollick]: Ethan Mollick, ["Management as AI superpower"](https://www.oneusefulthing.org/p/management-as-ai-superpower), *One Useful Thing*, 27 January 2026. The classroom comparison is Mollick's observation, not a controlled experiment.

[^apprenticeship]: Allan Collins, John Seely Brown and Ann Holum, ["Cognitive Apprenticeship: Making Thinking Visible"](https://www.psy.lmu.de/isls-naples/intro/all-webinars/collins/cognitive-apprenticeship.pdf), *American Educator*, Winter 1991. They wrote about schools; applying it to code review is mine.
