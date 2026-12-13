# The future is management

Every professional I know keeps a mental list of work they never quite get to: the report that pulls five scattered sources into one clear argument, the analysis worth testing properly or the written guide that would stop colleagues asking the same question every month. None of it is beyond your skill; there just aren't enough hours of focused attention in the week, so you triage and leave good work on the floor.

AI agents change that calculation because they can work in parallel in ways you can't. Several agents can work on different parts of one task while others move separate projects forward. Given the relevant files and tools, they can prepare work you can inspect, question and send back for revision. Your ability to direct that work becomes more important: choosing worthwhile assignments, supplying their context and judging the results. Those are management responsibilities, even when nobody has a management title. Andy Grove, who ran Intel, called one line the most important sentence in his book on management: "The output of a manager is the output of the organizational units under his supervision or influence."[^grove] Direct agents well, and your output grows the same way.

These technologies have transformed software engineering, offering a preview of the future of knowledge work. At Delphos Labs, I'm the Head of Engineering, which makes me a manager, a data scientist and a software engineer at once. Wearing several hats is normal at a startup like mine, and it's normal in heavily agentic work too: each day I manage several parallel streams of work, with agents doing much of the coding while I scope assignments and review results.

While software engineering continues to evolve, other fields will soon see a similar transformation. I expect the work itself to be reorganized, not simply handed a chatbot: an accountant's assignments, working documents and collaboration can all be rebuilt around agents. This will make all of these fields much more like software engineering is today. To adapt Marc Andreessen's old refrain, software *engineering* is eating the world of work.[^andreessen]

But this isn't primarily a book for software engineers; plenty of those books already exist. This one is for data scientists, writers, financial professionals, accountants, lawyers, consultants and other knowledge workers starting to see the possibilities. The pace can be intimidating, and being asked to work like a software engineer may be unappealing. Still, there's an enormous benefit waiting for you on the other side of this transition. You shouldn't have to adopt an industry's identity to use its ideas. Directing agents can make you more ambitious about the projects you undertake and the value you contribute, and it gives you room to rethink how you work.

## The design document in three days

What agents make possible helps explain software engineering's eagerness to adopt them. Let's start, though, with an example that doesn't require you to read a line of code: drafting a design document.

A design document is the plan a team reviews before it builds anything. At Google, I had grown into what you might call a "doc-writing engineer": the more senior I got, the less code I wrote and the more of my week went to writing plans and getting people aligned. A document of real scope would normally take two or three weeks of drafts, discussions and revisions. In January 2026, I produced one of more than a hundred pages in about three days, and the result met the quality bar I needed.[^design-doc] I described it afterward as a high point of my career.

AI wrote the drafts, and I ran the work. I didn't compose most of the sentences, but every decision in that document had my name on it: what it argued, what our team committed to build and whether the plan held together when colleagues pushed on it.

We'll explore this process throughout the book. The document brought together existing software, meeting discussions and earlier decisions, while agreeing with a slide deck and an implementation plan. I supplied sources as we needed them, and we worked within subsections I could inspect. Recognizing where the argument went wrong and keeping the materials consistent became the center of my job. I was deeply involved, just spending that involvement differently.

That project pulled together both halves of my career. Before Delphos Labs, I spent nearly nine years at Google working on AI, internal systems and data quality. My later work focused on obtaining and evaluating data for AI products, leading a data science team that consulted across Gemini, Cloud and Assistant.[^bio] Before that, I studied statistics, worked as a statistician at State Farm and worked in education and international development in Kazakhstan. I've often helped people bridge the gap between software engineering practices and their own fields, and I know what it feels like to be handed an engineer's tools for a job that isn't engineering.

## This is an AI-written book

The book you're reading is being written with AI, a process I've grown ever more comfortable with. Almost everything I've published since 2025 has had some form of AI support. My blog, [msquinn.com/blog](https://www.msquinn.com/blog/), has become a testing ground for both the ideas here and the process of developing them. I'm proud of what I've learned, and I think it has made me a better writer.

An agent works from my published writing, research notes and chapter plans, with guidance about voice, evidence and the intended reader. It drafts sections for us to discuss; I challenge the argument, ask it to investigate and sometimes realize I meant something different. What I value most is how tight that feedback loop becomes. A half-formed objection goes into a comment, and the next draft arrives while I'm still thinking about the problem. Revision can change the question as well as the answer.

Not everyone thinks this is a good way to write. The writer Erich Grunewald argues that composing prose is itself how you discover what you think, so delegating the drafting can remove something important even when you edit afterward.[^grunewald] I take that objection seriously. The writing chapter makes the case for drafting as a collaboration, and shows what it asks of the editor.

That partnership doesn't transfer responsibility. The experiences are mine, the arguments are mine to accept or reject and I remain responsible for the result. Don't expect a lower standard because an agent helped produce the words. This book is a live example of the working method it teaches; if a page falls flat, the editor failed, not the model.

## Room to do more

Management has acquired a bad reputation among people who love doing their work. Moving into leadership can feel like trading an activity you mastered for meetings and unfamiliar responsibilities. Linda Hill of Harvard Business School describes the transition as demanding even for gifted performers.[^management] Managing agents, though, makes the opportunity unusually personal: you're expanding your own ability to create.

Music producer Rick Rubin's *The Way of Code* celebrates that opening for creativity, with artifacts readers can modify using AI.[^rubin] Yet building something you couldn't previously make presents a new question: how do you know whether it's good? Software engineering's answer, its standards of testing and review, is what makes that creative freedom useful for work other people must rely on, and Chapter 2 shows how it works.

The central skills are delegation, task design and review. By task design, I mean turning an intention into an assignment someone can complete: choosing its scope, dividing work that's too large and deciding what finished means. Review includes deciding which checks can run automatically, when a result needs serious criticism and when an agent should stop and ask you. It can't mean inserting another approval into every small step; that would consume the attention you hoped to free.

Your professional experience helps you recognize a missing exception or an irrelevant answer, though approval alone isn't enough. In one Anthropic experiment, experts' decisions shifted toward preferences secretly assigned to their agents.[^judgment] That risk applies to my own drafting too. It comes from not paying attention; knowing the pull exists, and making a practice of resisting it, keeps my own decisions in front. We need the work to expose important choices while they can still be discussed, not merely offer polished results for our assent.

## Why I am writing this

I'm writing partly because I want to get better at this, including beyond software. A book gives me a reason to study other people's methods and learn how their professions work. At Google, new employees are called Nooglers; I remember discovering how much I had to learn about unfamiliar systems. Learning how to get up to speed remained useful long after particular lessons became obsolete. AI keeps putting me back in that position, and I find it invigorating.

I also believe in what this unlocks for knowledge workers like you. At our startup, we're constantly surprised by the pleasure of simply being able to create: turning an idea into something we can use, discuss and improve. AI adoption can and should have a hugely positive impact far beyond technology companies, and more people deserve that room to explore and grow.

## Learning the new job

What carries over from software is a set of habits, not a toolkit, and the standards must fit each profession. Building better feedback for knowledge work is one of this book's central challenges.

The book runs in four parts, and each one leans on the last. Part I covers the core concepts: what an agent is, why software engineering changed first and how to set up the tools you'll use. It ends with your first piece of delegated work.

Part II turns to agentic workflows. It names the loop under almost all knowledge work and runs it on two client deliverables: a proposal deck and the written proposal that follows it. Then it takes the two ends of the loop that matter most: giving the agent what it needs to know, written down once so it can be reused, and checking what comes back, including with agents that review one another's work.

Part III takes the loop further, from many agents running at once to reshaping your own tools and whole organizations working this way. Part IV applies it all to professional case studies, where I'll distinguish proposed approaches from completed engagements, and closes with a different type of agent.

You can try the work as you read. Wherever a chapter runs an example, the sample files are in the book's [GitHub repository](https://github.com/michaelquinn32/ai-for-knowledge-work), ready to download and run with your own agent.

My aim is for you to leave with a way to put agents to work on something you care about, improve the arrangement through experience and take on more when you're ready. Let's get started.

[^design-doc]: Michael Quinn, ["The Knowledge Stack: Claude Cowork and the Future of AI Work"](https://www.msquinn.com/blog/2026/01/17/knowledge-stack/), 17 January 2026. The timing and quality assessment are my account of this project, not a controlled productivity comparison.

[^grunewald]: Erich Grunewald, ["Why You Should Almost Never Use AI to Write Anything Substantive"](https://www.erichgrunewald.com/posts/why-i-think-you-should-almost-never-use-ai-to-write-anything-substantive/), 6 August 2026.

[^judgment]: Amaç Herdağdelen, Hailey Joren and Alex Tamkin, ["How AI agents shape experts' judgment calls"](https://www.anthropic.com/research/agents-judgment-calls), 27 October 2026. The experiment used one task and deliberately strengthened the agents' preferences; it does not establish a general rate of deferral in ordinary work.

[^bio]: Michael Quinn, ["Why me?"](https://www.msquinn.com/about-me/).

[^andreessen]: Marc Andreessen, ["Why Software Is Eating the World"](https://a16z.com/why-software-is-eating-the-world/), 20 August 2011. The extension to software engineering and knowledge work is my adaptation.

[^management]: Linda A. Hill, ["Becoming the Boss"](https://hbr.org/2007/01/becoming-the-boss), *Harvard Business Review*, January 2007.

[^rubin]: Rick Rubin, [*The Way of Code*](https://www.thewayofcode.com/), official project description: "The Timeless Art of Vibe Coding," with artifacts that can be creatively modified using AI.

[^grove]: Andrew S. Grove, *High Output Management* (Random House, 1983), xii.
