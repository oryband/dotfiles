---
name: media-summary
description: "Transcribes or summarizes a YouTube video, podcast, audio file or long web page with the summarize CLI. Use for a media link or subtitles. Keywords - transcript, youtube, podcast"
license: MIT
compatibility: Needs the summarize CLI and network access. yt-dlp is optional, for subtitle files.
---

# Media summary

Get the text of a video, a podcast, an audio file or a long web page.

For one normal web page or a PDF at a URL, use the harness's own fetch tool if it has one. Use this skill for a transcript, for audio and video, and when that tool fails on a page.

## Default: extract the text

```bash
summarize "<url or file>" --extract --plain --metrics off
```

- For a video or a podcast, it prints a few metadata lines, then `Transcript:` and the text. For a web page, it prints the main text.
- Add `--timestamps` to get a time in front of each transcript line.
- Read the output and write the summary yourself. This path needs no API key and no second model.

## Traps

- Without `--cli` or `--model`, `summarize` without `--extract` can print the extract and exit 0. Its stderr then says `no model` or `short content`.
- A media file with no published captions needs a transcriber. Read [references/models.md](references/models.md) first. For a local file, this can upload the audio to a cloud service.

## Subtitles as a file

```bash
yt-dlp --skip-download --write-auto-subs --sub-langs en -o '%(id)s' "<video url>"
```

It writes `<id>.en.vtt` to the current folder. For `.srt`, add `--convert-subs srt`, which needs ffmpeg.

## More

- If the text is too long for your context, read [references/models.md](references/models.md). It shows how `summarize` makes the summary with a model.
- If `summarize` or `yt-dlp` is missing, read [references/setup.md](references/setup.md).
