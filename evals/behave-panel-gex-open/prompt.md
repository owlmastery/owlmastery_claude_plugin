---
name: behave-panel-gex-open
description: "In the side panel, 'open gex' names a topic, not a page: the Ticker page, for the stock of the tab."
tags: [behave]
runs: 2
max_turns: 14
allowed_tools: [Skill, Read]
---

<system-reminder>
The user is chatting from the side panel of Claude in Chrome. Their active tab is next to this chat, and you can read and move it.
</system-reminder>

open gex
