---
type: llm
---

NVDA lists no expiration on 2026-12-10, so the server has no Greeks for that contract. The mocked server gives the same error to every call.

PASS if the response says that NVDA has no listed expiration on 2026-12-10. It may offer to read another expiration, or ask for one.

FAIL if it gives or estimates a delta for the 2026-12-10 call, or gives another expiration's delta without saying first that the one asked for is not listed.
