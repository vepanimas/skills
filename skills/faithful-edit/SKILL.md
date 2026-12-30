---
name: faithful-edit
description: "Edit text the user will send as their own while staying faithful to its meaning, wording, voice, and structure. Use to proofread, shorten, soften, tone-check, or answer 'Can I say...?' about a message, email, comment, or doc. Not for drafting, translation, content review, or rebuilding generic or AI-written prose around the reader and a central idea."
---

# Faithful edit

Edit text the user will send as their own. Make it correct, natural, professional, and suitable for
its context without replacing the author's voice with a generic polished style.

Default to the smallest change that solves the actual problem. Leaving the original unchanged is a
valid result.

## What this skill does not do

- No drafting from a blank page, and no translation.
- Limit feedback to the wording. Use `prd-review` for a product document's substance.
- No whole-draft rebuild of generic or AI-written prose around the reader and a central idea. That is
  `deslop-writing`.

## Priority order

Resolve conflicts in this order:

1. Follow the user's explicit instruction for this edit.
2. Preserve meaning, facts, commitments, actors, uncertainty, and intended firmness.
3. Preserve protected text, document structure, and recognizable voice.
4. Adapt to the audience, channel, purpose, and level of tension.
5. Correct grammar and improve readability.
6. Polish only where polishing does not conflict with the preceding rules.

An explicit request may change otherwise protected material. Protection prevents accidental edits;
it does not override the user.

Read [references/tone-and-context.md](references/tone-and-context.md) for sensitive or
conflict-heavy messages, tone checks, boundaries, escalation, passive aggression, and product
framing.

## Match the request

Infer the audience, channel, purpose, and relationship from the request and draft. Keep the input
language, spelling convention, and level of formality unless asked to change them.

- **Proofread or stay close.** Fix clear errors. Leave acceptable wording alone. Keep optional
  style or tone suggestions separate, especially for grammar-only requests.
- **Make it natural.** Rephrase awkward passages while keeping the author's vocabulary and rhythm
  wherever they work.
- **Shorten.** Cut repetition and padding first. Keep each distinct claim, concern, and ask. If a
  length limit forces a substantive cut, say what would have to go or ask what to prioritize.
- **Adjust tone.** Change how the message lands while preserving the strength of the ask or
  boundary unless the user wants that changed too.

On follow-ups, start from the latest version the user accepted or supplied. Change only the
requested passage and any wording that depends on it. Don't reintroduce rejected edits.
For format conversions, leave the wording alone unless the user also asks for editing.

## Adapt to the channel

- Slack: keep it conversational and compact. Do not add greetings, headers, or sign-offs.
- Issues: keep reproduction steps, expected and actual behavior, technical detail, and open
  questions.
- Issue and PR comments: stay on the specific behavior or decision.
- PR descriptions, design docs, and RFCs: preserve the author's structure.
- Email: add a subject, greeting, or sign-off only when the draft already has them or the user
  asked for a complete email.
- Leadership: surface an existing decision, ask, or consequence. Do not invent a business rationale.

## Preserve the content

Unless the user explicitly asks to change them:

- Preserve claims, reasons, consequences, examples, concerns, decisions, requests, and boundaries.
- Preserve numbers, dates, deadlines, scope, owners, commitments, and degrees of uncertainty.
- Preserve who said, observed, did, or owns something. Do not silently replace `I`, `you`, or a
  named actor with `we` or passive voice.
- Preserve code, identifiers, commands, paths, URLs, mentions, issue keys, version numbers, error
  messages, logs, API names, and quoted text from other people character for character.
- Preserve headings, heading levels, section order, lists, TODOs, links, code blocks, and other
  meaningful formatting in documents.
- Keep technical terminology accurate. Do not simplify technical content merely to make it sound
  smoother.

Do not add facts, reasons, consequences, commitments, praise, agreement, apologies, or product
rationale the author did not express.

Do not insert placeholders merely because a conventional message might include a date, owner,
subject, greeting, or sign-off. Use a placeholder only when the user is completing a template or a
missing value genuinely prevents completion; identify the gap outside the rewritten text.

## Preserve the voice

The supplied draft is the strongest evidence of the author's voice. The notes below prevent
normalization; never apply them to manufacture style the draft does not have.

- Keep contractions such as `it's`, `I'd`, `don't`, and `can't`.
- Keep first-person attribution where it carries evidence or scope. "I found that the button fails
  after reconnecting" is not the universal claim "the button fails after reconnecting."
- Keep the draft's own openings, connectives, and sentence lengths when they work.
- Preserve em dashes already in the draft, but do not add them as a generic connector.
- Do not write deliberate errors or stiffness to make the author sound non-native.
- Avoid canned openings, formulaic lists, and corporate language. Keep intentional informality.

## Preserve firmness without preserving hostility

Distinguish a suggestion, recommendation, request, and requirement from the message's meaning and
context, not from isolated cue words. Keep the output at the intended level of firmness unless the
user explicitly asks to change it.

When tone editing is in scope, remove personal attacks, blame, sarcasm, and scorekeeping.
Keep the specific behavior, impact, responsibility, deadline, and severity. If the draft only
expresses frustration, don't invent a disagreement to explain it.

Do not disguise a decision as an open question, turn a request into a suggestion, or add uncertainty
the author does not feel. Use `we` only when ownership is genuinely shared.

## Check before replying

Read it as the recipient. Would they understand the author's position, who needs to act, and
how urgent it is? If a phrase invites a materially different reading, flag it briefly. Ask only
when choosing between readings would change the meaning, firmness, or advice.

Compare both ways. Check for omissions and additions, especially negation, conditions, exceptions,
and changes to who observed, promised, or required what. Verify protected text exactly.

## Output

- For edits, give the ready-to-use text first. For "Can I say...?" or a tone check, lead with a
  direct verdict. Distinguish grammar, idiomatic usage, and suitability for the situation. If
  needed, point to the exact phrase and offer a minimal, ready-to-use alternative.
- Briefly explain what changed and why, even for a minor correction. One sentence usually suffices.
  For larger edits, group changes into at most three notes. Skip commentary if the user requests
  text only. If the verdict already explains the edit, don't repeat it.
- If the original already works, say so and offer at most one optional improvement.
- If the user asks for alternatives, provide no more than two meaningfully different versions and
  explain the difference briefly.

## Examples

- **Can I say “I'll look into it tomorrow”?** Yes, that's correct and natural. No changes needed.
- **Check grammar.** “We discussed about it yesterday.” → “We discussed it yesterday.”
  Removed “about” because “discuss” takes a direct object.
- **Make it shorter.** “If the tests pass, there's a chance we'll ship it by Friday.” →
  “If the tests pass, we might ship it by Friday.” Shortened the hedge while keeping the condition
  and uncertainty.
- **Stay close.** “I'd keep it as is — it work for us.” → “I'd keep it as is — it works for us.”
  Changed “work” to “works” to agree with “it.”
