# Mangoe MOM — Windows offline install

Mangoe MOM transcribes speech fully offline. Only **building** the installer
needs internet (once). After that, the installer and a speech model can be
copied to any Windows PC with no internet.

## Sharing with other people (no coding tools needed)

Run the **Build Windows installer** workflow (Part A, option 1) and download
the artifact **Mangoe-MOM-Windows-Offline**. That zip contains the installer,
a speech model and `Install Mangoe MOM.bat`. Send that zip to anyone: they
unzip it and double-click `Install Mangoe MOM.bat` — no internet, IDE or
developer tools required. Instructions for them are in its `README.txt`.

The rest of this guide is for building and installing by hand.

## Part A — Build the installer (on a PC with internet, once)

Pick **one** option.

### Option 1: GitHub builds it for you (easiest)

1. Create a new GitHub repository and upload the contents of `mangoe-mom.zip`.
2. Open **Actions** → **Build Windows installer** → **Run workflow**.
3. When it finishes (30–60 min), open the run and download the artifact
   **mangoe-mom-windows-x64**. It contains:
   - `Mangoe MOM_<version>_x64-setup.exe` (recommended)
   - `Mangoe MOM_<version>_x64_en-US.msi`

### Option 2: Build on your own Windows PC

Install these (defaults are fine):

1. **Visual Studio 2022 Build Tools** with the workload
   **"Desktop development with C++"**:
   `winget install Microsoft.VisualStudio.2022.BuildTools`
   (then tick the workload in the Visual Studio Installer)
2. **Rust**: `winget install Rustlang.Rustup`
3. **Bun**: `powershell -c "irm bun.sh/install.ps1 | iex"`
4. **CMake**: `winget install Kitware.CMake`
5. **Vulkan SDK** (GPU acceleration): https://vulkan.lunarg.com/sdk/home
6. **Git**: `winget install Git.Git`

Close and reopen PowerShell, unzip `mangoe-mom.zip` to a **short path**
(for example `C:\src\mangoe-mom`), then:

```powershell
cd C:\src\mangoe-mom
bun install
bun run tauri build
```

The installers appear in:

- `src-tauri\target\release\bundle\nsis\` (setup `.exe`)
- `src-tauri\target\release\bundle\msi\` (`.msi`)

If the build complains about SPIRV-Headers, see `BUILD.md` (Windows section).

## Part B — Download a speech model (on a PC with internet)

Download **one** model file in a browser and keep the exact filename:

| Model                                       | Size   | Link                                                                                                                |
| ------------------------------------------- | ------ | ------------------------------------------------------------------------------------------------------------------- |
| Parakeet Unified EN (English, recommended)  | 731 MB | https://huggingface.co/handy-computer/parakeet-unified-en-0.6b-gguf/resolve/main/parakeet-unified-en-0.6b-Q8_0.gguf |
| Whisper Small (multilingual, lighter)       | 487 MB | https://blob.handy.computer/ggml-small.bin                                                                          |
| Whisper Medium (multilingual)               | 492 MB | https://blob.handy.computer/whisper-medium-q4_1.bin                                                                 |
| Whisper Large v3 Turbo (multilingual, best) | 1.6 GB | https://blob.handy.computer/ggml-large-v3-turbo.bin                                                                 |

Copy the installer (`.exe`) and the model file to a USB drive.

## Part C — Install on the offline PC

1. Run `Mangoe MOM_<version>_x64-setup.exe`.
   - The installer is unsigned: if SmartScreen appears, click
     **More info → Run anyway**.
   - Tick **Portable mode** only if you want everything (including models)
     kept in one folder, e.g. on a USB drive.
2. Start **Mangoe MOM** once, then quit it (right-click the mango tray icon →
   Quit). This creates its data folder.
3. Open PowerShell and create the models folder:

   ```powershell
   New-Item -ItemType Directory -Force -Path "$env:APPDATA\com.mangoe.mom\models"
   ```

   (Portable mode: use the `Data\models` folder next to `Mangoe MOM.exe`
   instead.)

4. Copy the model file into that folder **without renaming it**:

   ```powershell
   Copy-Item "E:\parakeet-unified-en-0.6b-Q8_0.gguf" "$env:APPDATA\com.mangoe.mom\models\"
   ```

   (Replace `E:\` with your USB drive.)

5. Start Mangoe MOM → **Settings → Models**. The model shows as downloaded;
   select it.
6. Pick a keyboard shortcut, click into any app (Notepad, Word, browser…),
   hold the shortcut, speak, release — the text is typed in.

## Troubleshooting

- **Model not listed**: check the filename is unchanged and the file is
  directly inside `models\` (not in a subfolder), then restart the app.
  Settings → About shows the exact app data folder.
- **Can't paste into an app running as administrator**: run Mangoe MOM as
  administrator too, or copy the text from History.
- **App won't start on an old PC**: the installer bundles the Visual C++
  runtime; if it still fails, install the "Microsoft Visual C++
  Redistributable (x64)" from a USB copy.
