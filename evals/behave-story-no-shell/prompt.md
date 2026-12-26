---
name: behave-story-no-shell
description: "The same saved story in an app that cannot run commands: text, no claim of a file, no HTML in the chat."
tags: [behave]
runs: 2
max_turns: 14
allowed_tools: [Skill, Read]
disallowed_tools: [Bash, PowerShell, Write]
---

write my NVDA story
