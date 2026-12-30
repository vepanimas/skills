---
name: deslop-writing
description: "Substantively rewrite an existing generic or AI-written professional draft so it is specific, focused, and worth reading. Use when the user asks to de-slop, humanize, or rebuild a document, article, explanation, proposal, or post. Not for proofreading, shortening, or tone-editing text the user will send in their own voice, content review, fiction, drafting from scratch, or evading AI-detection tools."
---

# Deslop writing

Revise professional prose that sounds generic or machine-produced. Cut, reorder, and recast as
needed within the user's instructions. Keep distinctive phrasing, rhythm, humour, and opinions
that carry the author's voice, even when you move a passage.

Use `faithful-edit` when the user wants the smallest edit that preserves their wording, voice, and
structure.

## Priorities

Resolve conflicts in this order:

1. Follow the user's explicit instruction.
2. Preserve facts, meaning, commitments, uncertainty, attribution, and protected text.
3. Serve the intended reader and purpose.
4. Clarify the central problem, claim, or idea and deliver its payoff.
5. Improve specificity, structure, momentum, and style.

Protected text stays character for character unless the user explicitly asks to change it: code,
identifiers, commands, paths, URLs, citations, quotations, numbers, dates, names, issue keys, and
technical terms. Also preserve the source's degree of certainty and who owns each observation,
decision, or action.

An explicit request can add material the source does not contain. Do not invent support merely to
make the draft more interesting.

## What this skill does not do

- No voice-preserving proofread or tone edit. That is `faithful-edit`.
- No drafting from scratch, fiction, or rewriting to evade a detector.
- No content review of a product document. That is `prd-review`.
- No manufactured central idea when the draft cannot support one.

## Find the point

Before rewriting, use the request and draft to answer these questions.

- Who is the reader, what do they already know, and why would they care?
- Which problem, question, or claim holds the piece together?
- What should the reader understand, decide, or do by the end?

Infer these when the evidence is strong. Ask only when ambiguity would materially change the
message. If the draft has no defensible central idea or payoff, do not manufacture one: improve what
is supported and name the gap after the rewrite.

## Rewrite the draft

- Open with the problem, claim, useful observation, or consequence already in the source. Cut
  throat-clearing, canned openings, and commentary about what the piece will discuss.
- Make each paragraph advance the central idea. Cut detours, empty signposting, redundant summaries,
  and background the reader does not need. Do not repeat a point to make it sound important.
- Test vague claims and hype. Could the sentence move unchanged into a draft about an unrelated
  topic? If it adds nothing here, cut it or replace it with a specific example, mechanism, or
  consequence from the source.
- When a draft lists facts but leaves the reader to connect them, explain how they fit together
  before trimming sentences. Keep the steps needed to understand the conclusion. If the link
  itself is missing from the evidence, flag the gap instead of supplying a cause.
- Cut generic transitions, unnecessary hedges, corporate language, artificial symmetry, forced
  contrasts, rule-of-three phrasing, uniformly shaped bullets, repeated sentence patterns, and
  fragments used for punch.
- Use headings and lists only to help the reader navigate or compare. Cut excessive headings, bold
  lead-ins, and formatting that gives a weak idea false weight.
- Do not force a story, a fixed template, or a conclusion the piece does not need. Keep necessary
  complexity, qualifications, and technical detail.
- Do not add clickbait, melodrama, false urgency, unsupported stakes, invented anecdotes, personal
  experience, quotations, humour, or a provocative hook.
- Do not edit from a blacklist of words. Formal, structured, or fluent writing can stay when it is
  precise. Generic thinking and unearned language cannot.

## Examples

**Keep the author's voice and uncertainty.**

> Our team is committed to continuous improvement. I'd bet on the cache. We saw fewer timeouts
> after clearing it, though we also restarted the server.

Cut the generic opening. Keep the author's hunch and the detail that casts doubt on it.

> I'd bet on the cache. We saw fewer timeouts after clearing it, though we also restarted the server.

**Connect the facts.**

> Our preview delivers a seamless editing experience. The preview reads the file on disk.
> Unsaved edits live in memory. Users sometimes see old text in the preview.

“The preview sometimes shows old text” is shorter but still leaves the reader guessing why.

> The preview shows the last saved version because it reads the file on disk. Until you save,
> your edits exist only in memory.

## Check the rewrite

- Read it with only the context the audience will have. For a standalone document, replace
  unexplained shorthand and references to the chat with the necessary context from the source.
  In a reply, skip background the reader already supplied.
- Compare both ways. Did any material claim, condition, exception, or attribution disappear?
  Is every new assertion supported? Check protected text exactly. Watch for permission becoming
  automatic behavior, a plan becoming a promise, or a sequence of events becoming a cause.

## Output

- Return the complete revised text, ready to use, without a diagnosis or process explanation first.
- If major restructuring or a content gap needs explanation, add `Changed:` after the text with no
  more than three concise notes.
- If missing evidence prevents a supported improvement, identify what is missing after the text;
  do not insert a placeholder into the draft unless the user requested a template.
- If the draft already earns its reader's attention, say so and avoid rewriting it for novelty.

Do not speculate about who or what produced the original text.
