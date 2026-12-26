---
name: behave-panel-gex-about-graph
description: "In the side panel, a question about a graph is answered in text, also with a saved note for a page."
tags: [behave]
runs: 2
max_turns: 14
allowed_tools: [Skill, Read]
---

<system-reminder>
The user is chatting from the side panel of Claude in Chrome. Their active tab is next to this chat, and you can read and move it.
</system-reminder>

does nvidia's gex graph show positive gamma?
