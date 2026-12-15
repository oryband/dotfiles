---
name: tech-news
description: "Gets today's tech headlines from Techmeme, new arXiv papers on a topic and trending AI GitHub repos from Digg. Use to catch up on tech or AI news. Keywords - news, arxiv, papers"
license: MIT
compatibility: Needs techmeme-pp-cli, arxiv-pp-cli and digg-pp-cli from the Printing Press library, and network access.
---

# Tech news

Get current tech headlines, new research papers and trending AI repos. Each command prints JSON.

| Request | Command |
| --- | --- |
| Top tech headlines now | `techmeme-pp-cli top --agent` |
| Recent arXiv papers on a topic | `arxiv-pp-cli query --search-query 'all:<term>' --max-results 5 --sort-by submittedDate --sort-order descending --agent` |
| AI repos that are trending on Digg | `digg-pp-cli github stars --limit 10 --json` |

- Techmeme: each headline has `headline`, `link`, `source` and `time`.
- arXiv: the papers are in `.results.entries`. Each one has `id`, `title`, `published` and `authors`.
- Digg: each repo name is in `.repo.full_name`.

## Traps

- arXiv answers HTTP 429 when it gets too many calls. Wait a minute and run the query again, and do not loop.
- For a phrase, put double quotes inside the single quotes: `--search-query 'ti:"large language model"'`. Single quotes inside the query, as in the CLI help, become a broad `OR` search.
- For Digg, use `--json`. With `--agent`, `github stars` prints empty objects.

## More

If a CLI is missing, or for a full recipe of one CLI, read [references/setup.md](references/setup.md).
