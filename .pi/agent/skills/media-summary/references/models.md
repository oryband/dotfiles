# Let summarize make the summary, or transcribe audio

Read this when the extracted text is too long for your context, or when a media file has no published captions.

## Make the summary with a model

1. Run `summarize status`. It lists the model providers that work on this machine, for example `Pi CLI: available`.
2. If it lists a CLI provider, pass that provider to `--cli`:

   ```bash
   summarize "<url or file>" --cli <provider> --length medium --force-summary --plain --metrics off
   ```

   `summarize --help` lists the provider names under `--cli`.
3. If it lists no CLI provider, set one API key and name the model:
   - `--model anthropic/<model id>` with `ANTHROPIC_API_KEY`
   - `--model openai/<model id>` with `OPENAI_API_KEY`
   - `--model google/<model id>` with `GEMINI_API_KEY`

- `--length` takes `short`, `medium`, `long`, `xl`, `xxl` or a character count such as `20k`.
- Keep `--force-summary`. Without it, a short input returns the extract and no summary.
- `--max-output-tokens 2k` caps the length of the model's answer.

## Transcribe audio or video with no captions

`summarize` takes a published transcript or captions first. When there are none, it transcribes the file. It tries local models and cloud services. `summarize transcriber --help` prints the order in which it tries them.

- With an API key for one of those services, the default command in `SKILL.md` uploads the audio to that service. For a local file, ask the user first.
- Without a key, `summarize transcriber setup --model parakeet` prints the environment variables for a local ONNX model. It needs the `sherpa-onnx` binary and a large model download, so ask the user first.
