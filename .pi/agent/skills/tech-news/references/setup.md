# Install the news CLIs

Read this only when `techmeme-pp-cli`, `arxiv-pp-cli` or `digg-pp-cli` is missing, or when you need more than the three commands in `SKILL.md`. Ask the user before you install anything.

## Install a missing CLI

```bash
npx -y @mvanhorn/printing-press-library install <name>
```

- `<name>` is `techmeme`, `arxiv` or `digg`.
- The installer is the same on macOS and on Linux. It builds the binary with `go install`.
- It needs the Node.js version in `npm view @mvanhorn/printing-press-library engines`, and a current Go from `https://go.dev/dl/`.
- On Linux, do not use the distribution's `golang-go` package, which is too old. Download the Go tarball from `https://go.dev/dl/` instead:

  ```bash
  curl -fsSL "https://go.dev/dl/$(curl -fsSL 'https://go.dev/VERSION?m=text' | head -1).linux-amd64.tar.gz" | tar -C /usr/local -xz
  export PATH=/usr/local/go/bin:$PATH
  ```

  Use `linux-arm64` on ARM. Writing to `/usr/local` needs root. Without root, run the same command with `tar -C "$HOME/.local"`, and add `$HOME/.local/go/bin` to `PATH`.
- It writes the binary to `$HOME/.local/bin`. If that folder is not on `PATH`, run `export PATH="$HOME/.local/bin:$PATH"`. `--bin-dir <folder>` writes to another folder.
- It also installs a fuller skill for that CLI. `--cli-only` skips the skill.

## Get the full upstream skill only

Each CLI has a longer upstream skill with more commands and recipes:

```bash
npx skills add mvanhorn/printing-press-library/cli-skills/pp-<name> --yes --global
```

Each CLI also explains itself: `<cli> --help`, `<cli> <command> --help`, and `<cli> doctor` for a health check.
