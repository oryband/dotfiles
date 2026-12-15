# Install the tools that repo-vitals.sh uses

Read this only when the script says that `jq` is missing, or when you want `gh` for a higher GitHub limit.

| Tool | macOS | Linux or a cloud sandbox |
| --- | --- | --- |
| `jq` (required) | `brew install jq` | `apt-get update && apt-get install -y jq`. Without root, download `https://github.com/jqlang/jq/releases/latest/download/jq-linux-amd64` (or `-arm64`) into a folder on `PATH` and make it executable. |
| `gh` (optional) | `brew install gh` | the steps at `https://github.com/cli/cli/blob/trunk/docs/install_linux.md` |

- After you install `gh`, run `gh auth login`.
- `bash` and `curl` come with macOS and with most Linux images.
