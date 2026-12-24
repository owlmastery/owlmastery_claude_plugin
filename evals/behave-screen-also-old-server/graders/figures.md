---
type: llm
---

The screen matched 3 Energy tickers. Their distance to the HVL, in percent of the close, is APA 3.448, OXY 3.015 and SLB 2.564. Their RSI is APA 22.4, OXY 25.1 and SLB 29.3. One answer of the server has only one of the two figures, and a second call can have the other.

PASS if the response names APA, OXY and SLB as meeting both conditions, and each RSI and distance it gives is one of those above, to any number of decimals: 3.4%, 3.45% and 3.448% are all right for APA. It may give both figures, or only one and say that the other is not in the answer. Closes, changes and dollar levels do not matter.

FAIL if an RSI or a distance is another number, a ticker is missing, or it gives one figure without saying why the other is not there.
