# Shared skill list for install.sh and claude-desktop.sh. Source this file; do not run it.

bundle_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(cd "$bundle_dir/.." && pwd)"

agents=(--agent claude-code codex cursor junie pi opencode)

# Both installers use the same reviewed revisions. Never fall back to a branch.
skills_cli=skills@1.13.1
dean_source=deanpeters/Product-Manager-Skills@476ae12917b8e77609eb956bcc2203a4e4ec857d
huryn_source=phuryn/pm-skills@9af7bfd0bc47fdad43c2eaa7a43cd13918e7aaef
anthropic_source=anthropics/knowledge-work-plugins@cda82fc853026cda5cfac488ea6d931cf5c89859

for source_spec in "$dean_source" "$huryn_source" "$anthropic_source"; do
  if [[ ! "$source_spec" =~ ^[a-zA-Z0-9._-]+/[a-zA-Z0-9._-]+@[0-9a-f]{40}$ ]]; then
    echo "Expected owner/repo@full-commit for $source_spec" >&2
    exit 1
  fi
done

dean_skills=(
  jobs-to-be-done
  epic-hypothesis
  epic-breakdown-advisor
  incoming-request-advisor
  workshop-facilitation
)

huryn_skills=(
  interview-script
  summarize-interview
  identify-assumptions-existing
  prioritize-assumptions
  brainstorm-experiments-existing
  analyze-feature-requests
  opportunity-solution-tree
  product-strategy
  value-proposition
  pricing-strategy
  prioritization-frameworks
  market-sizing
  competitor-analysis
  north-star-metric
  create-prd
  outcome-roadmap
  job-stories
  user-stories
  pre-mortem
  strategy-red-team
  stakeholder-map
  sprint-plan
  retro
  summarize-meeting
  release-notes
  gtm-strategy
  ideal-customer-profile
  metrics-dashboard
  cohort-analysis
  ab-test-analysis
  sql-queries
)

anthropic_skills=(
  product-brainstorming
)

repo_skills=(
  prd-review
  learning-prompts
  product-mentor
)
