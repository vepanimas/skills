# Developer tools, platforms, and AI features

Treat these as possibilities. Check which apply before raising a concern.

## Developer workflows

- Whose experience does the evidence capture? An author's workflow or a cluster of tracker
  requests may reveal a real problem without establishing how widespread it is.
- Could the change break an existing shortcut, script, macro, or workaround? Would guidance
  that helps a newcomer get in the way of a frequent user?

## Platforms, APIs, and SDKs

- What does the integrating team need, and what does its end user need? Which behavior belongs
  to the platform, and which decisions should the integrating team control?
- Who would adopt this first and why? If consumers upgrade independently, check migration costs,
  version compatibility, deprecation, and what extension points commit the team to supporting.

## AI features

- Which cases must work? How will the team evaluate them and detect regressions as models,
  prompts, or retrieval change? Can an average hide rare but costly failures?
- What happens if the agent is confidently wrong, invents a reference, or makes an unwanted edit?
  Can users notice, interrupt, and recover, even on first use?
- Do latency or cost change the experience or limit availability? Could deterministic behavior
  handle some cases more predictably?

## Desktop and IDE measurement

- If telemetry is optional or incomplete, who is missing? Does the claim extend beyond the
  observed population?
- Could release cadence, older versions, or limits on experimentation delay the decision?
- Would invocation counts rise even if completion fell? If completion can't be observed directly,
  consider a targeted session review or interviews. Specify what to look for and when.
