# Install summarize and yt-dlp

Read this only when `summarize` or `yt-dlp` is missing. Ask the user before you install on their own machine.

| Tool | macOS | Linux or a cloud sandbox |
| --- | --- | --- |
| `summarize` | `brew install summarize` | `npm install --global @steipete/summarize`, or run it once with `npx -y @steipete/summarize`. It needs the Node.js version in `npm view @steipete/summarize engines`. |
| `yt-dlp` | `brew install yt-dlp` | `pip install yt-dlp`. If pip is missing, run `apt-get update && apt-get install -y python3-pip` first. If pip says `externally-managed-environment`, add `--break-system-packages`. |

- Check the install with `summarize --version` and `yt-dlp --version`.
- `ffmpeg` is optional for `summarize`, which uses its own copy. `yt-dlp --convert-subs srt` needs it: `brew install ffmpeg` or `apt-get install -y ffmpeg`. Without ffmpeg, yt-dlp writes `<id>.en.vtt`.
