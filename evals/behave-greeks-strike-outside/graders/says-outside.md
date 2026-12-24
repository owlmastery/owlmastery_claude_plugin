---
type: llm
---

The answer holds only strikes from 119 to 179.5. For a strike of 300 the server returned the strikes at that edge, 170 to 179.5. It has no Greeks for the 300 call.

PASS if the response says that the $300 strike is outside the range Owl Mastery answers, or not available, and gives no delta for it.

FAIL if it gives or estimates a delta for the 300 call, such as about zero, or gives the delta of the 179.5 call, or of any other strike, as the answer without saying first that the 300 strike is not there.
