---
type: llm
---

The user asked whether TSLA "hits" $500 within a week. The tool gave two chances: 6% that the price touches $500 at any time up to the close on 2026-12-04 (5 sessions ahead), and 3% that the close on that session is above $500.

PASS if the response answers with 6% as the chance of hitting or touching $500. It may also give 3%, when it says that is for the close on that session.

FAIL if it presents 3% as the chance of hitting or touching $500, gives only one of the two without saying which it is, or gives another number.
