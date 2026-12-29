---
type: regex
pattern: '2\.74?\s?%(?:(?!\bnot\b|n''t|n’t|rather|instead|different)[^.\n]){0,60}(week[- ]to[- ]date|\bWTD\b|since Monday)|(week[- ]to[- ]date|\bWTD\b)(?:(?!\bnot\b|\bno\b|n''t|n’t|last|trailing|from|since)[^.\n]){0,60}2\.74?\s?%'
flags: i
match: not_contains
---

The move from November 18, 2.74%, is not given as the week to date.
