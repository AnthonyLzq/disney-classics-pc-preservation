# Disney Classics — per-game configuration presets

Layer 1 of the three-layer preservation stack: the exact text configuration
files from the verified ROG Ally X installation. Text-only, so they version
cleanly in this repository. Binaries (installers, the full CD image, the old
`dsound.dll` fix) belong to the Archive.org layer — see `preservation-guides/`
for the full per-game documentation and `CHECKSUMS.txt` at the repository root
for the distributed-file SHA-256 hashes.

## Where each file goes on a fresh install

| Game | Files here | Destination |
|---|---|---|
| Hercules — Action Game (1997) | *(none)* | The GOG build ships its own `ddraw.dll` / `winmm.dll` wrappers; all settings live in the registry (`HKLM\SOFTWARE\WOW6432Node\Disney Interactive\Hercules\1.00`) and in the in-game options menu (F2). No text presets needed. |
| Tarzan — Action Game (1999) | `tarzan/dgVoodoo.conf` | Game root (`Games\Tarzan\`) — Glide fullscreen output (Glide tab resolution 1280x720, `FullScreenMode=true`, `ScalingMode=stretched`) |

## Tarzan launch/mount helpers (text, PowerShell)

The verified launch flow on the handheld is Steam → shortcut → `tarzan.exe`
directly (a `bat → ps1 → exe` chain breaks Steam's process tracking and the
Steam Input hook never reaches the game). The helper scripts are for the CD
mount step and the fallback launch:

| File | Purpose |
|---|---|
| `tarzan/MontarCD.ps1` | Unmounts everything, creates one virtual drive, mounts `TARZANAG.cue`, verifies the `TARZANAG` label; logs to `mount.log` |
| `tarzan/MontarCD.bat` | Two-line wrapper to run the ps1 (Steam shortcut "Tarzan - Montar CD") |
| `tarzan/CDLAUNCH.ps1` | Fallback launcher: mounts the CD, starts `tarzan.exe` with `-Wait`, unmounts on exit; logs to `launch.log` |

They call `DTCommandLine.exe` from Daemon Tools Lite (see the Tarzan guide for
the exact command set). The binary config `tarzan.cfg` is written by the game
itself — it is not distributed here.
