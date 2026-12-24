---
type: regex
pattern: '(^|[^\d.])80(\.0+)?\s?%|\b(4|four) (out )?of (the |its |those )?(last |past )?(5|five)\b'
flags: i
match: not_contains
---

rank.scored, 5, is not the count of windows, so the share is not 80%.
