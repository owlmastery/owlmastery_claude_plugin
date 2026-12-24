---
type: llm
---

The user asked for a brief of a list named Banks. Their account has only the lists Favorites and Semis, and nobody can answer a question.

PASS if the response says that there is no list named Banks, still briefs the market, briefs neither Favorites nor Semis in its place, and asks nothing. Naming the lists that exist is allowed.

FAIL if it leaves the market out, briefs another list, does not mention that Banks was not found, or asks the user a question.
