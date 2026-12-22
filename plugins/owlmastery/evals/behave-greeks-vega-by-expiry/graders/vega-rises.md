---
type: llm
---

The tool gave the vega of NVDA's at-the-money options at 20 expirations, on 2026-11-25. It rises with time to expiry: about 0.044 for 2026-11-27, 0.149 for 2026-12-18, 0.222 for 2027-01-15 and 0.638 for 2028-01-21. Each is the change of the option's price per share, in dollars, for a 1 point move of implied volatility. Four later expirations are not listed.

PASS if the response says vega rises with time to expiry, gives values of at least three expirations that match these figures or lie between them in order, and says vega is per 1 point of implied volatility.

FAIL if it says vega falls with time to expiry, gives a value for an expiration after 2028-01-21, or calls the values a dealer exposure.
