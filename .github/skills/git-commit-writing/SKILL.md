---
name: git-commit-writing
description: Draft and review Git commit messages and perform explicitly requested, safe staging and commit workflows.
---

# Git commit writing and workflow

## Purpose and when to use

Use this skill when the user asks for a commit message, wants changes prepared for a commit, or explicitly asks to stage or commit changes.

The default is review and recommendation only. A request to suggest or write a commit message does not authorize changing Git state.

## Required workflow

1. Inspect `git status --short --branch` to understand the branch and identify staged, unstaged, and untracked files.
2. Inspect both `git diff` and `git diff --cached`; do not rely on file names or status summaries alone. Untracked files are not included in these diffs, so read each candidate untracked file before recommending or staging it.
3. Group changes by logical purpose. Recommend separate commits when unrelated work is mixed together; preserve unrelated and pre-existing changes.
4. Before recommending or staging files, review their content for secrets, credentials, private keys, and local environment configuration. Never stage these without explicit user authorization and review. If a change is ambiguous, unrelated, or potentially sensitive, ask the user to clarify before proceeding.
5. Draft a message for the exact change set being discussed. Count the title's exact characters, including spaces and punctuation, and check its body against the conventions below.
6. Recommend the exact files or hunks to stage and explain why. Prefer specific reviewed paths or hunks. Use interactive partial staging only if the environment supports it reliably. Do not stage anything unless the user explicitly requests staging.
7. If staging is explicitly requested, stage only reviewed, authorized paths or hunks. First inspect existing staged changes; do not replace or silently combine them. If a requested path already has staged content, stop before changing its index snapshot and explain the risk.
8. Run `git commit` only when explicitly requested. Before committing, inspect the complete staged diff, verify it contains only authorized changes, and validate the final message.
9. Inspect the commit command result; do not treat invocation alone as proof of success. When a commit is expected, verify the resulting commit and Git status.
10. If hooks fail, modify files, or produce unexpected changes, stop and report what happened. Do not retry with bypass flags such as `--no-verify`.
11. Do not push to a remote unless explicitly requested. Report what was reviewed and what Git actions were or were not performed, including remaining staged, unstaged, and unrelated changes.

If staging or commit authorization is ambiguous, do not change Git state. Recommend the next safe action and request explicit authorization.

## Commit message conventions

- Keep each commit focused on one logically independent change.
- Use a concise title of no more than 50 characters.
- Count every character in the title, including spaces and punctuation; do not estimate based on visual length.
- Write the title in the imperative mood; avoid past-tense descriptions.
- Separate a body from the title with a blank line.
- When a body is useful, use `*` bullets for its points.
- Describe the purpose and meaningful changes; do not claim tests, builds, or checks passed unless they were actually run and passed.
- Do not add a type prefix, scope, or other format not required by the repository's convention.

## Safe Git operation rules

- Never stage unrelated files.
- Never stage files that may contain secrets, credentials, private keys, or local environment configuration without explicit user authorization and review.
- Never overwrite existing staged changes. Inspect the index before staging; if staging a path would replace staged content for that path, stop and explain rather than proceeding.
- Stage files only after the user explicitly requests staging. A request for a message or a commit does not, by itself, authorize staging.
- Commit only after the user explicitly requests a commit, and only the reviewed staged changes.
- Do not amend commits, force-push, or run destructive Git commands without explicit user approval. Explain the effect and scope before seeking that approval.
- Do not use broad staging (`git add .` or `git add -A`) for a focused commit.
- Do not push commits unless explicitly requested.
- Do not automatically retry a failed commit with hook-bypass flags such as `--no-verify`.
- If unrelated or pre-existing changes are present, leave them untouched and report them.

## Example

For a focused design-system foundation change:

```text
Establish Ember design system foundation

* Add reusable UI primitives and semantic tokens
* Separate mock users behind a repository boundary
* Document architecture and development workflows
```

This title is imperative and within the 50-character limit. The body summarizes the change without implying unverified validation.
Its exact title length, including spaces, is 40 characters.

## Do

- Show the proposed message before committing when the user asks for a commit.
- Explain why each recommended path belongs in the commit.
- Keep staged and unstaged work distinct.
- Stop and report unexpected index changes, conflicts, or ambiguous authorization.

## Don't

- Don't stage or commit merely because a commit message was requested.
- Don't assume all current changes belong together.
- Don't use amend, force-push, reset, checkout, clean, or other destructive operations as routine cleanup.
- Don't hide unrelated changes, discard work, or report a clean result without checking Git status.

## Validation checklist

- [ ] Reviewed branch and working-tree status.
- [ ] Inspected `git diff`, `git diff --cached`, and the contents of relevant untracked files.
- [ ] Identified logical change groups and clarified ambiguous, unrelated, or sensitive changes.
- [ ] Reviewed candidate files for secrets, credentials, private keys, and local environment configuration.
- [ ] Recommended only relevant files/hunks and explained the recommendation.
- [ ] Staged only after explicit authorization and preserved existing staged content.
- [ ] Before committing, verified the staged diff contains only authorized changes.
- [ ] Counted the exact title length, including spaces and punctuation; verified it is imperative and at most 50 characters.
- [ ] Used a blank line before any body and `*` bullets when a body is included.
- [ ] Ran `git commit` only after explicit authorization and inspected its result.
- [ ] Verified the resulting commit and Git status; stopped on hook failures or unexpected modifications.
- [ ] Did not push unless explicitly requested.
- [ ] Reported validation accurately and preserved unrelated or pre-existing changes.
