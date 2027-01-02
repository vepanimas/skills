---
name: mac-cleanup
description: Audit macOS disk usage, propose staged cleanup, reclaim approved space, or check a previous cleanup. Covers APFS, developer tools, JetBrains, build caches and temporary browser profiles.
---

# Mac cleanup

Start read-only. “Aggressive” changes what you propose. Only act on targets the user has approved for this run. Keep review-only paths separate.

## Measure and propose

Record APFS container free space with `diskutil apfs list`. Check Data volume snapshots and drill into the largest directories with `du -x -k -d 1`. Include user temp storage and development workspaces. Flag inaccessible areas.

Treat sizes as leads. Check sparse images, hard links and APFS clones for shared blocks. Use private allocation where available. Never sum overlapping estimates or promise the apparent size.

Rank exact paths or clearly bounded groups by likely recovery, risk and cost to regenerate.

1. **Lower cost.** Replaceable Toolbox downloads, package caches, Gradle transforms, browser cache subfolders and orphaned Bazel outputs. Verify missing workspaces and check agent version references before retiring old installs.
2. **Higher cost.** Current Bazel outputs, disk caches and IDE indexes. Explain cold builds, downloads and reindexing.

Keep settings, Local History, credentials, conversations, databases and personal data out of cache cleanup. Separate project deletion, worktree removal and whole profiles from both phases. Stop at the plan unless authorized.

## Apply and verify

- Record the state of nearby data to preserve. Recheck exact paths, ownership, symlinks, recent changes and active use immediately before removal. Skip changed, busy or uncertain targets. Avoid broad globs and forced removal.
- Distinguish temporary JCEF signing clones (`com.jetbrains.cefserver.code_sign_clone`) from installed runtimes. Verify bundle contents and open files. For temporary Chrome profiles check processes, sockets and saved sessions. Preserve regular and persistent automation profiles.
- For projects, distinguish same-named checkouts by full path. Check linked worktrees, local-only commits, stashes, edits, untracked and ignored files. Get explicit approval for any newly discovered loss. Use `git worktree remove` for approved clean linked trees.
- After each phase remeasure the same container. Verify targets, retained Git state, IDE history and relevant links against the baseline. Report actual free-space change, skipped items, rebuild costs and verification gaps. Stop at the agreed scope or space goal.

For a safety review, run only the read-only checks. Distinguish pre-existing issues from new ones and say when a baseline is missing.
