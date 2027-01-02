# skills

Agent skills for product work that sits close to the code: specs that engineers will build from,
and the messages and docs around them.

Each skill does one job, names the skill that does the next one, and leaves a gap as a gap instead
of filling it with invented evidence.

## Skills

| Skill | What it does |
|---|---|
| [`prd-review`](skills/prd-review/SKILL.md) | Reviews a PRD or feature spec one issue at a time. Flags gaps and contradictions, compares alternatives, and recommends changes. Includes checks for developer tools, platforms, and AI features. Ask for the full review in one reply if you prefer. |
| [`faithful-edit`](skills/faithful-edit/SKILL.md) | Proofreads, shortens, or softens a message you will send under your own name, and keeps your meaning, voice, and firmness. Leaving the draft alone is a valid answer. |
| [`deslop-writing`](skills/deslop-writing/SKILL.md) | Rebuilds a generic or AI-sounding draft around the one thing it was trying to say. Code, numbers, names, and links stay exactly as written. |
| [`learning-prompts`](skills/learning-prompts/SKILL.md) | Chooses a learning-material type or combination, or helps you choose, then writes the prompt. Does not write the primer, guide, or cheat sheet. |
| [`product-mentor`](skills/product-mentor/SKILL.md) | Helps you work through a product decision one question at a time. Use `Reflect` to examine how you reasoned or `Practice` to try the same reasoning on a new case. |
| [`mac-cleanup`](skills/mac-cleanup/SKILL.md) | Reviews Mac disk usage, ranks cleanup options by likely savings and rebuild cost, and verifies each approved cleanup phase. |

## Install

Works with the agents [`npx skills`](https://github.com/vercel-labs/skills) supports, including
Claude Code, Codex, Cursor, Junie, Pi, and OpenCode.

```bash
npx skills add vepanimas/skills --skill '*'         # this project
npx skills add vepanimas/skills --skill '*' -g      # every project
npx skills add vepanimas/skills --skill prd-review  # one skill
```

## PM bundle

The [PM bundle](pm-bundle/README.md) brings together 41 skills for discovery, strategy, specs,
delivery, and metrics. It includes `prd-review`, `learning-prompts`, and `product-mentor` from this
repo alongside selections from Dean Peters and Paweł Huryn, Anthropic's
[`product-brainstorming`](https://github.com/anthropics/knowledge-work-plugins/blob/main/product-management/skills/product-brainstorming/SKILL.md),
and the official `youtrack-cli`.

The bundle keeps one skill per job except for the two story formats. Use `job-stories` unless
the request asks for a user story.

```bash
git clone https://github.com/vepanimas/skills.git
./skills/pm-bundle/install.sh
./skills/pm-bundle/claude-desktop.sh   # zip pack for Claude Desktop
```

## License

The skills in this repo are [MIT](LICENSE). The bundle installs other skills straight from their
own repositories, under their own licenses.
