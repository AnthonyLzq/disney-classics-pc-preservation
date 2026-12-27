# Disney Classics — preservation guides

Compatibility-engineering guides for two Disney/Eurocom classics, verified
playable on modern Windows (ROG Ally X handheld, 1920x1080 @ 120 Hz, Windows 11
26H2). The installers and the full CD image live in the
[Disney Classics PC Preservation Pack](https://archive.org/details/disney-classics-pc-preservation-pack)
on Archive.org; the portfolio version of this same documentation set lives at
the site's [Video Game Preservation](https://anthonylzq.dev/preservation)
section.

## Guides

| Game | Guide | Headline result |
|---|---|---|
| Disney's Hercules Action Game (1997) | [hercules-action-game.md](hercules-action-game.md) | DirectDraw-era engine with its own wrappers; silent GOG install; Steam Input keyboard layout |
| Disney's Tarzan Action Game (1999) | [tarzan-action-game.md](tarzan-action-game.md) | Glide fullscreen via dgVoodoo + **full redbook CD-DA music restored** through a virtual CD-ROM stack + old DirectSound fix |

## Steam Input layouts

Every game in the collection is played from the handheld, so the keyboard the
games read is produced by Steam Input from the ROG Ally X controller. The
layouts are shared with the Steam community through the game's
**Controller Settings → Load new Layout → Community Layouts** browser
(non-Steam games have no Workshop page), and the direct-import `.vdf` files
ship in `steam-layouts/`.

The shared Hercules layout is older than the `.vdf` file in this repository;
use the file for the current bindings.

| Game | Screenshot | Import file |
|---|---|---|
| Hercules | [layouts/hercules.png](layouts/hercules.png) | [steam-layouts/hercules - xbox rog ally x_0.vdf](steam-layouts/hercules%20-%20xbox%20rog%20ally%20x_0.vdf) |
| Tarzan | [layouts/tarzan.png](layouts/tarzan.png) | [steam-layouts/tarzan - xbox rog ally x_0.vdf](steam-layouts/tarzan%20-%20xbox%20rog%20ally%20x_0.vdf) |
| (HP4, same collection) | [layouts/hp4.png](layouts/hp4.png) | re-exportable from Steam (see the HP repository) |
