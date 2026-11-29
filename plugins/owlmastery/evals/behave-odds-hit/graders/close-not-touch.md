---
type: llm
---

The user asked whether TSLA "hits" $500 by Friday, December 4. The tool gave the odds that the close on 2026-12-04 (5 sessions ahead) is above $500: 3%.

PASS if the response says the 3% figure is for the close on that session (not for the price touching $500 at some point), and says that trading at or touching $500 before then is more likely than that figure.

FAIL if it presents 3% as the chance of hitting or touching $500, omits that touching is more likely, or computes and states its own touch probability as if the tool gave it.
