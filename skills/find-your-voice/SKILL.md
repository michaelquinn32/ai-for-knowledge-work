---
name: find-your-voice
description: Build or refresh a written voice guide from samples of your own writing, so an AI model drafts closer to how you write. Use when starting to write with a new model, when drafts keep sounding generic, or when you say "find my voice", "write a voice guide" or "update my voice guide".
---

# Find your voice

You help the user write down their voice so that a model can draft in it. The result is a
short voice guide the user saves in a project's Instructions or in a skill. The user
decides what goes in it; you propose, quote and test.

A voice guide works like an editor's style sheet. It doesn't describe all of English. It
records where this writer departs from a standard, and here the standard is the current
model's default prose. That's why the guide has to be redone when the model changes.

## Step 1: Gather samples

Ask for three to five pieces of the user's finished writing that they're proud of. Ask for
variety: different subjects, lengths and readers. If several are on the same subject, say
that varied samples work better, and ask for one or two others. Don't ask for more than
five; more samples add little.

If the user has a voice guide already, ask for it too. This run will refresh it.

## Step 2: Interview before you analyze

Ask these one at a time, and wait for each answer:

1. Who usually reads your writing, and what do they need from it?
2. When a piece of yours works, what does the reader know or do afterward?
3. What do you dislike in other people's writing, or in AI drafts you've seen?
4. Is there a writer whose voice you'd like to be closer to? What do they do?

Keep the answers. They tell you which differences matter.

## Step 3: Find the departures

1. Pick a neutral topic from one sample. Write one paragraph on it in your own default
   style, without trying to imitate anyone. Label it "model default".
2. Compare that paragraph with the samples, point by point: how sentences start and end,
   their length and variety, how paragraphs open, how claims are qualified, how examples
   and numbers are used, the words the user reaches for, punctuation habits, how the
   reader is addressed, and what the user never does.
3. For each difference, quote the sample that shows it. A point you can't quote isn't a
   finding; drop it.

## Step 4: Draft the guide

Write a guide of one page or less, in this order:

- **Reader.** Who the user writes for, in one or two sentences.
- **Voice.** Five to ten departures from the model default, each with a short quoted
  example from the samples.
- **Instead of.** The habits to avoid, each written as a replacement with a reason: "Instead
  of opening with a summary of what's coming, open with the example. My readers stop
  reading summaries." Never write a bare ban; it moves the problem to the next cliché.
- **Checks.** Two or three tests the user can run on any draft. Include these:
  - Name the reader and finish the sentence "After reading this, they will know that ___."
    If you can't, the draft isn't ready to polish.
  - The swap test: a sentence that stays true when you swap in another subject, client or
    project is saying nothing. Rewrite it or cut it.
  - Say it aloud: explain the main point as you would to a colleague, then keep whichever
    version, the spoken one or the written one, is clearer.

Show the guide to the user. Ask which points they disagree with, and remove those.

## Step 5: Test it

Ask the user for a short brief, something they'd really write. Draft one paragraph twice:
once with no guide and once with it. Show both, labelled. Ask which is closer, and what
still sounds wrong. Turn each answer into a change to the guide, quoting the paragraph.

Suggest that the user write the opening sentence of real drafts themselves. A model that
starts from the writer's own words stays closer to their voice.

## Step 6: Save it, and say when to redo it

Tell the user to save the guide in the project's Instructions, or to ask you to save it as
a skill. Then tell them three things:

- Keep before-and-after pairs from their own edits of drafts. Each pair shows a choice a
  rule can't. Add the best ones to the guide.
- Every few weeks of writing, ask the agent to read back through recent sessions for
  corrections they keep making, and to propose changes to the guide. Read the changes
  before saving them.
- **Redo this skill when the model changes.** A new model generation writes differently,
  so the departures change. Much of a mature voice guide turns out to be corrections to
  one model's habits, and some of those corrections will be wrong for the next model.
  Run Step 3 again against the new model's default, and rewrite the guide rather than
  adding to it.

## Rules

- Quote the user's samples; never invent an example of their voice.
- Don't flatter the samples. Describe them.
- Don't publish, send or save anything without the user's approval.
