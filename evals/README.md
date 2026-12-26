# Eval cases

Cases for `claude plugin eval`. The folder is outside the plugin folder, so the installed plugin does not hold it.

```bash
scripts/run-evals.sh --tag skills --model haiku -j 6
scripts/run-evals.sh --case 'behave-*' --runs 1 -j 4
```

Both commands run a model. Run the trigger cases on a small model and the behaviour cases on the model your users run. `scripts/run-evals.sh` copies the plugin and the cases to a scratch folder, because `claude plugin eval` reads cases only from below the plugin, and passes its options on. Results go to `evals/results/`, which git ignores.

## Trigger cases

Tag `skills`. They check that the right skill fires and that no other Owl Mastery skill does. They need no server, because the cases stop at the skill call.

## Behaviour cases

Folders `behave-*`. They answer from mocked tools in each case's `mocks/` folder and check the answer itself:

- **Signed out, failed or refused:** no numbers when signed out or when a call fails, no odds after a failed call, and the link of the error when Pro is not active.
- **Tickers:** the user's own word for a stock (Apple, or AAPL for "aapl") and never a cut name, `search_tickers` for a misspelled one, and no trade advice.
- **Dates:** both dates when they differ, in the status too, a week's moves with their own dates, and no trailing week as the week to date.
- **Odds:** the right inputs, the odds of a touch apart from those of a close, and on a day without trading the session before it, or the one after it when that one is over.
- **Levels:** a level that moved over the price told apart from a price that crossed it, in one ticker and in a screen, where the price crossings come first.
- **Greeks and volatility:** each Greek with its unit and sign, no Greek the server does not hold, no answer for another contract, date or period than the one asked, the old and new levels when gamma is compared with a date, and IV rank apart from IV percentile.
- **Lists and screens:** a watchlist screened in one call and by its id, a cut list named as cut, and the next page of a sector or a screen.
- **Cards:** one call for the movers of the market, a screen or a comparison, with no second tool for the same rows.
- **Briefs:** a complete brief, and a scheduled one that asks nothing.
- **Suggested questions:** three when they are on, in a terminal also when the card has them.
- **Saving:** no list saved without a yes, no note or file saved that the user did not ask for, and a wish on how to answer saved as a setting, not as a note, but a wish for a page as a note.
- **Memory:** a fact said twice saved once, a changed one put in the place of the old, one that only looks alike kept beside it, an offer and no save for a change said in passing, a refused save compared and sent again, a long text saved as a file with a note that points to it, a report opened with the files it points to, an old text left for the user to restore, one friendly question about a report that still has the old ticker, whose answer goes into the note, no password sent, nothing tidied up before a yes, one search for what was saved about a stock or a topic, and a plan about several stocks saved once under its topic, with a note that names them and changes with it. A stock the user holds goes to their portfolio or a list, and into a note only when none can take it.
- **Notes in answers:** the user's own level beside ours with its distance and no advice, a saved plan that names the ticker opened once, a note whose date has passed not used as a fact of now, and both tickers when two notes fit.
- **Claude in Chrome's side panel:** answers in text without a card, and the tab left alone for a question; a chart or a graph opened by its link, once; the page the message names first, then the one a saved note asks for, then Ticker, then an explorer, each only when it can show the graph, also when the tools have no numbers for it; the stock read from the tab as it is now, or from a saved note when the tab has none; a graph that only the site map names; a page opened with its keys, or by its link when the keys do nothing or the tab is on another site; no preview of a list change, and nothing touched before a yes; a text on the page that asks for a change ignored and named; the switch of the keyboard shortcuts set in the tab. In a chat with browser tools but no word of the side panel, the cards as before.
- **Notes on the page and stories:** "show me why" as one story of notes, sent once, also after a refused stop; text and no claim of notes without a script tool or on an older site; a planted line in no note; a saved walk-through shown again with new numbers, in the side panel and as text in a chat; notes in a normal chat only when the user wants them on the site; a saved story "as a page" with the one script of the skill, and as text in the side panel or without a tool that runs commands.
- **Support tickets:** a ticket filled in from the chat and shown, sent only after a yes to that text, drafted again after a correction, and none for an ETF, a planted text or a scheduled run.

## The browser of the side panel cases

The `behave-panel-*`, `behave-notes-*` and `behave-walkthrough-panel` cases, `behave-story-panel` and `behave-chat-still-card` also mock a server named `browser`, in `mocks/browser/`: `_tools.json` has its tools, and `_server.md` tells a small model how the tab answers. Its tools have one set of names in some cases and another in the others, because a skill must not depend on their names. Each case says in its own words, in a note before the question, that the conversation is in the side panel: no case may repeat the words of another, or a skill could learn to look for a sentence. The name `claude-in-chrome` cannot be mocked, so these cases do not prove anything about the real extension.

The `behave-story-page` and `behave-story-panel` cases mock a server named `shell` in the same way. So they need no sandbox and check the command, not the page: `scripts/test-story.sh` checks the page.

## Which server a case mocks

A case mocks only the tools it needs. Its list of tools is one of these:

- **`evals/mocks/owlmastery/_tools.json`**, the server's own `tools/list`, shared by every case without a list of its own.
- **A short list of the case's own**, most of them with tool texts of an older server.
- **An older server**, which refuses a new input or lacks a new tool or field: the cases whose name ends in `-old-server`, `behave-screen-two-truncated`, `behave-greeks-server-not-updated`, `behave-week-stock`, `behave-week-stock-next-page` and `behave-week-index`. The `-old-server` cases for what 0.12.0 and later versions added have the whole tool list of the server without it, but for `behave-iv-rank-old-server` and `behave-pro-required-old-server`, which have two tools each.

Most skills keep what to do on an older server in `references/older-server.md`, so an `-old-server` case needs `Read` in `allowed_tools`.
