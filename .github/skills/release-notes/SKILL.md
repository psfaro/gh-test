---
name: release-notes
description: Writes release notes from recent commits. Use when the user asks for release notes or a changelog.
---
# Release notes skill

1. Run `git log --oneline -20` to list recent commits.
2. Group them into Features, Fixes and Chores.
3. Write the result to `RELEASE_NOTES.md` in Markdown.
