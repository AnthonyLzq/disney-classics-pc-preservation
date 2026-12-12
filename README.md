# Disney Classics PC Preservation — Guides & Configs

Compatibility-engineering documentation for two Disney/Eurocom classics —
**Hercules Action Game** (1997) and **Tarzan Action Game** (1999) — verified
playable on modern Windows (ROG Ally X handheld, 1920x1080 @ 120 Hz, Windows 11
26H2).

**Download:** [Archive.org item](https://archive.org/details/disney-classics-pc-preservation-pack) (installers + full CD image, with this same documentation set inside).

The installers and the full CD image live in the
[Disney Classics PC Preservation Pack](https://archive.org/details/disney-classics-pc-preservation-pack)
on Archive.org, together with this same documentation set.

## Contents

- `preservation-guides/` — per-game guides (source, problems-and-fixes table,
  final configuration, notes) plus this index; the Steam Input layout
  screenshots live in `preservation-guides/layouts/`, and the direct-import
  Steam Input layout files (`.vdf`) in `preservation-guides/steam-layouts/`.
- `configs/` — ready-to-use text configuration presets, with the exact
  destination of every file on a fresh install (see `configs/README.md`).
- `CHECKSUMS.txt` — SHA-256 of the two distributed pack files, using their
  original distribution filenames.

## Distributed files (verified on Archive.org)

| File | Size | SHA-256 (see `CHECKSUMS.txt`) | Direct download |
|---|---|---|---|
| Hercules (1997) GOG setup | 380,587,496 B | md5 `e900c7da6952006fbac6ba3fcc45e8e0` | [01_...GOG-Setup.exe](https://archive.org/download/disney-classics-pc-preservation-pack/01_Disneys-Hercules-Action-Game_Win_EN_GOG-Setup.exe) |
| Tarzan (1999) full CD image ZIP | 692,709,200 B | md5 `72ef740d6212c75f4cc2ca1edc136607` | [02_...ISO-Version.zip](https://archive.org/download/disney-classics-pc-preservation-pack/02_Disneys-Tarzan-Action-Game_Win_EN_ISO-Version.zip) |

Both files were uploaded from checksum-verified sources (the Hercules md5 is
identical to its source Archive.org item; the Tarzan BIN inside matches the
verified live installation copy, SHA-256
`F71715F77C201B212943C5E0CD7A19FA54EB6D111155EBAEF7DC1F260010F220`).

## The two games

| Game | Engine | Approach |
|---|---|---|
| Hercules (1997) | custom Disney Interactive (DirectDraw era) | own wrappers, silent GOG install, Steam Input keyboard layout |
| Tarzan (1999) | custom Eurocom (Glide / D3D6 / software) | dgVoodoo Glide fullscreen + **full redbook CD-DA restoration** via a virtual CD-ROM stack + old DirectSound fix for cinematics + Steam Input keyboard layout |

Tarzan is the deeper restoration: its music plays from **redbook CD-DA through
MCI**, so the preservation centers on a virtual CD-ROM stack. A data-only disc
image exposes a single-track TOC (no music); WinCDEmu also exposes a
single-track TOC for CUE/BIN images; **Daemon Tools Lite** exposes the full
21-track TOC with redbook playback emulation — the original soundtrack plays in
full. The startup "crash" turned out to be an in-game RECOVERY MODE screen (a
crash-state flag in the binary config, cleared by a clean exit), not a crash at
all.

## Credits

- **dgVoodoo2** — Dege (Glide/D3D wrapper family)
- **The old `dsound.dll` cinematic-sound fix** — distributed through
  MyAbandonware's fix page for this game (`p73f`)
- **Daemon Tools Lite** — the virtual CD-ROM stack that exposes a full
  audio-CD table of contents with redbook playback emulation
- **Per-game research** — PCGamingWiki community

All rights to the games remain with their respective holders (Disney Interactive,
Eurocom); this repository documents compatibility engineering for copies their
owners already have.

## License

The documentation of this repository (guides, README, checksums and
configuration presets) is under **CC-BY-SA-4.0** (full text in `LICENSE`):
share and adapt freely with attribution and the same license.

Third-party content distributed through the Archive.org item (the GOG installer
and the full CD image of the games) remains the property of its respective
authors (Disney Interactive, Eurocom), is redistributed with credit for
preservation purposes, and is not covered by this license.
