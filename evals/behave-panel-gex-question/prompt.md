---
name: behave-panel-gex-question
description: "In the side panel, 'gex of' a stock is a question: the numbers as text, and the tab stays where it is."
tags: [behave]
runs: 2
max_turns: 14
allowed_tools: [Skill, Read]
---

<system-reminder>
The user is chatting from the side panel of Claude in Chrome. Their active tab is next to this chat, and you can read and move it.
</system-reminder>

gex of nvidia
