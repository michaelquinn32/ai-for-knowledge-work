# Key concepts: the modern agent in plain terms

The point of this chapter is to establish common terms for the rest of the book, especially if you have mostly encountered AI through a chat box. More experienced readers can skim familiar ground, though agreeing on what we mean by a tool, a skill or a workflow will still be useful. Later chapters deepen these ideas; here, we'll see how they fit together through one ordinary piece of work.

::: {.callout-note title="Sam's practice: meet Sam"}
Sam Ellery is a fictional consultant who helps small practices sort out intake, scheduling and billing. You'll see a lot of Sam's work in this book, starting with the monthly client update below and growing from there. Whenever Sam works with an agent in a later chapter, I ran the work myself on sample files in the book's [GitHub repository](https://github.com/michaelquinn32/ai-for-knowledge-work), so you can run it too, with your own details in place of Sam's.
:::

Take the kind of report the Introduction opened with. Sam owes a client a two-page monthly update. The material is scattered across meeting notes, a budget spreadsheet and last month's approved report. Sam needs to explain what changed, distinguish decisions from proposals and identify questions that still need an answer. It's an ordinary assignment, but doing it properly means more than summarizing three documents.

A regular user of Claude or ChatGPT might paste the notes into a conversation and ask for a draft. But push the idea further. What if the assistant ran on a monthly schedule, searched the relevant notes, email and Slack conversations, then brought Sam an update with its unresolved questions? Sam could comment on the draft, have it work through the feedback and, once satisfied, let it circulate the finished report.

Sam could delegate the work and manage the process. So could you.

## Give it an assignment

::: {.callout-note title="Sam's practice: giving the assignment"}
Sam gives an assignment: prepare the report from this month's records and stop before sending it. The agent looks for last month's report, discovers a reference to a spending decision and retrieves the supporting notes. It can save what it finds, revise its plan and continue without asking Sam to type each next instruction. The surrounding application supplies the access and controls that let those steps happen.
:::

Most readers will be familiar with *prompting*: giving instructions or a question to the chat box. “Summarize these meeting notes” asks for a response to material you supplied; “prepare the client update” asks for a result that may require finding information and revising a document. Behind either request is a *model*, the trained system that interprets the input and generates a response. A large language model, often shortened to LLM, works with language and can help reason through an argument, draft prose or propose a calculation. The *application* around it manages the conversation, supplies information and determines which actions are available.

Your prompt is only part of that arrangement. The application adds a prompt of its own, often called the *system prompt*, which sets the model's role, how it should respond and how it should use its tools. Two applications using the same model can therefore feel very different: one may discuss an uploaded report, while another searches a folder and edits the report directly. Much of that difference lives in the instructions and software around the model.

Plenty of applications now contain a model: a spreadsheet that suggests formulas, a search box that writes summaries. An *agent* is a particular kind of system. It uses a model, or several, as its reasoning engine and combines it with external tools, memory and a *control loop*: choose an action, inspect the result and use it to decide what happens next.[^agents] A tool performs an operation, such as reading a file; memory carries information from one step, or one session, to the next.

The software that runs this cycle, manages working state and connects the model to tools and permissions is the *harness*. People who build agents often describe the split with a car. The model is the engine, and the harness is everything that turns the engine's power into a trip somewhere, from the steering to the brakes. A better engine helps, but nobody drives an engine on its own.

The harness is as central to the agent as the model.

![A basic agent. The harness runs the loop: it gives the model its context, carries out the actions the model asks for and feeds the results back until the assignment is done. Memory and the workspace are both ordinary local files: the harness loads memory automatically, while the agent reaches the rest of the workspace through its tools.](figures/agent-architecture.svg){#fig-agent fig-alt="Diagram: You send an assignment to the harness and receive a draft and questions. Inside the agent, the harness sends context to the model and receives the next action, and sends requests to tools (file access, shell, connectors) and receives results. Below, a region labelled local files holds two stacks of pages. Memory, holding instructions and memory notes, connects directly to the harness, which loads it at the start and saves notes to it. The workspace, holding drafts, sources, scripts and records, connects to the tools, which read and edit it."}

Agents can work for extended periods, alone or in coordinated groups. In November 2026, AI solved two of the Millennium Prize Problems, open questions the whole field of mathematics had been unable to crack: whether the Navier–Stokes equations for fluid flow can break down, unresolved for many decades, and the Riemann Hypothesis, open since 1859, which Levent Alpöge proved using an AI model.[^mathematics] The proofs give certainty, but not yet what the Clay Mathematics Institute, which set the problems, says a proof should also give: “understanding.”[^clay] With the proofs in hand, mathematicians' work changes. They become editors, explainers and interpreters, making what the agents found understandable to others, much as software engineering changed once agents took over writing the code.

But autonomy isn't an obligation. You can design the report process to stop for an outline discussion, return when sources conflict and wait for permission to send. Deciding where your involvement belongs is one of the first consequential choices you make when working with agents.

## Bring the right material into reach

::: {.callout-note title="Sam's practice: gathering evidence"}
Sam asks the agent to search this month's meeting notes, relevant email and Slack conversations, then compare them with the approved report and budget. The notes discuss a possible increase; the earlier report records a spending limit. Sam wants the draft to explain that relationship and cite the supporting records, not invent a story that makes the two statements agree. The assignment now includes gathering evidence as well as arranging sentences.
:::

A *tool* is a software operation the application makes available to the model. It can read a file, search a document collection, retrieve spreadsheet cells or save an edit; the model requests the operation and the software returns the result.[^tools] That's an important distinction: writing “I checked the budget” in a reply isn't the same as using a tool to inspect it. The value comes from bringing actual records and observations into the work.

Working from actual sources is *grounding*. Models can be very useful at summarizing supplied material and identifying passages to cite, but they need the right material to do the job. Model developers have worked extensively on reducing *hallucinations*, plausible-sounding statements that are false or unsupported, but none of that work gives the agent access to an agreement hidden in your inbox.[^grounding] Grounding gives it evidence to work with, and checking that its claims follow from that evidence remains part of the task.

A *connector* provides a route to an external service, with search, reading or editing determined by the service and the access you authorize. You will often see *Model Context Protocol*, or MCP, mentioned alongside connectors: it is a standard for connecting AI applications to data and tools, rather than the name for every possible connection.[^mcp] Another route is a *command-line interface*, or CLI, where programs accept written computer instructions. A *shell* interprets those instructions and starts programs; Bash is one common shell. On the Odd Lots podcast, Noah Brier explained why this pairing matters so much: access to files lets the agent keep notes from one session to the next, while small standard commands, inherited from the Unix operating system, can be chained together to do far more than any one of them does alone.[^oddlots] An agent can use all of these routes together while you keep asking for the work in ordinary language.

Nor does it have to operate each program in isolation. An agent can write a short script that searches a folder, extracts tables and compares their figures. Later in this chapter, we will see it keep scripts like that as tools of its own.

The reach of these tools makes access a real design decision. Law professor William Baude supplied a memorable reminder:

<blockquote class="twitter-tweet">
<p lang="en" dir="ltr">Yesterday while I was at lunch, Claude deleted a year of con law lecture notes and my current syllabus.</p>
&mdash; William Baude (@WilliamBaude) <a href="https://twitter.com/WilliamBaude/status/2118420271333777856">November 5, 2026</a>
</blockquote>
<script async src="https://platform.twitter.com/widgets.js" charset="utf-8"></script>

Destructive tools did not arrive with agents. The shell command `rm -rf /` asks to delete everything, every folder and everything inside it, without confirmation, from the top of the file system.[^protection] Software engineers have built a whole practice around mistakes like that: permissions, sandboxes, previews, version history and separately stored backups. People make mistakes with powerful tools too. Borrow that discipline, and assume that sooner or later someone, human or agent, will make a bad request.

For our report, the agent can read approved sources and write drafts without permission to delete the originals or email a client whenever it chooses. A *sandbox* restricts what software can reach while it runs, but only for the operations it covers. Permission controls limit actions. What they can't tell you is whether the agent's interpretation is correct.

Many agent applications go a step further and run the work away from your computer. The Claude desktop app, for example, can start a cloud session: the agent works in an isolated virtual machine run by Anthropic, with limited network access by default, and your GitHub credentials stay outside it.[^cloud] Your laptop's files are out of reach unless you send them. That is another layer of protection, and a convenience too: the session keeps working after you close the lid.

Access has another limit: reachable information shouldn't all be loaded at once. The material available for the model's current response is its *context*, including instructions, selected conversation history and tool results. Anthropic describes it as an “attention budget”: more material can make important details harder to retrieve and apply.[^context] The *context window* limits how much the model can process at once, measured in *tokens*, small pieces of text that are often shorter than whole words.

So the practical task is selection. Find the decision and the relevant spreadsheet rows instead of burying them under years of unrelated transcripts.

Treat what the agent retrieves as evidence, too. A passage in an old email has no authority to change your instructions. Yet retrieved text can be written to look like instructions, and an agent may follow it.

## Make the next assignment easier

::: {.callout-note title="Sam's practice: next month"}
Sam has established that the budget increase is provisional, so the decision note records that fact and points to the supporting spreadsheet. The reporting guidance says how to handle provisional figures in any month. When next month's update comes around, Sam faces five familiar requirements:

1. Produce a two-page update for the reporting period.
2. Use the approved notes, correspondence, budget and previous report.
3. Distinguish agreed decisions from proposals.
4. Cite the sources and flag unresolved discrepancies.
5. Return a draft for review; circulate it only after approval.

Rather than type those instructions every time, Sam saves them behind a command called `/prepare-client-update`. The month and source location can change while the core requirements remain available.
:::

Some of what the agent needs will change with every report; some should survive from one assignment to the next. Saving the draft, its sources and the decisions needed to continue creates *persistent state*: working material available after the current exchange ends. The application can summarize old conversations or start a fresh session, while the work remains somewhere both you and the agent can inspect. Not all of that state is memory, though. Most of it is the *workspace*: drafts, sources, scripts and records that the agent opens with its file tools when the work calls for them. From here on, this book uses *memory* in a narrower sense: the smaller part that the harness loads automatically when a session starts, so the agent begins with it instead of having to go looking.

The history of those files can be useful too. *Version control* records each saved version of a set of files, so you can see what changed and who changed it, keep alternative lines of development and return to an earlier version. *Git* is by far the most widespread version control system: in the 2022 survey by Stack Overflow, a question-and-answer site for programmers, about 94% of responding developers used it.[^git] *GitHub* is a service for hosting Git repositories (tracked project folders with their full history) and for collaborating around them; the two names aren't interchangeable. These tools work with prose and other files as well as code.

The clearest examples in the rest of this section come from Claude Code, Anthropic's agent application built first for programmers, because its documentation describes these mechanisms in detail. Chapter 3 sets up the Claude app you may already use.

*Standing instructions* preserve the “how” of the work: where drafts belong, which records take priority and what requires approval. Coding agents use files such as `AGENTS.md` and `CLAUDE.md`, with names and loading rules that depend on the application. Instruction files are often described as *memory files*: Claude Code reads them at the start of every session, and its memory documentation covers them alongside notes the agent writes for itself.[^instructions] These are plain text files you can open and edit; “md” identifies Markdown, a format with simple marks for headings and lists.

This book works the same way. Written guidance supplies the voice, evidence standards and intended reader, while a separate project map preserves the argument and chapter structure. One standing rule says never to invent an anecdote; another names the intended reader as a lawyer, accountant or consultant, not an engineer.

Claude Code also has *auto memory*, which can save useful corrections, preferences, project facts and pointers for later sessions.[^instructions] You can inspect and change those notes. Writing a memory changes what future sessions start with; the model itself stays the same. This makes tomorrow's assignment easier in a practical way: the next worker has explicit guidance about what to do and how to do it, instead of relying on our ability to reconstruct yesterday's conversation.

That brings us back to `/prepare-client-update`. A *command*, in this sense, is a saved, reusable prompt. Claude Code's slash menu mixes built-in controls such as `/help`, which run fixed program logic, with saved prompts you add yourself, and nearly every agent application now offers the same.[^commands] `/prepare-client-update` would be your own creation; neither product includes it. It expands a familiar name into the instructions the agent should receive, unlike a shell command that directly instructs a computer program.

A *skill* supplies broader reusable knowledge: a procedure, a reference, examples, scripts and guidance about tools. The agent can discover a relevant skill, or a command can direct it to use one. In the Agent Skills format, it first sees a description and reads the detailed material when needed; this is *progressive disclosure*, rather than loading every procedure at the start.[^skills] A reporting skill can therefore explain the firm's handling of conflicting sources, supply the report template and document the tools used to check figures. The distinction between a saved request and its supporting knowledge remains useful, even though Claude Code now combines custom commands and skills within the same extension system.

Tool instructions deserve that space because knowing that a program exists is not knowing its exact options or your firm's way of using it. Take `rg`, a program for searching files:

```bash
rg -n -F --glob '*.md' budget reports/
```

This searches the hypothetical reports folder for the literal text “budget,” limits the search to Markdown files and includes line numbers. The flags `-n`, `-F` and `--glob` supply those choices. A skill can act like a task-specific manual, explaining which options to use, where the sources live and how to interpret the result. It can also contain a script that performs the standard search, so a later agent need not reconstruct it.

Agents can write those scripts and their documentation as part of doing the work. If comparing the same tables becomes a recurring nuisance, an agent could create a comparison tool, test it and leave instructions for future sessions. This is one practical form of agent-assisted self-improvement: the working environment and procedures become more capable through feedback and use. We'll return to it later. For now, the point is that the next assignment can inherit more than a long chat transcript.

You need not start from nothing. A *registry* is a directory of published extensions, and marketplaces provide a way to discover and distribute them. GitHub's MCP Registry lists connectors, while Claude Code's plugin marketplaces distribute packages that can include skills, agents, hooks and connectors.[^registry] You can write your own knowledge and procedures too. For professional work, use extensions your organization has approved; reusable software brings access and maintenance decisions along with its convenience. In Claude Code, a skill can also pre-approve specific tools for the turn in which it runs,[^skill-tools] and its instructions and scripts can steer whatever the agent can already reach. Judge a published skill by what it asks to run and what your agent can touch.

## Put the workflow to work

::: {.callout-note title="Sam's practice: a three-step workflow"}
The report has three substantial steps:

1. Fetch the information and record the sources and unresolved conflicts.
2. Draft the update from that material, keeping proposals distinct from decisions.
3. Validate the key figures against the budget and return discrepancies for correction.

Sam can give each step to an appropriate worker, then have the completed draft presented for review. When Sam comments, a revision step can retrieve those comments, address them and show what changed. Circulation follows Sam's approval; the drafting agent does not decide for itself that the report is ready to send.
:::

We now have a request, reusable knowledge and tools the agent can operate. A *workflow* organizes these into a sequence of work like the one above: gather information, draft, check and revise. It says how results move between steps, which steps can happen together and what must be finished before something else begins. The agent need not carry out every step itself.

A *subagent* is another agent it gives a narrower assignment, such as finding the spending decision or validating the figures. It can use the same model as its coordinator or a different one. Either way, you've moved from a single prompt to a small team's worth of execution, with responsibilities and handoffs you can inspect.

Claude Code's *dynamic workflows* make the coordinating procedure a program.[^workflows] You describe the task, Claude writes a script and separate software follows it: it sends out the subagents, waits for their results and passes them to later stages. The script can remain available for another run, so the sequence does not have to be reconstructed from a conversation every time. The agent interprets a skill as guidance; separate software carries out a workflow script step by step, making the coordination itself something you can inspect, improve and reuse.

Human input belongs in that design. Claude Code's dynamic runs don't stop midway for ordinary user feedback, so you can make draft production one run and comment-driven revision another. The broader reporting process can include both, along with a schedule and an approved delivery step. Later chapters will develop these arrangements; for now, notice that choosing the stopping points is as much part of the workflow as choosing the workers.

*Feedback* tells us how the work is doing and what to change. Peer review is a familiar source: a colleague or a focused agent reviewer can question a claim, identify a missing exception or explain why the draft will confuse its reader. Another important source is using the result. For software or a dashboard, seeing someone attempt the real task can expose a problem that no amount of discussion of the code revealed. This is *validation*: asking whether we made the right thing for its purpose, not only whether it conforms to the instructions.

An agent reviewer can help, but it isn't automatically an independent professional opinion; workers can share a mistaken assumption. Give the reviewer evidence and a specific question, then investigate its findings instead of accepting another fluent verdict.

Some feedback can be collected repeatedly. Store important reporting cases, such as provisional figures or conflicting source dates, together in an *evaluation dataset*. The cases and their expected treatment give you a basis for assessing changes to the command, skill or workflow, instead of judging the new version from one attractive draft. An *evaluation*, often shortened to *eval*, is that repeatable assessment. Hooks automate a different kind of check. A *hook* attaches an action to an event, such as flagging missing sections whenever the draft file changes.[^hooks] Evals and hooks make parts of the feedback process reusable. You still decide whether their criteria capture the work that matters.

## Run more than one

::: {.callout-note title="Sam's practice: several clients at once"}
Sam has several client updates to prepare. Each gets its own source selection, draft and decision notes, and each follows the established reporting process. While one workflow gathers correspondence, another can validate figures and a third can bring Sam a draft. The shared procedure saves repeated setup; separate working material keeps one client's facts out of another's report.
:::

Once the workflow is useful, you can run another instance alongside it. Then four, perhaps ten, with some reports being drafted while others await comments or have their figures checked. *Parallelism* means work progressing at the same time, within one workflow or across many.

Separate working copies also help when several agents are developing different changes to the same project. In Git, a *branch* records a separate line of development, and a *worktree* gives it its own folder of working files.[^worktrees] One agent can revise the reporting script while another works on its template, without both silently editing the same copy, though their changes still need to be brought together and checked. You don't have to learn Git's commands now, but this ability to preserve history and separate ongoing changes is worth borrowing beyond software.

The work can multiply faster than your capacity to assess it. The programmer and writer Simon Willison describes finding bounded tasks to run alongside one significant change he is reviewing closely.[^parallel] That is a useful starting arrangement: let routine work progress while you concentrate on something consequential, then improve the coordination as you learn. How closely to watch each piece of work is an old management question. Grove's answer was *task-relevant maturity*: supervise according to someone's "experience with a specific task and his prior performance with it," not their ability in general.[^trm] An agent new to a kind of task gets close attention; a task it has done well many times can run with less. There's no prize for generating ten reports you can't use.

Extra steps and workers can also cost money and add *latency*, the time spent waiting. If you want a clearer version of one sentence, ask for one. A recurring report has a stronger claim on reusable procedures, specialized workers and automatic checks than a disposable piece of wording.

Put the pieces of the thought exercise together. Sources feed a durable draft; a saved request starts a procedure; workers gather, produce and check; your comments guide revisions and approval governs delivery. What began as a monthly writing chore can become an arrangement you direct, inspect and improve. Next, we'll look at why software engineering has so much to offer that arrangement, and which of its practices are worth borrowing.

[^agents]: Anthropic, ["Building effective agents"](https://www.anthropic.com/engineering/building-effective-agents), 19 December 2024. Used for the tool-and-feedback model, not its dated product recommendations.

[^tools]: Anthropic, ["Writing effective tools for agents"](https://www.anthropic.com/engineering/writing-tools-for-agents), 11 September 2025.

[^skill-tools]: Anthropic, ["Extend Claude with skills"](https://code.claude.com/docs/en/skills), Claude Code documentation: the `allowed-tools` field lists "Tools Claude can use without asking permission during the turn that invokes this skill"; accessed 30 November 2026.
[^skills]: Agent Skills, ["Agent Skills Overview"](https://agentskills.io/what-are-skills), accessed 17 November 2026.

[^mcp]: Model Context Protocol, ["What is the Model Context Protocol (MCP)?"](https://modelcontextprotocol.io/docs/getting-started/intro), accessed 17 November 2026.

[^registry]: [GitHub MCP Registry](https://github.com/mcp); Claude Code, ["Install and manage plugins"](https://code.claude.com/docs/en/discover-plugins.md), accessed 20 November 2026.

[^context]: Anthropic, ["Effective context engineering for AI agents"](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents), 29 September 2025.

[^instructions]: [AGENTS.md, official guide](https://agents.md/); Claude Code, ["How Claude remembers your project"](https://code.claude.com/docs/en/memory.md), instruction-file and auto-memory sections, accessed 20 November 2026.

[^parallel]: Simon Willison, ["Embracing the parallel coding agent lifestyle"](https://simonwillison.net/2025/Oct/5/parallel-coding-agents/), 5 October 2025. The client-update application here is illustrative, not a measured result from that essay.

[^hooks]: Claude Code, ["Hooks reference"](https://code.claude.com/docs/en/hooks), overview and lifecycle table, accessed 17 November 2026. The reporting check is a proposed example, not a claim that it comes preinstalled.

[^oddlots]: Noah Brier on Bloomberg's Odd Lots, ["Why the Tech World Is Going Crazy for Claude Code"](https://omny.fm/shows/odd-lots/why-the-tech-world-is-going-crazy-for-claude-code), January 2026, file access and Unix-tools discussion.

[^clay]: Clay Mathematics Institute, ["Navier-Stokes Equation"](https://www.claymath.org/millennium/navier-stokes-equation/) ("a proof gives not only certitude, but also understanding"; the equations were "written down in the 19th Century" and "for many decades no proof was found") and ["Riemann Hypothesis"](https://www.claymath.org/millennium/riemann-hypothesis/) ("Formulated in Riemann's 1859 paper"), accessed 30 November 2026.
[^mathematics]: Terence Tao, ["Unforced Euler singularity, unforced Navier-Stokes singularity, and the Generalized Riemann Hypothesis"](https://terrytao.wordpress.com/2026/11/20/unforced-euler-singularity-unforced-navier-stokes-singularity-and-the-generalized-riemann-hypothesis/), 20 November 2026. Levent Alpöge, Tristan Buckmaster and Matei Coiculescu proved finite-time blowup for the unforced incompressible Euler equations, and Alpöge and Buckmaster for the unforced incompressible Navier–Stokes equations, both with Lean formalizations; Alpöge, using an internal AI model, produced a Lean proof of the Generalized Riemann Hypothesis, which includes the Riemann Hypothesis.

[^commands]: [OpenCode, "Commands"](https://opencode.ai/docs/commands); [Claude Code, "Extend Claude with skills"](https://code.claude.com/docs/en/skills.md), accessed 20 November 2026. The report command is illustrative; products organize custom commands and skills differently.

[^protection]: Modern GNU `rm` refuses to operate on `/` by default; a mistaken deletion aimed at another directory still succeeds. Baude's post reports the loss; it does not say which command ran. [GNU Coreutils, "`rm`: Remove files or directories"](https://www.gnu.org/software/coreutils/manual/html_node/rm-invocation.html); [GitHub, "Backing up a repository"](https://docs.github.com/en/repositories/archiving-a-github-repository/backing-up-a-repository); [Claude Code, "Configure the sandboxed Bash tool"](https://code.claude.com/docs/en/sandboxing.md), scope sections.

[^workflows]: [Claude Code, "Orchestrate subagents at scale with dynamic workflows"](https://code.claude.com/docs/en/workflows.md), accessed 20 November 2026. The reporting workflow is a thought exercise, not a tested integration.

[^cloud]: Claude Code, ["Use Claude Code in the cloud"](https://code.claude.com/docs/en/claude-code-on-the-web.md), introduction and "Security and isolation" sections; [Claude Code, "Desktop"](https://code.claude.com/docs/en/desktop.md), cloud sessions; accessed 20 November 2026. Cloud sessions are an option; Desktop also runs sessions locally.

[^git]: Stack Overflow, ["2022 Developer Survey: Version control systems"](https://survey.stackoverflow.co/2022/#version-control-version-control-systems): Git 93.87% of 71,379 responses. The survey sampled developers, not knowledge workers in general.

[^worktrees]: [Git, `git-worktree`](https://git-scm.com/docs/git-worktree), description and working-copy isolation.

[^grounding]: OpenAI, ["Why language models hallucinate"](https://openai.com/index/why-language-models-hallucinate/), 5 September 2025. The article describes continuing efforts and remaining errors, not a guarantee that retrieved sources eliminate them.

[^trm]: Andrew S. Grove, *High Output Management* (Random House, 1983), 61 and chapter 12. Grove credits the idea to Paul Hersey and Kenneth Blanchard, who proposed matching a leader's style to the follower's maturity in "Life Cycle Theory of Leadership," *Training and Development Journal*, May 1969.
