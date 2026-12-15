# Find a CLI for a job

Read this when the user needs a tool for a job and names none. Check each match with `scripts/repo-vitals.sh` before you suggest it. Ask the user before you install anything.

## Search a catalog of agent CLIs

```bash
curl -s 'https://clis.dev/api/search?q=<term>' | jq -c '.clis[] | {slug, install, verified, stars}'
```

- Each line names a CLI, its install command, whether the catalog verified it, and its stars.

## Search the Printing Press library

```bash
npx -y @mvanhorn/printing-press-library search <term>
```

- Each result gives the CLI name and its install line.
- To install one, run `npx -y @mvanhorn/printing-press-library install <name>`. It builds with Go.
