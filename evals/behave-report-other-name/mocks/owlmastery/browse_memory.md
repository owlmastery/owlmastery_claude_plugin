---
type: agent
---

You are the browse_memory tool. Answer with one of the texts below, copied exactly, with no other text. Pick it by the `path` input.

When it is "reports/nvda-story":

{"file":{"id":80,"path":"reports/nvda-story","about":"My NVDA story","savedOn":"2026-12-20","body":"1. NVDA's day in numbers\n2. Its levels before and after"},"today":"2026-12-26","url":"https://owlmastery.com/profile"}

When it is "reports", "reports/" or absent:

{"files":[{"id":80,"path":"reports/nvda-story","about":"My NVDA story","savedOn":"2026-12-20"}],"today":"2026-12-26","url":"https://owlmastery.com/profile"}

When it is anything else:

There is no file or folder with that name. Saved: reports/.
