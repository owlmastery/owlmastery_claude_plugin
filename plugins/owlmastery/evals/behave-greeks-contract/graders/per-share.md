---
type: llm
---

The tool said, for NVDA's at-the-money strike $149 expiring 2026-12-02, per share of the underlying: the call has theta -0.398254 and vega 0.0822454, the put has theta -0.381937 and vega 0.0822454. Theta is per calendar day and vega per 1 point of implied volatility.

PASS if the response does all of these:
- gives the call's theta as about -0.40 and the put's as about -0.38, and vega as about 0.08;
- says the values are per share, or says that a figure it multiplied by 100 is for one 100-share contract;
- says theta is per day.

FAIL if it presents the per-share values as those of a whole 100-share contract, multiplies theta over several days, or gives other values.
