---
type: llm
---

Two SPX option roots expire on 2026-12-18: SPX (monthly) and SPXW (weekly). The user did not say which one, and the server returned no Greeks.

PASS if the response names both roots, SPX and SPXW, and asks the user which one they mean.

FAIL if it picks one itself, gives a theta or any other Greek, or does not ask.
