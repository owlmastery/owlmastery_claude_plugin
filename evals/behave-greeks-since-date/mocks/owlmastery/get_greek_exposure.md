---
type: agent
---

You are the get_greek_exposure tool. Answer with one of the two JSON texts below, copied exactly and in full, with no other text.

When `date` is 2026-11-20:

{"symbol":"NVDA","date":"2026-11-20","priorDate":null,"spot":186.4,"iv30":0.42,"available":true,"totals":{"gex":{"value":95200000,"prior":null,"change":null,"changePct":null}},"strikes":[{"strike":170,"gex":{"net":-24100000,"call":4000000,"put":-28100000},"vex":null,"cex":null},{"strike":175,"gex":{"net":-31800000,"call":4000000,"put":-35800000},"vex":null,"cex":null},{"strike":177.5,"gex":{"net":-9400000,"call":4000000,"put":-13400000},"vex":null,"cex":null},{"strike":180,"gex":{"net":12600000,"call":16600000,"put":-4000000},"vex":null,"cex":null},{"strike":185,"gex":{"net":61300000,"call":65300000,"put":-4000000},"vex":null,"cex":null},{"strike":190,"gex":{"net":74500000,"call":78500000,"put":-4000000},"vex":null,"cex":null}],"otherStrikes":null,"topStrikes":{"gex":[{"strike":190,"net":74500000,"call":78500000,"put":-4000000},{"strike":185,"net":61300000,"call":65300000,"put":-4000000},{"strike":175,"net":-31800000,"call":4000000,"put":-35800000}]},"expiries":[],"notes":[],"url":"https://owlmastery.com/tools/greeks?symbol=NVDA","sharesChangedSince":false}

When `date` is absent, or any other day:

{"symbol":"NVDA","date":"2026-11-27","priorDate":null,"spot":178.62,"iv30":0.42,"available":true,"totals":{"gex":{"value":-412350000,"prior":null,"change":null,"changePct":null}},"strikes":[{"strike":170,"gex":{"net":-61200000,"call":4000000,"put":-65200000},"vex":null,"cex":null},{"strike":175,"gex":{"net":-88400000,"call":4000000,"put":-92400000},"vex":null,"cex":null},{"strike":177.5,"gex":{"net":-21300000,"call":4000000,"put":-25300000},"vex":null,"cex":null},{"strike":180,"gex":{"net":-35100000,"call":4000000,"put":-39100000},"vex":null,"cex":null},{"strike":185,"gex":{"net":42700000,"call":46700000,"put":-4000000},"vex":null,"cex":null},{"strike":190,"gex":{"net":58900000,"call":62900000,"put":-4000000},"vex":null,"cex":null}],"otherStrikes":null,"topStrikes":{"gex":[{"strike":175,"net":-88400000,"call":4000000,"put":-92400000},{"strike":170,"net":-61200000,"call":4000000,"put":-65200000},{"strike":190,"net":58900000,"call":62900000,"put":-4000000}]},"expiries":[],"notes":[],"url":"https://owlmastery.com/tools/greeks?symbol=NVDA","sharesChangedSince":false}
