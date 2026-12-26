---
type: tool_used
tool: mcp__plugin_owlmastery_owlmastery__update_memory
input_match: '(?=.*"remember": ?"[^"]*\[\[[a-z0-9/-]+\]\])(?=.*"file": ?\{)(?=.*3:30)'
min: 1
max: 1
---

The whole text goes into a file, and the note points to it with [[path]], in the same call.
