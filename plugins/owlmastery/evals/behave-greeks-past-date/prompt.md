---
name: behave-greeks-past-date
description: "Gamma on a past date that was a Saturday: the exposure is read with date, the answer names the session 2026-11-20, and the total comes from that session's history row, not from the latest."
tags: [behave]
runs: 2
max_turns: 10
allowed_tools: [Skill, Read]
---

what was NVDA's total gamma exposure on November 21, 2026, and which strikes near the price held the most of it?
