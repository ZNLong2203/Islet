<p align="center">
  <img src="docs/icon.png" width="128" alt="Islet app icon">
</p>

<h1 align="center">Islet</h1>

<p align="center">
  <b>A free, open-source Dynamic Island for your MacBook notch.</b><br>
  Now Playing, quick notes, a file shelf and a focus timer, living in the space your notch already takes. Idles at ~0% CPU.
</p>

<p align="center">
  <a href="https://github.com/ZNLong2203/Islet/releases/latest"><img src="https://img.shields.io/github/v/release/ZNLong2203/Islet?label=download&color=ff5fa2&cacheSeconds=1800" alt="Latest release"></a>
  <a href="https://github.com/ZNLong2203/Islet/releases"><img src="https://img.shields.io/github/downloads/ZNLong2203/Islet/total?color=8a5cff&cacheSeconds=1800" alt="Downloads"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-111?logo=apple" alt="macOS 14+">
  <img src="https://img.shields.io/badge/Apple%20Silicon-native-111" alt="Apple Silicon">
  <a href="LICENSE"><img src="https://img.shields.io/github/license/ZNLong2203/Islet?color=2ea043" alt="MIT License"></a>
</p>

<p align="center">
  <a href="https://github.com/ZNLong2203/Islet/releases/latest/download/Islet.dmg"><b>⬇️ Download Islet.dmg</b></a>
  &nbsp;·&nbsp; <a href="https://znlong2203.github.io/Islet/">🌐 Website</a>
  &nbsp;·&nbsp; <a href="#homebrew">Homebrew</a>
  &nbsp;·&nbsp; <a href="#features">Features</a>
  &nbsp;·&nbsp; <a href="#faq">FAQ</a>
</p>

<p align="center">
  <img src="docs/screenshots/home.png" alt="Islet expanded under the MacBook notch, showing Now Playing controls and today's date">
</p>

## Features

### 🎵 Now Playing, from any app
Islet shows what's playing in Apple Music, Spotify, YouTube in any browser, podcasts and anything else that reports to macOS. You get album art with a matching glow, drag-to-seek and play/pause/skip controls. While music plays, the notch grows "wings" with the cover on one side and a visualizer tinted to the album colours on the other. Change tracks and the island briefly drops down to tell you what's next.

<p align="center">
  <img src="docs/screenshots/wings.png" alt="Compact live activity: album art left of the notch, animated visualizer right">
  <img src="docs/screenshots/peek-track.png" alt="Track change notification dropping down from the notch">
</p>

### 📝 Notes in the notch
Press **⌃⌥N** from any app and the island drops down with the cursor already in a scratchpad. Type, press **Esc**, and you're back where you were. Notes are saved automatically.

<p align="center"><img src="docs/screenshots/notes.png" alt="Quick notes scratchpad inside the notch"></p>

### 📥 File shelf, like Dropover
Park files, images, links and text on the notch while you switch apps or Spaces, then drag them wherever they need to go. There are five ways to put something on the shelf:

- **Drag it onto the notch.** The island opens by itself when you bring something to it.
- **Shake it.** Grab a file anywhere and shake it, and a drop zone appears right under your cursor, so you never have to carry it up to the notch.
- **Right-click → Add to Islet** in Finder (or **Finder → Services → Add to Islet**). The same entry saves selected text from any app as a snippet.
- **⌃⌥V** adds whatever is on the clipboard: files, an image, a link or text.
- **`open -a Islet file`** from a script.

Click a tile to select it, then drag the whole selection out at once. Share, AirDrop, copy or zip the selection (or everything, when nothing is selected) with the buttons on the right, or right-click an item for Open, Show in Finder, Share and more. Files stay where they are; the shelf only remembers them. Text, images and links you add are saved as real files, so they can be dragged out like anything else.

<p align="center"><img src="docs/screenshots/shelf-actions.png" alt="File shelf with five items, two selected, and buttons to share, AirDrop, copy and zip"></p>
<p align="center"><img src="docs/screenshots/dropzone.png" alt="The drop zone that appears next to the cursor when a dragged file is shaken" width="350"></p>

### 📁 New Folder Inside
Like Windows' *New → Folder*: right-click a folder in Finder and choose **Services → New Folder Inside**, and an "untitled folder" appears inside it, already selected so **Return** renames it. With a file selected, the new folder goes next to the file. Finder shows the entry at the bottom of the right-click menu, under *Services* when a folder has several (Terminal adds two of its own).

### ⏱ Focus timer
A Pomodoro timer with 5, 15, 25 and 45 minute presets. The countdown stays beside the notch while you work, and a chime sounds when time is up.

<p align="center">
  <img src="docs/screenshots/timer.png" alt="Focus timer with a progress ring">
  <img src="docs/screenshots/wings-timer.png" alt="Countdown shown next to the notch">
</p>

### 🔋 Live activities
The island pops out for a moment when you plug in or unplug the charger, when the battery drops to 20% or below, and when a timer finishes. Your calendar's next events sit next to the music.

<p align="center"><img src="docs/screenshots/charging.png" alt="Charging indicator beside the notch"></p>

### 🪶 Built to stay out of the way
The visualizer and scrolling titles run as Core Animation, so the system's render server animates them and Islet does no work per frame. Clicks anywhere outside the island go straight through to the menu bar. It needs no Accessibility or Screen Recording permission.

| State | CPU | Memory |
|---|---|---|
| Idle | 0.0% | ~15 MB |
| Music playing (visualizer running) | 0.0% | ~16 MB |
| Expanded, long title scrolling | ~0.4% | ~26 MB |

<sub>Measured with `top` on a 14" MacBook Pro running macOS 27.</sub>

## Install

### Download
1. Download **[Islet.dmg](https://github.com/ZNLong2203/Islet/releases/latest/download/Islet.dmg)** and drag **Islet** into **Applications**.
2. Open Islet. macOS will say it can't verify the developer because Islet isn't notarized yet (see the [FAQ](#faq)). Go to **System Settings → Privacy & Security**, scroll down and click **Open Anyway**. You only have to do this once.

   Or run this in Terminal instead:
   ```bash
   xattr -dr com.apple.quarantine /Applications/Islet.app
   ```

### Homebrew
```bash
brew tap znlong2203/islet https://github.com/ZNLong2203/Islet
brew install --cask znlong2203/islet/islet
```
Homebrew handles the Gatekeeper step for you and starts Islet right away. To update, run `brew upgrade --cask islet`.

Islet turns on **Launch at login** the first time it runs from Applications. You can switch it off from the ⚙️ menu.

**Requirements:** macOS 14 Sonoma or later on Apple Silicon. Macs without a notch get a floating island at the top centre of the screen.

## Usage

| Action | How |
|---|---|
| Open the island | Hover over the notch |
| Quick note from anywhere | **⌃⌥N**, then **Esc** to close |
| Put files on the shelf | Drag them onto the notch, shake them while dragging, or right-click → **Add to Islet** in Finder |
| Put the clipboard on the shelf | **⌃⌥V** |
| Open or close the shelf | **⌃⌥D** |
| Make a folder inside a folder | Right-click it in Finder → **Services → New Folder Inside** |
| Seek | Drag the progress bar |
| Open the playing app | Click the album art |
| Settings | ⚙️ in the top-right corner: haptics, shake to open the drop zone, remove from shelf after dragging out, launch at login, language (English / Tiếng Việt), quit |

## FAQ

**Why does macOS warn me when I open it?**
Apple only skips that warning for apps notarized under the paid Apple Developer Program. Islet is open source and ad-hoc signed, so you can read every line or build it yourself (see below). The Homebrew install removes the warning for you.

**How does it read Now Playing on macOS 15.4 and later?**
Since macOS 15.4, only Apple-signed processes may read the system's MediaRemote framework. Islet bundles [mediaremote-adapter](https://github.com/ungive/mediaremote-adapter), which runs inside `/usr/bin/perl` (an Apple binary) and streams Now Playing info back as JSON.

**Does it collect any data?**
No. Islet makes no network requests and has no analytics. Notes, shelf items and settings stay in your local preferences. Calendar access is optional and read-only.

**How is Islet different from NotchNook, Alcove or boring.notch?**
NotchNook and Alcove are polished paid apps. [boring.notch](https://github.com/TheBoredTeam/boring.notch) is a great open-source option with more features. Islet aims to be the lightweight one: a sub-1 MB download that idles at 0% CPU, with a global quick-notes shortcut.

**I don't see "Add to Islet" or "New Folder Inside" in Finder's right-click menu.**
They appear at the bottom of the menu, or under *Services* there, once Islet has run at least once. If it's missing, open Islet, then restart Finder (`killall Finder`). You can also switch it on under *System Settings → Keyboard → Keyboard Shortcuts → Services → Files and Folders*, and give it a shortcut there. Turning off services you never use (such as *New Terminal at Folder*) there brings Islet's entries out of the *Services* submenu.

**How do I uninstall it?**
Run `brew uninstall --zap --cask islet`, or quit Islet from ⚙️ and drag it to the Trash.

## Build from source

You need the Xcode Command Line Tools (`xcode-select --install`) and CMake (`brew install cmake`). Full Xcode isn't required.

```bash
git clone https://github.com/ZNLong2203/Islet.git && cd Islet
scripts/build-app.sh --run          # builds build/Islet.app and launches it
```

```
Sources/Islet/
  App/        entry point, SIGTERM handling, "Add to Islet" service
  Island/     NotchPanel (transparent window), NotchController (hover, click-through, hotkey, settings),
              IslandModel (state + sizing), NotchShape, NotchGeometry, DropZonePanel (shake-to-drop)
  Services/   NowPlaying, Battery (IOKit), Calendar (EventKit), Shelf, Notes, FocusTimer, HotKey (Carbon), ShakeDetector
  Views/      root view, compact wings + peeks, expanded tabs, shared components
Resources/    Info.plist, app icon, en/vi localizations
scripts/      build-app.sh, release.sh, make-icns.sh
```

A debug build listens for the distributed notification `io.github.znlong2203.islet.debug`. You can drive the island from a script with these commands:
- `expand:<tab>`
- `collapse`
- `peek:<power|low|timer|track>`
- `shelf-add:<path>`, `shelf-select:<names>`, `shelf-zip`, `shelf-clear`, `dropzone`
- `timer:<min>`
- `media:<json>`
- `lang:<system|en|vi>`

The screenshots above were made that way.

To publish a release, run `scripts/release.sh 0.2.0`. It builds the app, uploads the DMG and zip to GitHub Releases and bumps the Homebrew cask.

## Roadmap

- [ ] Volume and brightness HUD replacement
- [ ] AirPods and Bluetooth connection activity
- [ ] Clipboard history tab
- [ ] Camera mirror for a quick check before calls
- [ ] CPU and RAM live activity
- [ ] A notch pet whose eyes follow your cursor

Ideas and pull requests are welcome. Open an issue first for anything big.

## Contributing translations

Islet ships in English and Vietnamese. To add a language, copy `Resources/vi.lproj` to `Resources/<code>.lproj`, translate the strings and add the code to `CFBundleLocalizations` in `Resources/Info.plist`.

## License

[MIT](LICENSE) © ZNLong2203.
Islet bundles [mediaremote-adapter](https://github.com/ungive/mediaremote-adapter) (BSD 3-Clause). Its license ships inside the app at `Contents/Resources/ThirdPartyLicenses/`.
Islet is not affiliated with Apple. "Dynamic Island" is a trademark of Apple Inc.
