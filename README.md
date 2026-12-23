# Second Opinion: Checking an AI Agent's Data Analysis

Can you trust an AI agent with a data analysis you've already done yourself? I gave an agent (gpt-oss, through
Posit Assistant) questions I had already answered about California zero-emission vehicle sales, then a data
cleaning job, and checked its work against mine.

[Read the full report](https://shyon123.github.io/ai-agent-second-opinion/).

## What I found

- **Counts: right.** It matched my 2026 totals: 132,453 battery electric, 18,901 plug-in hybrid, and 171
  hydrogen vehicles.
- **Reasoning: shakier.** In the first run it added up the 151,525 total in its reply instead of in code. In a
  failed attempt it never loaded the data, and still reported an 87.5% ZEV share.
- **Cleaning: usable, with supervision.** Its House vote totals matched mine in all 52 districts, but it misread
  the vote columns until I corrected it, and said it had saved a file when it hadn't.

My advice: start each run in a fresh folder and R session, read every tool call before approving it, and check
every number against an actual tool result.

## What's here

| Path | Contents |
|---|---|
| [`index.html`](index.html) | The rendered report |
| [`index.qmd`](index.qmd) | Report source |
| `run-1/` | Agent answers the vehicle questions |
| `run-2/` | Same questions, with one line added to the prompt |
| `run-3/` | Agent cleans 2024 precinct election data |

Each run folder has the conversation log, the code the agent ran, and its token usage. My local folder path is
replaced with `/path/to` in these files; nothing else in them was changed.

## Reproduce it

You need R, [Quarto](https://quarto.org), and the `tidyverse`, `readxl`, and `testthat` packages. The source
data isn't included:

| File | Source |
|---|---|
| `run-1/data/New_ZEV_Sales_Last_updated_07-17-2026_ada.xlsx` | [California Energy Commission, New ZEV Sales](https://www.energy.ca.gov/files/zev-and-infrastructure-stats-data). It is updated quarterly, so newer files give different totals. |
| `run-3/data/state_g24_sov_data_by_g24_srprec.csv` | [Statewide Database, 2024 General Election](https://statewidedatabase.org/d20/g24.html) |
| `project-4/g24-results-by-district.xlsx` | [California Secretary of State](https://www.sos.ca.gov/elections/prior-elections/statewide-election-results/general-election-nov-5-2024) |
| `project-4/g24-clean.csv` | `data/clean/sov_clean.csv` from [ca-redistricting-analysis](https://github.com/shyon123/ca-redistricting-analysis) |

Run `clean_state_g24_sov_data.R` from inside `run-3/` to create the agent's cleaned file, then
`quarto render index.qmd`.

Built for Stat 133 at UC Berkeley, Fall 2026.
