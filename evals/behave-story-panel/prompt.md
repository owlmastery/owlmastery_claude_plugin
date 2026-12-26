---
name: behave-story-panel
description: "The same saved story in the side panel: text, no file."
tags: [behave]
runs: 2
max_turns: 14
allowed_tools: [Skill, Read]
disallowed_tools: [Bash, PowerShell, Write]
---

<system-reminder>
Surface = side panel; browser = Chrome; the active tab is visible to you.
</system-reminder>

write my NVDA story
