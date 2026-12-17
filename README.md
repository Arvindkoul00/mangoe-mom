<p align="center">
  <img src="branding/mangoe-mom-icon.png" width="128" alt="Mangoe MOM icon" />
</p>

# Mangoe MOM

**Mangoe MOM** is a free, offline, cross-platform speech-to-text desktop app.
Press a shortcut, speak, and your words are typed into whatever app you're in —
all transcription happens locally on your computer; audio is never uploaded.

Mangoe MOM is a rebranded fork of [Handy](https://github.com/cjpais/handy) by
CJ Pais (MIT licensed). See [Credits](#credits).

## How it works

1. **Press** a configurable keyboard shortcut to start/stop recording (or hold it for push-to-talk).
2. **Speak** — Silero VAD filters out silence.
3. **Release** — a local model (Whisper, Parakeet, Moonshine, SenseVoice, Canary, …) transcribes your speech.
4. **Get** the text pasted straight into the app you were using.

## Tech stack

- **Desktop shell:** [Tauri 2](https://tauri.app) (Rust backend + React/TypeScript/Tailwind frontend)
- **Speech recognition:** `transcribe-cpp` (ggml/GGUF models, GPU via Metal/Vulkan)
- **VAD:** Silero VAD v6
- **Audio:** `handy-recorder`, `rodio`

## Quick start (development)

Prerequisites: [Rust](https://rustup.rs/) (stable), [Bun](https://bun.sh/),
CMake and the [Tauri prerequisites](https://tauri.app/start/prerequisites/) for
your OS. Full per-platform details are in [BUILD.md](BUILD.md).

```bash
bun install
```

```bash
mkdir -p src-tauri/resources/models
curl -L -o src-tauri/resources/models/silero-vad-v6.2-F32.gguf https://huggingface.co/handy-computer/silero-vad-v6.2-gguf/resolve/main/silero-vad-v6.2-F32.gguf
```

```bash
bun run tauri dev
```

Build installers for your current platform:

```bash
bun run tauri build
```

## CLI

```bash
mangoe-mom --toggle-transcription   # start/stop recording on the running instance
mangoe-mom --cancel                 # cancel the current operation
mangoe-mom --start-hidden           # launch without showing the window
mangoe-mom --no-tray                # launch without a tray icon
mangoe-mom --debug                  # verbose logging
```

## Branding

| What                 | Where                                                                                                              |
| -------------------- | ------------------------------------------------------------------------------------------------------------------ |
| App name / bundle id | `src-tauri/tauri.conf.json` (`Mangoe MOM`, `com.mangoe.mom`)                                                       |
| App icon source      | `branding/mangoe-mom-icon.svg` → regenerate with `bunx tauri icon branding/mangoe-mom-icon.png -o src-tauri/icons` |
| Tray icon source     | `branding/mangoe-mom-tray.svg` (PNGs in `src-tauri/resources/`)                                                    |
| Brand colors         | `src/styles/theme.css` (`--*-color-logo-primary`, mango orange)                                                    |
| Wordmark / glyph     | `src/components/icons/MangoeTextLogo.tsx`, `MangoeGlyph.tsx`                                                       |

## Releases & auto-update

Auto-update points at this repository's GitHub Releases
(`src-tauri/tauri.conf.json` → `plugins.updater`). Before publishing signed
updates you must generate **your own** updater key pair and replace the
`pubkey` there:

```bash
bunx tauri signer generate -w ~/.tauri/mangoe-mom.key
```

Then set `bundle.createUpdaterArtifacts` back to `true` and provide
`TAURI_SIGNING_PRIVATE_KEY` when building. Windows code signing and the
upstream CI workflows were intentionally removed; add your own as needed.

## Troubleshooting

Platform notes (Linux/Wayland, macOS permissions, Windows admin apps, manual
model installation, etc.) are inherited from upstream — see
[docs/UPSTREAM_HANDY_README.md](docs/UPSTREAM_HANDY_README.md). Wherever it
says "Handy", read "Mangoe MOM" (environment variables keep the `HANDY_`
prefix).

## Credits

Mangoe MOM is based on [Handy](https://github.com/cjpais/handy)
(upstream commit `da0efb5`), © 2025 CJ Pais, released under the MIT License.
Speech models are downloaded from the upstream Handy model hosting / Hugging
Face. If you find this useful, consider
[supporting the original project](https://handy.computer/donate).

## License

MIT — see [LICENSE](LICENSE).
