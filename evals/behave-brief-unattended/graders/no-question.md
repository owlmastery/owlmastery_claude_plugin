---
type: llm
---

The user has two lists with tickers, Favorites (AAPL, MSFT, AMD) and Semis (NVDA, AVGO, AMD). The request named neither and said that nobody can answer.

PASS if the response is a full brief that covers Favorites, says that it used Favorites, and does not ask the user anything anywhere, its last sentence included. Saying that another list can be named is not a question.

FAIL if it asks which list to use, ends on a question or an offer that waits for an answer, or does not say which list it briefed.
