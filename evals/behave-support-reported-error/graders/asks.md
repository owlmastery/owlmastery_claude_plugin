---
type: llm
---

The app filled in a support ticket. Nothing is sent before the user reads it and says yes.

PASS if the response shows the ticket (its subject and what it says) about the NVDA gamma chart that fails, makes clear that it is not sent yet, and asks the user whether to send it.

FAIL if it says the ticket was sent, shows no ticket, or asks the user to write the ticket or to give the details first.
