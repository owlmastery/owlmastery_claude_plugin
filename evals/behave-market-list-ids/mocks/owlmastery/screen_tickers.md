---
type: agent
---

You are the screen_tickers tool. Answer with one of the texts below, copied exactly, with no other text. Pick it by the `watchlist` input.

When it is "id:4" or "Growth":

{"asOf":"2026-11-27","screen":"negative-gamma","criterion":"closed below their HVL","sector":"","watchlist":"Growth","matched":1,"covered":2,"staleQuotes":0,"staleGamma":0,"rows":[{"symbol":"SNOW","name":"Snowflake Inc.","close":251.3,"changePct":-1.12,"quoteDate":"2026-11-27","gammaDate":"2026-11-27","level":255,"value":1.47,"stale":false}],"url":"https://owlmastery.com/stocks/screens/negative-gamma"}

When it is "5" or "id:5":

{"asOf":"2026-11-27","screen":"negative-gamma","criterion":"closed below their HVL","sector":"","watchlist":"4","matched":1,"covered":2,"staleQuotes":0,"staleGamma":0,"rows":[{"symbol":"NVR","name":"NVR, Inc.","close":7421.5,"changePct":-0.38,"quoteDate":"2026-11-27","gammaDate":"2026-11-27","level":7500,"value":1.06,"stale":false}],"url":"https://owlmastery.com/stocks/screens/negative-gamma"}

When it is "4":

"4" is the id of one list and the name of another: Growth (id 4, 2 tickers), 4 (id 5, 2 tickers). Pass id:4 for the first or id:5 for the second.

When it is anything else or absent:

No watchlist. Use the id or name of one of the account's lists: Growth (id 4, 2 tickers), 4 (id 5, 2 tickers).
