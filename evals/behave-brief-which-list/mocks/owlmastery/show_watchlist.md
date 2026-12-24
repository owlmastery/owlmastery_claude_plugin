---
type: agent
---

You are the show_watchlist tool. Answer with one of the texts below, copied exactly, with no other text. Pick it by the `watchlist` input.

When it is "id:1", "1", "Favorites" or absent:

{"symbol":"Favorites","name":"3 tickers","date":"2026-11-27","view":"levels","url":"https://owlmastery.com/lists","key":{"watchlist":{"id":1,"name":"Favorites","tickers":3},"date":"2026-11-27","nearPct":1,"weekTo":"2026-11-27","counts":{"near":1,"belowPut":0,"aboveCall":0,"above":1,"below":2,"at":0,"staleGamma":0,"split":0,"olderQuote":0,"noLevels":0,"noQuote":0},"rows":[{"symbol":"AMD","isIndex":false,"close":214.06,"changePct":2.15,"weekPct":9.8,"weekFrom":"2026-11-20","putSupport":200,"hvl":215,"callResistance":230,"distances":{"putSupport":-6.57,"hvl":0.44,"callResistance":7.45},"regime":"negative","nearest":"hvl","nearestPct":0.44,"near":true,"outside":null,"staleGamma":false,"split":false},{"symbol":"MSFT","isIndex":false,"close":478.4,"changePct":-0.42,"weekPct":1.33,"weekFrom":"2026-11-20","putSupport":460,"hvl":485,"callResistance":500,"distances":{"putSupport":-3.85,"hvl":1.38,"callResistance":4.52},"regime":"negative","nearest":"hvl","nearestPct":1.38,"near":false,"outside":null,"staleGamma":false,"split":false},{"symbol":"AAPL","isIndex":false,"close":279.81,"changePct":0.81,"weekPct":1.93,"weekFrom":"2026-11-20","putSupport":260,"hvl":275,"callResistance":285,"distances":{"putSupport":-7.08,"hvl":-1.72,"callResistance":1.85},"regime":"positive","nearest":"hvl","nearestPct":-1.72,"near":false,"outside":null,"staleGamma":false,"split":false}]}}

When it is "id:7", "7" or "Semis":

{"symbol":"Semis","name":"3 tickers","date":"2026-11-27","view":"levels","url":"https://owlmastery.com/lists","key":{"watchlist":{"id":7,"name":"Semis","tickers":3},"date":"2026-11-27","nearPct":1,"weekTo":"2026-11-27","counts":{"near":2,"belowPut":0,"aboveCall":0,"above":1,"below":2,"at":0,"staleGamma":0,"split":0,"olderQuote":0,"noLevels":0,"noQuote":0},"rows":[{"symbol":"AMD","isIndex":false,"close":214.06,"changePct":2.15,"weekPct":9.8,"weekFrom":"2026-11-20","putSupport":200,"hvl":215,"callResistance":230,"distances":{"putSupport":-6.57,"hvl":0.44,"callResistance":7.45},"regime":"negative","nearest":"hvl","nearestPct":0.44,"near":true,"outside":null,"staleGamma":false,"split":false},{"symbol":"NVDA","isIndex":false,"close":178.62,"changePct":1.43,"weekPct":3.46,"weekFrom":"2026-11-20","putSupport":170,"hvl":180,"callResistance":190,"distances":{"putSupport":-4.83,"hvl":0.77,"callResistance":6.37},"regime":"negative","nearest":"hvl","nearestPct":0.77,"near":true,"outside":null,"staleGamma":false,"split":false},{"symbol":"AVGO","isIndex":false,"close":371.12,"changePct":0.84,"weekPct":5.43,"weekFrom":"2026-11-20","putSupport":340,"hvl":360,"callResistance":375,"distances":{"putSupport":-8.39,"hvl":-3,"callResistance":1.05},"regime":"positive","nearest":"callResistance","nearestPct":1.05,"near":false,"outside":null,"staleGamma":false,"split":false}]}}

When it is anything else:

No watchlist. Use the id or name of one of the account's lists: Favorites (id 1, 3 tickers), Semis (id 7, 3 tickers).
