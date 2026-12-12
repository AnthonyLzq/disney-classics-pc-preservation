# Disney's Hercules Action Game (PC, 1997): working configuration

**Engine:** custom Disney Interactive engine (DirectDraw era, DirectSound audio)
· **Tested on:** ROG Ally X, Windows 11 26H2, 1920x1080 @ 120 Hz ·
**Playable: yes, with a Steam Input keyboard layout**

Same engine family and developer (Eurocom) as Disney's Tarzan Action Game: a
custom DirectDraw-era renderer with its own `ddraw.dll` / `winmm.dll` wrappers
shipped in the game folder, DirectSound-era audio, DirectInput keyboard input,
and an in-game options menu with a keyboard bindings screen. No CD check and no
redbook audio: the GOG-era build starts directly.

## Source used

Archive.org item `setup_disneys_hercules_action_game_1.0_28646`: the GOG
installer `setup_disneys_hercules_action_game_1.0_(28646).exe`,
380,587,496 bytes, English, malware-checked. MyAbandonware blocks this title
(the game is still sold in some regions), so the download comes from
Archive.org instead.

## Install

Inno Setup (GOG build), fully silent:

```
setup_disneys_hercules_action_game_1.0_(28646).exe /VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP- /CLOSEAPPLICATIONS /DIR="..."
```

Result: 208 files, ~400 MB. Key files: `hercules.exe` (282 KB),
`HERCULES.FS` (46.9 MB packed data) and the game's own `ddraw.dll` /
`winmm.dll` wrappers. The uninstaller is registered under
`HKLM\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\1117508714_is1`.

## Problems and solutions

| Problem | Cause | Fix |
|---|---|---|
| Crash dialog right after the installer finishes (`setup.tmp`, `0xc000041d` / `0xc0000005`) | The installer's post-install step notifies GOG Galaxy (`GALAXYClientService`) | Ignore: the install is already complete and the registry keys are written |
| The gamepad does nothing in menus | The game reads DirectInput keyboard; the ROG Ally X pad is XInput | Steam Input keyboard layout (below) |
| Launching over SSH opens an invisible window | SSH lands in session 0, which has no interactive desktop | Launch from Steam (session 1) |

## Video

No fixes needed: the game ships its own DirectDraw wrappers and reaches the
main menu natively at the desktop resolution. No CD is required and the music
is not redbook, so there is nothing to mount.

## Community layout (shared)

The complete layout is shared with the Steam community through the same flow as
the rest of the collection: in Steam, open the game's **Controller Settings →
Load new Layout → Community Layouts** (non-Steam games have no Workshop page,
so that client-side browser is where these layouts are discoverable).

![Steam Input layout for Disney's Hercules](/layouts/hercules.png)

Keyboard outputs only (the game is blind to gamepad devices):

| Ally X control | Output | Action |
|---|---|---|
| A | Keyboard X | Jump |
| X | Keyboard Z | Sword attack |
| B | Keyboard C | High throw |
| Y | Keyboard D | Low throw |
| Left stick + D-pad | Arrow Keys | Move / menus |
| RT | Keyboard Enter | Confirm / start |
| LT | Keyboard Escape | Back / skip |
| Select | Keyboard F2 | In-game options menu |

## Notes

- The registry `Config` value under
  `HKLM\SOFTWARE\WOW6432Node\Disney Interactive\Hercules\1.00` stores the
  current bindings as VK codes in the Eurocom action order
  (UP/DOWN/LEFT/RIGHT/JUMP/POUND/HIGH THROW/LOW THROW/NEXT/PREV/SWIPE/STAB/STATUS,
  `0` = unassigned): arrows + **X** (jump), **Z** (pound), **C** (high throw),
  **D** (low throw), **S** (next weapon). The same ordering trick reads the
  bindings of other Eurocom-era Disney titles without launching the game.
- The in-game options menu opens with **F2 from the main menu** only — it is
  ignored while an intro cinematic is playing.
