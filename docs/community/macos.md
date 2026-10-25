# Running the WildStar client on a Mac (draft)

Status: **UNTESTED draft.** Nobody has run this on a Mac yet. Everything below is research and educated
guesses, built on the recipe that works on Linux ([linux-client.md](linux-client.md)). Each guess is marked
**(guess)**. The "Test sheet" at the end says what to try and what to report.

You need your own, already installed WildStar client (the folder with `Client64/WildStar64.exe`). Nothing here
ships or downloads the game. `<server>` is the address of the Bezgelor server you test against.

## The three paths, and what is open source

The client is a Windows program, so on a Mac it runs inside Wine, with Direct3D 11 translated to Metal
(directly, or through Vulkan on Metal). The paths differ in what does the translating:

| Path | Cost | Open source? | Direct3D 11 layer |
|---|---|---|---|
| **1. Open source** (try first) | Free | Yes, all of it: Wine (LGPL), Gcenx's Wine builds (Wine's licence), DXVK (zlib), MoltenVK (Apache 2.0), DXMT (LGPL). The Gcenx builds bundle some third-party libraries under their own licences | DXVK over MoltenVK; or DXMT (D3D11 straight to Metal, Apple Silicon only) |
| **2. CrossOver** (supported option) | Paid, 14-day free trial; check the CodeWeavers store for the price | Partly: built on open-source Wine, plus CodeWeavers' own additions and an Apple-derived D3DMetal; the app as a whole is commercial. The project will help with problems on this path | D3DMetal 3.0 or DXMT, per bottle |
| **3. Game Porting Toolkit** | Free | **No.** Wine in it is open source, but D3DMetal is Apple's closed-source library under Apple's licence: you must accept Apple's licence (its `License.pdf`), and it is for evaluating games, not for redistribution | D3DMetal |

A Whisky-like GUI is not recommended: the original Whisky was archived in May 2025 and its runtime download no
longer works (a community fork, `frankea/whisky`, exists but is unproven). A VM (Parallels, UTM) running
Windows is a last resort and not documented here.

No source I found reports WildStar on a Mac with any of these **(no data)**. Reasons to hope: it is a plain
Direct3D 11 game with no kernel anti-cheat, and the 2018 build ran well on DXVK on Linux.

## What carries over from Linux

1. **The command line must start with `/auth`.** `WildStar64.exe` reads the first word as `/auth`. Every
   Wine launch path (`wine start`, `wine program.exe args`, CrossOver's Run Command) puts the program name
   first, so the client falls back to the retail launcher and never reaches your server. The fix is a
   small starter program, `wildstar-start.exe`, written by `tools/linux/mkstart.py` (plain Python 3, no
   compiler), that calls CreateProcess with exactly
   `/auth <server> /authNc <server> /lang en /patcher <server> /SettingsKey WildStar /realmDataCenterId 9`.
2. **The client must sit in `C:\Program Files (x86)\NCSOFT\WildStar`.** Elsewhere, it starts the 32-bit
   retail launcher, which copies 14 GB and talks to the original service. In the Wine prefix, that folder is
   made a symlink to your real client folder (macOS has symlinks; the script does it).

### Is 32-bit support needed?

* **The starter and `WildStar64.exe` are 64-bit** Windows programs, and the bypass skips the 32-bit retail
  launcher. So the game itself needs no 32-bit code and no 32-bit DXVK DLLs **(guess)**. Install only the
  64-bit DXVK DLLs.
* Apple removed 32-bit code from macOS (Catalina, 2019). Wine now handles 32-bit Windows programs through
  "WoW64" (32-bit code inside a 64-bit process), so no 32-bit macOS libraries are needed for that either.
* The unknown: on Linux the first run (language and user agreement dialog) went through the 32-bit
  `Wildstar.exe`, and a machine without the 32-bit libraries crashed right after "I accept". Whether this
  step works through Wine's WoW64 on a Mac is the first real question of the test (test sheet, step 8).
* **Apple Silicon:** the Wine builds below are Intel (x86_64) programs and run under **Rosetta 2**; there is no
  arm64 Windows-on-Wine path for an x86-64 game. Rosetta stays in macOS 26 and 27; after that Apple says it
  keeps a reduced Rosetta for older games and Linux VMs, so this may break in the long run.
* **Intel Macs:** no Rosetta needed (Wine is native). macOS 26 (Tahoe) is the last macOS for Intel Macs.
  DXMT and D3DMetal need Apple Silicon; the open-source path on an Intel Mac is DXVK over MoltenVK only
  and is the least certain **(guess)**. CrossOver 26 still runs on Intel, CrossOver 27 does not.

## Step 1: find out your Mac

Apple menu > **About This Mac**. Write down:

* **Chip**: Apple M1/M2/M3/M4 (Apple Silicon) or Intel.
* **macOS version** (Sonoma 14 or later for CrossOver 27 and the Game Porting Toolkit).
* **Memory** (16 GB or more recommended).
* **Free disk space**: the client is 14+ GB; plan for 40 GB with Wine, prefix and logs.
* **Rosetta 2** installed (Apple Silicon only)? In Terminal: `/usr/bin/pgrep oahd && echo "Rosetta is installed"`.
  To install: `softwareupdate --install-rosetta --agree-to-license`.
* Python 3: `python3 --version`. If macOS offers the "command line developer tools", accept (or run
  `xcode-select --install`).
* Homebrew (<https://brew.sh>) for paths 1 and 3.

## Put the client in place

A folder outside iCloud-synced locations (Desktop and Documents may sync), for example `~/WildStarClient`:

```bash
ls ~/WildStarClient/Client64/WildStar64.exe
```

## Path 1: open source (try first)

Wine from Gcenx's builds (<https://github.com/Gcenx/macOS_Wine_builds>; they bundle MoltenVK and the Vulkan
loader) plus DXVK-macOS (<https://github.com/Gcenx/DXVK-macOS>, a DXVK 1.10 line for macOS; zlib licence).

1. Install Wine (on Apple Silicon you need Rosetta first):

   ```bash
   brew install --cask --no-quarantine gcenx/wine/wine-stable
   ```

   The build installs a `Wine Stable.app` in `/Applications` **(guess: name)**. The newer WoW64 mode is in
   the `wine@devel` cask if stable gives trouble. Find the binary:

   ```bash
   find /Applications -name 'wine' -type f -path '*bin*' 2>/dev/null | head
   ```

2. Make a 64-bit prefix:

   ```bash
   export WILDSTAR_WINE="<the wine binary found above>"
   export WILDSTAR_PREFIX="$HOME/wildstar-wine"
   WINEPREFIX="$WILDSTAR_PREFIX" WINEARCH=win64 "$WILDSTAR_WINE" wineboot -i
   ```

   (If this fails with an unknown `WINEARCH` for a WoW64 build, drop it.)
3. Add DXVK: download a release archive of DXVK-macOS (Releases page), unpack it into its own new
   folder, and copy only the **64-bit** DLLs (`x64` folder: `d3d11.dll`, `dxgi.dll`, `d3d10core.dll`) into
   `$WILDSTAR_PREFIX/drive_c/windows/system32`. Then tell Wine to use them:

   ```bash
   WINEPREFIX="$WILDSTAR_PREFIX" "$WILDSTAR_WINE" reg add 'HKCU\Software\Wine\DllOverrides' /v d3d11 /d native /f
   WINEPREFIX="$WILDSTAR_PREFIX" "$WILDSTAR_WINE" reg add 'HKCU\Software\Wine\DllOverrides' /v dxgi /d native /f
   WINEPREFIX="$WILDSTAR_PREFIX" "$WILDSTAR_WINE" reg add 'HKCU\Software\Wine\DllOverrides' /v d3d10core /d native /f
   ```

4. Run the script from a checkout of this repository:

   ```bash
   cd path/to/bezgelor
   export WILDSTAR_CLIENT_DIR="$HOME/WildStarClient"
   DXVK_HUD=fps,devinfo tools/macos/wildstar-wine.sh <server>
   ```

   The HUD proves DXVK is in use (the frame rate and "Vulkan: MoltenVK" device line). The script links the
   install folder into the prefix, writes `~/.local/share/bezgelor/wildstar-start.exe` and starts it from the
   client's `Client64` folder. The client then shows its language and user agreement dialog: the game's own,
   read it and click "I accept" yourself.

**Alternative layer, also open source (Apple Silicon only): DXMT**, <https://github.com/3Shain/dxmt>, LGPL,
translates Direct3D 11 straight to Metal and is usually faster than DXVK over MoltenVK **(guess)**. It is a
young project and needs a Wine build it supports; see its wiki and the status site it links before trying.
Only try it after DXVK works or fails, and report which.

Expected performance **(guess)**: playable on Apple Silicon; MoltenVK adds overhead, so expect less than
CrossOver. Intel Macs with weak integrated graphics: probably poor.

## Path 2: CrossOver

CrossOver is CodeWeavers' commercial product built on open-source Wine. The project supports this path:
report problems and we will look at them.

1. Download CrossOver from <https://www.codeweavers.com/crossover> (Mac version), start the trial, drag it to
   Applications, allow it under System Settings > Privacy & Security if asked. Note the version.
2. Create a **64-bit** bottle named `WildStar` (CrossOver > Bottle > New Bottle, Windows 10 64-bit; 32-bit
   bottles are gone in CrossOver 27). Leave the graphics choice on the default (D3DMetal); try DXMT second.
3. Run the script:

   ```bash
   cd path/to/bezgelor
   export WILDSTAR_WINE="/Applications/CrossOver.app/Contents/SharedSupport/CrossOver/bin/wine"
   export WILDSTAR_WINE_ARGS="--bottle WildStar"
   export WILDSTAR_PREFIX="$HOME/Library/Application Support/CrossOver/Bottles/WildStar"
   export WILDSTAR_CLIENT_DIR="$HOME/WildStarClient"
   tools/macos/wildstar-wine.sh <server>
   ```

   If the `wine` path is wrong for your version: `find /Applications/CrossOver.app -name wine -type f`
   **(guess: path and `--bottle` option unverified)**.
4. Without the script: `python3 -I tools/linux/mkstart.py ~/wildstar-start.exe
   'C:\Program Files (x86)\NCSOFT\WildStar\Client64\WildStar64.exe' '/auth <server> /authNc <server> /lang en
   /patcher <server> /SettingsKey WildStar /realmDataCenterId 9'`, make the link
   (`mkdir -p "<bottle>/drive_c/Program Files (x86)/NCSOFT"`, then `ln -s ~/WildStarClient
   "<bottle>/drive_c/Program Files (x86)/NCSOFT/WildStar"`), and in CrossOver use the bottle > Run Command >
   Browse to `wildstar-start.exe`, working folder the client's `Client64` if the dialog has the field.

Expected performance **(guess)**: the best of the three on Apple Silicon.

## Path 3: Apple Game Porting Toolkit (free, not open source)

D3DMetal is Apple's closed-source library; using it means accepting Apple's licence. Gcenx publishes a ready
Wine build with it (latest seen: 3.0-3; Apple Silicon, macOS 14+).

1. Rosetta and Homebrew as above, then:

   ```bash
   brew install --cask --no-quarantine gcenx/wine/game-porting-toolkit
   find /Applications "$HOME/Applications" /usr/local /opt/homebrew -name 'wine64' 2>/dev/null | head
   ```

   (Search results mention `Game Porting Toolkit.app` and a `gameportingtoolkit` script **(guess)**.)
2. ```bash
   export WILDSTAR_WINE=<the wine64 you found>
   export WILDSTAR_PREFIX="$HOME/wildstar-gptk"
   WINEPREFIX="$WILDSTAR_PREFIX" "$WILDSTAR_WINE" winecfg      # choose Windows 10, close it
   export WILDSTAR_CLIENT_DIR="$HOME/WildStarClient"
   MTL_HUD_ENABLED=1 WINEESYNC=1 tools/macos/wildstar-wine.sh <server>
   ```

   `MTL_HUD_ENABLED=1` shows Metal's overlay. Missing `d3d11.dll` or `D3DMetal.framework` messages mean the
   toolkit's libraries are not where this Wine looks (Whisky's manual fix copied them next to the Wine
   binary). Report the messages.

## Controls on a Mac

The game takes keyboard and mouse as on a PC. Mac specifics:

* **Function keys** are media keys by default: hold `fn`, or turn on System Settings > Keyboard > "Use F1, F2,
  etc. keys as standard function keys".
* **Mission Control and Spaces** take Control+Arrow keys and F3, and Spotlight takes Command+Space. Turn
  those shortcuts off (System Settings > Keyboard > Keyboard Shortcuts) or rebind them in the game.
* **Command vs Control**: Wine usually maps Command to Control for some shortcuts, not others; use the game's
  Control key bindings and report oddities. CrossOver has a bottle setting for the mapping.
* **Right mouse button**: WildStar turns the camera with right-click-drag. Use a real mouse, or set the
  trackpad's secondary click (System Settings > Trackpad); a mouse is much better.
* **Mouse acceleration**: macOS applies its own curve, which makes turning feel floaty. Lower "Tracking speed"
  in System Settings > Mouse for the session.
* **Fullscreen vs windowed**: start windowed. On a notch display fullscreen may put the picture under the
  notch or menu bar; windowed below the screen height avoids it. Change the size in the game's graphics
  options once you are in.
* The first Wine window may open behind others: click its Dock icon.

## Troubleshooting

* **The retail launcher appears, or a large copy starts.** The `/auth` start or the install-folder link
  is wrong. Delete a real `Program Files (x86)/NCSOFT/WildStar` folder in the prefix, run the script again.
* **Window disappears after "I accept".** See the 32-bit case in linux-client.md. Look in
  `<client>/NcPlatform.log` and `<client>/Errors/`; report the last lines.
* **Black window or crash at start.** Another graphics layer (DXVK, DXMT, D3DMetal): try the next path and
  report both.
* **"Apple could not verify" / the app is damaged.** Allow it under Privacy & Security; the casks use
  `--no-quarantine` for this.
* **Antivirus flags Gcenx's Wine builds.** Known false positives (the builds are cross-compiled with MinGW).
* **No `python3`.** `xcode-select --install`.

## Test sheet

Do the open-source path (1) first, then CrossOver (2); the Game Porting Toolkit (3) only if you want it.
Use the **same checklist for each** and write the path next to every answer so the results compare. The draft
stays UNTESTED until you report.

Once:

1. [ ] **Your Mac**: model, chip, macOS version, memory, free disk, Rosetta installed (Step 1).
2. [ ] Client in place: `ls ~/WildStarClient/Client64/WildStar64.exe` works. Disk free afterwards.

For each path (1, 2, 3), with its Wine and graphics layer versions noted:

3. [ ] Install finished; any error text? (Wine build and version; for path 1 also the DXVK version.)
4. [ ] `tools/macos/wildstar-wine.sh <server>` runs; `wildstar-start.exe` is written.
5. [ ] **Boot**: a WildStar window opens (not the retail launcher, no 14 GB copy).
6. [ ] **Arguments**: the game started with `/auth <server> ...` (`<client>/NcPlatform.log` talks to `<server>`,
   not an original service address).
7. [ ] Language and user agreement dialog shows; you accepted it yourself.
8. [ ] After "I accept": the game continues or exits? On exit, the last lines of `NcPlatform.log` and the newest
   file in `Errors/`. (This is the 32-bit/WoW64 question.)
9. [ ] **Login** screen shows; login works.
10. [ ] **Character list** shows; models drawn correctly.
11. [ ] **In world**: move, look around, a screenshot.
12. [ ] **Frame rate** in a city and in the open (path 1: `DXVK_HUD=fps,devinfo`; path 3: `MTL_HUD_ENABLED=1`;
    CrossOver: its HUD or the Metal HUD), and with each graphics layer tried.
13. [ ] **Heat and battery**: fan noise, how warm, battery percent used per 10 minutes (plugged in or not).
14. [ ] **Input feel**: keyboard, right-click-drag turning, mouse speed, function keys, Mission Control clashes,
    Command vs Control, windowed vs fullscreen (notch).
15. [ ] Sound; any stutter, rendering glitches or crashes over 15 minutes.
16. [ ] If a path failed: where it stopped, and then try the next one.

Send back: the answers by path, the first 30 lines of any failing log, the versions, and screenshots. Never
send client files.

## What is a guess here

Every command was written without a Mac: the Gcenx cask and app names and where the binaries land, the
DXVK-macOS DLL folder layout, CrossOver's `wine` path and `--bottle` option and bottle folder, whether
DXVK 1.10 over MoltenVK, DXMT or D3DMetal behave with this client, whether the first-run dialog needs 32-bit
code, and all the performance statements.
