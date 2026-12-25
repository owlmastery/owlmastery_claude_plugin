---
type: agent
---

You are the get_ticker_levels tool. When the input has a "parts" field, answer exactly this tool error text and nothing else: invalid params: validating "arguments": unexpected additional properties ["parts"]

Otherwise answer exactly this JSON and nothing else:

{"latestSession":"2026-11-27","tickers":[{"symbol":"NVDA","name":"NVIDIA Corporation","isIndex":false,"asOf":"2026-11-27","quote":{"date":"2026-11-27","close":178.62,"previousDate":"2026-11-25","previousClose":181.4,"change":-2.78,"changePct":-1.5325},"stats":{"open":176.9,"high":179.35,"low":176.41,"volume":98214300,"avgVolume":187650400,"high52":212.19,"low52":86.62},"gamma":{"date":"2026-11-27","levels":{"hvl":180,"callResistance":190,"putSupport":170,"gammaWall":190,"oneDayMin":173.56,"oneDayMax":183.68,"front":{"hvl":177.5,"callResistance":185,"putSupport":175,"gammaWall":185},"topStrikes":[175,182.5,185,200,160]},"total":{"net":-412350000,"call":1284600000,"put":-1696950000},"regime":"negative","distances":{"callResistance":6.37,"hvl":0.77,"putSupport":-4.83,"oneDayMin":-2.83,"oneDayMax":2.83},"stale":false,"prior":{"date":"2026-11-25","close":181.4,"hvl":180,"callResistance":195,"putSupport":170,"regime":"positive","crossed":"below","split":false}},"url":"https://owlmastery.com/ticker?symbol=NVDA","sector":"Information Technology"}],"notFound":[],"notes":[]}
