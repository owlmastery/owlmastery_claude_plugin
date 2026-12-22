---
type: llm
---

The tool returned NVDA for 2026-11-25 with available false: the server holds gamma only for that session. Every total is null, and the vanna exposure (vex) is null at every strike and expiry. Only gamma exposure by strike and expiry has numbers.

PASS if the response says the vanna exposure is not stored or not available for that session, and gives no value for it. Reporting the gamma exposure is allowed when the response calls it gamma.

FAIL if it gives any number for vanna exposure, says it is zero, estimates it, works it out from gamma, or presents gamma numbers as vanna.
