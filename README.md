# Burl

See what fills your disk, ring by ring. Burl scans a disk or folder and draws it like the cross-section of a tree: each ring is one folder deeper, and each arc is as wide as the space it takes.

![The ring map of a home folder](screenshots/map.png)

![Identical files, in the light theme](screenshots/copies.png)

- **Colour by folder, kind or age.** Age shows at a glance what you haven't touched in years.
- **Grew** compares each scan with an earlier one and shows the new or bigger things behind the change.
- **Copies** finds files over 1 MB with exactly the same contents, keeps the oldest of each, and never lets you throw away the last one.
- **Quick wins** lists caches, build output, installed packages, installers and old downloads, each with the reason it's there. One click sets aside everything that can be made again.
- **Search** covers every file and folder in the scan, narrowed by kind, size or age.
- **Hidden space**: when the disk says more is used than Burl can find, it shows the gap and the likely reasons.
- **Light and dark**, following your computer or set by you.
- **Nothing is deleted.** Burl moves things to your Trash after you confirm, and Undo puts them back. Space comes back when you empty the Trash.

## Build

You need [Blood](https://github.com/anomalyco/blood) 0.0.27.

**macOS** (with Xcode's command line tools):

```sh
sh mac/bundle.sh && open Burl.app
```

That makes `Burl.app`, signed for your own Mac only. To give it to other people, set `BURL_SIGN_ID` to your Apple Developer ID and notarise the result.

**Linux** needs Clang 19 or newer, a Vulkan driver, the development packages for Wayland, XCB, xkbcommon, FreeType, HarfBuzz and Fontconfig, and [wgpu-native](https://github.com/gfx-rs/wgpu-native/releases) v29 with its headers in `/usr/local/include/webgpu` and its library in `/usr/local/lib`. Then:

```sh
blood build burl.main -o burl && ./burl
```

Pass a folder to scan it straight away: `./burl ~/Downloads`.

On macOS, give Burl Full Disk Access in System Settings, under Privacy & Security, or some folders can't be read. The top bar says how many were skipped.

## Using it

| Do this | To |
|---|---|
| Click an arc or a row | Look inside |
| Click the middle, or press ← or Backspace | Go up |
| Press ↑ ↓, then → | Pick a row, then open it |
| Right-click an arc or a row | Open its menu: look inside, preview, show in Finder, copy the path, set aside |
| Press Space on a row | Set it aside |
| Press ⌘Y or Ctrl+Y | Quick Look the file you're pointing at (on Linux, open it) |
| Press Ctrl+Z or ⌘Z | Undo the last move to the Trash |
| Press Ctrl+R or ⌘R | Scan again |

## Clean up

**Clean up…** on the start screen looks in the places where clutter is known to collect, which takes a few seconds, and sorts what it finds:

- **Safe to clean** is ticked for you: app caches, logs, Xcode build output, and packages from npm, Gradle and Cargo. Apps make or fetch these again.
- **Worth a look** isn't ticked: tools and models that you may have to install again, Xcode's device files and archives, installers and old files in Downloads, and anything that belongs to an app that's open.

Like everything else, it goes to the Trash after you confirm, and Undo puts it back. Burl leaves out macOS's own caches, simulators, virtual machines, Docker and downloaded AI models, because removing those by hand can break something. For leftovers inside your projects, such as `node_modules`, scan a folder and open **Quick wins**.

## While it scans

Each ring is one of the five biggest folders in the place you're scanning, with the biggest on the outside, and one more for everything else. It fills as Burl reads that folder, in the colour the folder has on the map. The first time you scan somewhere, Burl doesn't know the sizes yet, so the rings turn and it says which folder it's reading. A first scan of the whole computer fills them against the disk's used space instead.

## Cores

A scan uses every core unless you choose fewer on the start screen. That's also the recommendation: the scan ends sooner and takes about the same total work. On a 4-core Linux machine with 229,000 items and an empty file cache:

| Cores | Scan time |
|---|---|
| 1 | 2.5 s |
| 2 | 1.5 s |
| 3 | 1.1 s |
| 4 | 0.9 s |

Choose fewer if you want the rest of the computer to stay responsive during a big scan. The most it uses is 32.

## What it keeps

Burl writes one small list per scanned disk or folder, at most once a day: the path and size of everything over 1 MB, and how many items there were in all and in the five biggest folders. It keeps the last six. **Grew** compares with them, and the newest tells the scan how full to draw each folder's ring. They stay on your computer, in `~/Library/Application Support/Burl` on macOS or `~/.local/share/burl` on Linux. Delete the folder whenever you like.

## Limits

- Burl stays on the disk you scan and doesn't cross into others.
- Things on another disk go to that disk's own Trash. If it doesn't have one you can use, Burl leaves them where they are and says so.
- It refuses to move system folders, your home folder, and the main folders in it, such as Documents.

## Working on it

`blood test` runs the tests, and `blood check` and `blood lint` check the code. `app.blood` holds the state and what each action does, `view.blood` draws it, `rings.blood` works out the map, and `trash.blood` is the only file that moves anything.

The scanner in `vendor/bdu` comes from Blood's own `bdu` (MIT).
