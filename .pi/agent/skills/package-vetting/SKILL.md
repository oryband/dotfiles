---
name: package-vetting
description: "Checks if a GitHub repo, npm or PyPI package is popular and maintained before an install or when comparing tools. Finds a CLI for a job. Keywords - stars, downloads, abandoned"
license: MIT
compatibility: Needs bash, curl, jq and network access. The GitHub CLI gh is optional.
---

# Package vetting

This skill only checks. Install a package only when the user asked for an install.

## Default: one command for all repos and packages

```bash
scripts/repo-vitals.sh owner/repo npm:<package> pypi:<package>
```

It prints one tab-separated line for each argument:

| Argument | Fields |
| --- | --- |
| `owner/repo` | full name, stars, last push date, archived flag, latest release tag, latest release date |
| `npm:<package>` | downloads in the last month |
| `pypi:<package>` | downloads in the last month |

## How to read the numbers

- `true` in the archived field: the owner stopped the repo. Do not choose it.
- The last push date and the latest release date show whether someone still maintains the repo. `no-release` means the repo publishes no GitHub releases.
- Stars and downloads show how many people use it. Use no fixed thresholds. When two repos or packages do the same job, run both in one command and compare them field by field.

## Traps

- Without a logged-in `gh`, the script reads the GitHub API without a token. The limit is 60 calls an hour, and each repo costs 2. At the limit, a real repo shows `NOT-FOUND`.
- `NOT-FOUND` also means a wrong name. Check the spelling before you reject a package.

## More

- To find a CLI for a job, read [references/finding-tools.md](references/finding-tools.md).
- If `jq` is missing, read [references/setup.md](references/setup.md).
