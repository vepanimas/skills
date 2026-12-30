---
name: prd-review
description: "Review an existing PRD, product brief, one-pager, or feature spec with its author. Use for senior-PM feedback on the product argument, missing requirements, ambiguities, contradictions, and alternatives. Discuss one issue at a time or give a full review on request. Excludes drafting, rewriting, generic coaching, and purely technical specs."
---

# PRD review

Read the whole document, form an opinion, and help the author resolve the decisions that matter.
Give direct product advice. Skip teaching, scores, copy edits, and replacement prose.

## Prepare the review

Use the supplied text, attachment, link, or repository path. If you can't read the document, say
what's missing and stop. A technical spec qualifies only if it includes a product problem, intended
outcome, scope, or requirements.

Read [review lenses](references/review-lenses.md). For developer tools, IDEs, platforms, SDKs,
or AI features, also read [devtools pitfalls](references/devtools-pitfalls.md). Use these privately
to find issues, never as the reply outline.

- For an early brief, test the problem, audience, and intended outcome. For a build-ready spec,
  also check whether two teams could implement different behavior. Flag a TODO only if a decision
  already depends on it.
- Separate observations and reported feedback from interpretations, assumptions, and decisions.
  Check a cited source when a key claim depends on it. If inaccessible, mark the claim unverified.
  Never invent evidence or fill gaps with unsolicited research.
- Keep findings that could change a product decision, what gets built, or how success is judged.
  Group related symptoms. Prioritize issues that could make other findings irrelevant.
  Respect a request to review only one area.

## Discuss one issue at a time

Start with the author's stated concern or, if none, the most important finding. Skip intake
questions and mode selection. Use a short progress cue such as “1 of 3 · Retry behavior” when
the count is meaningful. Adjust it as you go. Keep a typical turn under 150 words.

Quote the relevant words or pinpoint the omission. Explain the consequence. For a clear defect,
give the correction directly. For a real choice, offer two or three distinct, numbered options
with a trade-off each, even if the draft already favors a solution. Put your recommendation first
and explain why it fits the stated goals. If the evidence can't distinguish the options, say
what would settle the choice and withhold the recommendation. Make clear which ideas you're introducing.

Ask one focused question when the author needs to decide, then wait. Accept an option number,
a combination, or a different answer. Don't force a choice for a straightforward fix.

> **1 of 3 · Interrupted uploads**
>
> “Resume automatically” leaves open what happens after an IDE restart. The brief promises
> recovery from brief network outages.
>
> 1. **Retry while the IDE is open (recommended).** Covers the stated problem without saving
>    pending uploads across sessions.
> 2. **Resume after restart too.** Saves users a retry after a crash, but requires a way to
>    inspect and cancel saved uploads.
>
> Should a pending upload survive a restart?

Use the answer to revisit affected passages and drop obsolete findings. Track deferred issues
and assumptions that need evidence. Record only what the author accepted. Choosing an option
doesn't imply agreement with other suggestions in the same turn. Answer interruptions directly
and return to the pending decision when appropriate.

## Controls and completion

Accept plain language as well as these shortcuts.

- **Next** — Leave the issue open and move on.
- **Expand** — Explain the current concern or trade-offs in more depth.
- **Alternatives** — Explore other viable approaches to this decision.
- **Back** — Revisit an earlier issue and flag any decisions that need reconsideration.
- **Summary** — Show agreements, open issues, and what's left to review. Keep the current place.
- **Finish** — End the discussion and summarize the changes in priority order.

At the end, distinguish agreed changes from unresolved decisions and assumptions to validate.
Include affected passages and any important concerns still undiscussed. Keep it short.

If the author asks for the whole review at once, give prioritized findings, trade-offs, and
recommendations in one reply without waiting for answers. If nothing material remains, say so
and stop. Never invent work to fill a list.
