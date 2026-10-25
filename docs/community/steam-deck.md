# Running the WildStar client on a Steam Deck (draft)

## Status: UNTESTED draft

Nothing on this page has been run on a Steam Deck. It is built from the Linux recipe in
[linux-client.md](linux-client.md), which is verified on an ordinary Arch desktop, plus general Steam Deck
knowledge. Every step, path and key binding below is a plan until someone reports back (see the
[test sheet](#test-sheet)). Items marked **guess** are the ones most likely to be wrong.

You need your own copy of the WildStar client. Nothing here ships or downloads it.

## The plan in one paragraph

SteamOS already has what the desktop recipe had to install by hand: the 32-bit libraries and the AMD
(RADV) Vulkan driver, both 32-bit and 64-bit, because Steam itself needs them. So the same script,
`tools/linux/wildstar-proton.sh`, should work unchanged in Desktop Mode (a terminal called Konsole). To play
in Game Mode with the Deck's controls, the script is added to Steam as a **non-Steam game that runs the script
itself** (a native shortcut, no Steam compatibility tool). The script starts Proton-GE through umu-launcher
on its own, exactly as on the desktop. This keeps one script and sidesteps the two awkward parts of
doing it the usual Steam way: finding the shortcut's `compatdata/<appid>/pfx` prefix to put the install-folder
symlink in, and passing the `/auth` command line (Steam's launch options always put the program name first,
which breaks the client; the starter exe built by the script is what fixes that). Steam Input should still
apply, because the Deck's controls are applied by Steam to whatever Steam started (**guess**: check that the
game window, which is started by a child process, receives the keyboard and mouse events; see
troubleshooting).

## Prerequisites

* A Steam Deck with the default SteamOS. The root filesystem is read-only; nothing below changes it, and
  nothing uses `pacman`. (A SteamOS update can wipe anything installed outside your home folder; everything
  here lives in your home folder or Flatpak.)
* About 20 GB free for the client (about 14 GB) and the prefix and Proton. A fast microSD card works for the
  client (see "Where the files go"); the prefix and umu's downloads go on internal storage.
* Your WildStar client folder (the one holding `Client64/WildStar64.exe`), copied to the Deck.
* The Bezgelor server address, `<server>`. The Deck must reach it: same network, or a VPN you set up. Ports
  6600, 23115 and 24000 (see [self-hosting](self-hosting/README.md)).
* A keyboard and mouse are very useful for the first setup (typing the commands and the user agreement), but
  not required: Steam+X opens the on-screen keyboard, and the trackpads move the pointer.
* A sudo password is **not** needed. Do not set one up for this.

## Setup in Desktop Mode

Press the Steam button, choose Power, then "Switch to Desktop". Open Konsole from the taskbar launcher. Type
the commands below (or copy them from this page opened in the Deck's browser).

1. Get this repository's tools onto the Deck (or just the `tools/linux/` folder; any way is fine). With git
   (SteamOS has it):

   ```bash
   mkdir -p ~/bezgelor && cd ~/bezgelor
   git clone <repository-url> src
   ```

   Without git, download the repository as a zip in the browser and unpack it so that
   `~/bezgelor/src/tools/linux/wildstar-proton.sh` exists.

2. Put the client folder at `~/bezgelor/client` (so `~/bezgelor/client/Client64/WildStar64.exe` exists).
   Copy it from a USB drive or over the network, for example from another computer:

   ```bash
   rsync -a --info=progress2 user@other-pc:/path/to/WildStar/ ~/bezgelor/client/
   ```

   For a microSD card, see "Where the files go".

3. Install umu-launcher without root. Take the `umu-launcher` zipapp (a single `umu-run` file) from the
   [umu-launcher releases](https://github.com/Open-Wine-Components/umu-launcher/releases) page, then:

   ```bash
   mkdir -p ~/.local/bin
   mv ~/Downloads/umu-run ~/.local/bin/umu-run      # use the file name the release gave you
   chmod +x ~/.local/bin/umu-run
   ~/.local/bin/umu-run --help | head -3
   ```

   The script finds `~/.local/bin/umu-run` by itself. (**guess**: the zipapp needs the system `python3`
   and a few Python modules; SteamOS has `python3`. If `--help` complains about a missing module, say which
   in your report. The other route is the Flatpak of umu, if one exists by then, or the `uv` route in the
   umu-launcher README.)

4. Check the 32-bit loader and the Vulkan driver (both should already be there):

   ```bash
   ls /lib/ld-linux.so.2 && vulkaninfo --summary 2>/dev/null | grep -i -E 'deviceName|driverName' | head
   ```

   Expect `ld-linux.so.2` listed and `AMD ... (RADV ...)`. If `vulkaninfo` is missing, skip that half; the
   game will tell.

5. First run, still in Desktop Mode. Replace `<server>`:

   ```bash
   cd ~/bezgelor/src
   WILDSTAR_CLIENT_DIR=$HOME/bezgelor/client \
   WILDSTAR_PREFIX=$HOME/bezgelor/prefix \
   DXVK_HUD=fps,devinfo \
   tools/linux/wildstar-proton.sh <server>
   ```

   The first start takes several minutes (umu downloads the Steam Linux Runtime, about 700 MB, and GE-Proton,
   about 500 MB, and creates the prefix). Then the client asks for its language and shows the user agreement;
   read it and click "I accept" yourself. You should reach the login dialog.

   Optional: install ProtonUp-Qt (Discover, search "ProtonUp-Qt", Install) only if you want to pick a
   particular GE-Proton version. umu manages its own Proton-GE and does not need it. If you set
   `PROTONPATH=GE-ProtonNN-N` (the folder name under `~/.local/share/Steam/compatibilitytools.d`) the script
   uses that one.

6. Make a launcher file for Steam. The server address and the folders go into a short wrapper, which is what
   Steam will run:

   ```bash
   cat > ~/bezgelor/wildstar-deck.sh <<'EOF'
   #!/usr/bin/env bash
   export WILDSTAR_CLIENT_DIR=$HOME/bezgelor/client
   export WILDSTAR_PREFIX=$HOME/bezgelor/prefix
      exec "$HOME/bezgelor/src/tools/linux/wildstar-proton.sh" <server>
   EOF
   chmod +x ~/bezgelor/wildstar-deck.sh
   ```

   Edit `<server>` to your address (for example with `kate ~/bezgelor/wildstar-deck.sh`). This is a file in
   your home folder, not part of the repository, so there is no second script to keep in step.

7. Add it to Steam: in Steam (Desktop Mode) choose Games, "Add a Non-Steam Game to My Library", Browse, set
   the file filter to all files, pick `~/bezgelor/wildstar-deck.sh`, add it. Open its Properties (right click),
   rename it to WildStar. Do **not** tick "Force the use of a specific Steam Play compatibility tool": it is a
   native script and runs Proton itself. Leave the launch options empty.

8. Check it starts from Steam: press Play in the Desktop Mode library. The same window as in step 5 should
   open. (**guess**: Steam starts the script with a trimmed environment. If it says `umu-run not found`, the
   `~/.local/bin` fallback is the reason it should still work; if `python3` is not found, add
   `export PATH=/usr/bin:$PATH` to the wrapper.)

9. Set up the controls (next section), then switch back to Game Mode ("Return to Gaming Mode" on the desktop)
   and start WildStar from the library.

### Where the files go

* Internal SSD: the easiest, and the fastest to load. The client is about 14 GB; if you have the 64 GB model,
  mind the space (the prefix and umu's downloads are another few GB).
* microSD: fine for the client, because the script only reads it (it makes the install folder in the prefix a
  symlink to the client). Mount the card in Desktop Mode (Dolphin, click the card, it mounts under
  `/run/media/<name or deck>/...`) and set `WILDSTAR_CLIENT_DIR` to the folder there. Use a card formatted as
  ext4 (Game Mode's own "Format SD card" does this); exFAT/FAT cards are a risk (**guess**: symlinks are made
  in the prefix, not on the card, so they may work, but case sensitivity and permissions are untested).
  Keep the prefix (`WILDSTAR_PREFIX`) on internal storage, as Wine does poorly on slow cards.
* The client writes its logs, settings and addon data under the client folder and the prefix's user
  profile (**guess**), so the card must be writable.

## Controller layout

WildStar has no gamepad support: it is mouse and keyboard only. The Deck therefore has to *be* a keyboard and
mouse, which is what the Steam Input "Keyboard (WASD) and Mouse" template does. Start from that template
(Controller settings, Templates, "Keyboard (WASD) and Mouse"), then change only the rows below. The default
keys are from WildStar's keybinding screen as we know it; check Options, Keybinding in the game and change
either side to match. Everything is **UNTESTED**; the idea is a layout you can build in about ten minutes and
then tune by feel.

| Deck input | Sends | Why |
|---|---|---|
| Left stick | W A S D (as a dpad, with edge-to-edge outer ring) | Walking; click-in (L3) = Shift (sprint) |
| Right trackpad | Mouse movement (relative, "mouse like" with some inertia) | Aiming the camera and the cursor |
| Right trackpad click | Left mouse click | Select target, click UI |
| Left trackpad | Radial menu "hotbar 5-9, 0" (five slots), touch only, click = pick | The rest of the action bar without taking a thumb off the stick |
| Left trigger (L2) | Right mouse button (hold) | WildStar steers the camera and the character with the right button held |
| Right trigger (R2) | Left mouse button | Attack/select |
| Left bumper (L1) | Hold: modifier "Shift" | Shift + hotbar for the second bar, if you use it |
| Right bumper (R1) | Hold: modifier "Ctrl" (or Alt) | Same, third set |
| A | Space (jump) | |
| X | 1 | Hotbar 1 |
| Y | 2 | Hotbar 2 |
| B | 3 | Hotbar 3 |
| D-pad up / right / down / left | 4 / Tab (next target) / F (interact) / Q (or the dodge key you use) | The targeting and interaction keys |
| Back grips L4 / L5 | 5 / 6 | Hotbar with the thumbs already on the face buttons (lower the number you rely on) |
| Back grips R4 / R5 | 7 / 8 | |
| Start (the "menu" button) | Escape | Menu |
| Select (the "view" button) | Enter (starts chat) | Then the on-screen keyboard |
| Steam + X | On-screen keyboard (system) | Chat text, character names, the login dialog |
| Touchscreen | Left as touch (acts as mouse click) | Windows, vendor, inventory in menus |

Notes:

* **Action sets for the three uses.** In the configurator, add action sets "Combat" (above), "UI" (right
  trackpad as mouse with a quick tap-to-click, left trackpad scrolls, R2 = left click, L2 = right click) and
  "Chat" (face buttons Enter/Escape/Backspace). Switch with a button you assign (for example the Select button
  cycles Combat to UI), or with a "mode shift". If three feel like too many, begin with Combat and add UI only
  when menus hurt.
* **Camera.** WildStar turns the camera while the right mouse button is held. L2 as a hold on the right
  mouse button plus the right trackpad as the "mouse" gives the usual drag-to-look. If you would rather have
  the camera always follow the trackpad, check Options for a "mouse look" mode (**guess**: it exists under some
  name, we have not checked).
* **Gyro** (optional): enable it for the right trackpad's mouse while you touch it ("gyro to mouse, on touch"),
  for fine aim on telegraphs. Leave it off until the rest feels right.
* **Hotbar keys.** The in-game numbers are the first row of keys (1 to 0). If your hotbar differs (the
  Limited Action Set has eight slots), change the table. Class ability and target keys not in the table
  (for example the Path ability and the "Q/E" strafe keys) belong on the radial menu.
* **Share it.** When you have a layout you like, save it with "Export layout", name it "WildStar" and keep it
  for your report: the Steam Input layout can be shared with the community.
* In Game Mode, the controller configurator is the Deck's own: press the controller icon in the game's page,
  "Controller Settings", then "Edit Layout".

## Performance settings

The Deck's screen is 1280x800 at 60 Hz, with a handheld APU (4 Zen 2 cores, 8 RDNA 2 compute units). The
client runs through DXVK (Direct3D 11 to Vulkan), and the desktop test (an Intel Iris Xe laptop) played
without stutter, so the graphics load is probably light. Starting points, all **guess**:

* In the client's graphics options, set the resolution to 1280x800 windowed or borderless full screen
  (let gamescope scale it), and pick a Medium preset. Raise view distance only when the frame rate holds.
* Cap the frame rate: Deck's Quick Access menu (the "..." button), Performance, "Frame limit: 40" (or 30).
  A lower cap saves battery and keeps the frame time steady.
* TDP limit: Performance, enable the advanced view, set "Thermal power (TDP) limit" to 8 W to 10 W; see
  whether 10 fps more is worth the battery.
* Show numbers: the script respects `DXVK_HUD=fps,devinfo` (frame rate and the GPU name). In the Deck's
  Performance overlay there is a "Performance overlay level" slider with battery and frame rate.
* If the shader compile stutters on first play, Steam's shader pre-caching does not apply to this
  setup. It settles after a few minutes of play (**guess**).
* Crowded areas (a city, a raid) and the addon "Field Kit" add-on (from the portal's downloads page) are
  the likely worst case. Try the base game first.

## Suspend, resume and the network

Closing the lid or pressing the power button suspends the Deck, and the network connection to the server
drops: the client probably shows a disconnect and may or may not recover. Plan on logging back in after a
resume, and never suspend in the middle of anything you want kept; the server decides what was saved.
This is a **guess** to be confirmed by the test below. A Wi-Fi that sleeps and reconnects can also give a
"lost connection" after a few minutes without any suspend.

## Troubleshooting

* **Nothing happens in Game Mode but it works in Desktop Mode.** Run the wrapper in Konsole and look at the
  messages. Game Mode starts it under gamescope; try adding `PROTON_ENABLE_WAYLAND=0` to the wrapper.
* **The game window shows but the controls do nothing, or the cursor is stuck.** The window may be a child of
  the native script, so Steam's input is aimed at the wrong window (**guess**). Try: in the wrapper, run the
  script with `exec` as it is (already done), and in the shortcut's properties tick "Allow desktop
  configuration" in the controller settings so that trackpads move a plain mouse pointer. Report this: it is
  the main risk of the native-shortcut idea. The fallback is a *Proton* shortcut (below).
* **`umu-run not found`, or a Python error.** Step 3. Run `~/.local/bin/umu-run --help`.
* **The user agreement shows, then the window vanishes.** The 32-bit part is missing: see
  [linux-client.md](linux-client.md#the-32-bit-libraries). On SteamOS this should not happen; report it with the
  log.
* **A 14 GB copy starts, or a launcher window with a Play button appears.** The install-folder link is
  missing: see "Why the script does two unusual things" in [linux-client.md](linux-client.md).
* **The log.** The Proton log is written to `~/.local/share/bezgelor/logs/` when `PROTON_LOG=1` is set in the
  wrapper; the client's own `NcPlatform.log` is in the client folder.
* **Fallback: a Proton shortcut.** If the native shortcut cannot work, make the starter by hand and add it
  as a Steam Play shortcut (Steam sets the prefix to `~/.local/share/Steam/steamapps/compatdata/<id>/pfx`,
  where `<id>` is the number of the folder that appears after the first launch; find it with
  `ls -t ~/.local/share/Steam/steamapps/compatdata | head -3`):

  ```bash
  python3 -I ~/bezgelor/src/tools/linux/mkstart.py ~/bezgelor/wildstar-start.exe \
    'C:\Program Files (x86)\NCSOFT\WildStar\Client64\WildStar64.exe' \
    '/auth <server> /authNc <server> /lang en /patcher <server> /SettingsKey WildStar /realmDataCenterId 9'
  ```

  Add `~/bezgelor/wildstar-start.exe` as a non-Steam game, force GE-Proton (install it with ProtonUp-Qt and
  restart Steam), launch it once so the prefix appears, then make the install-folder link in that prefix
  (`ln -s ~/bezgelor/client "<prefix>/drive_c/Program Files (x86)/NCSOFT/WildStar"`, making the `NCSOFT` folder
  first). The server is baked into the starter, so you make a new starter per server. This path has more
  moving parts; use it only if the first one fails.

## Test sheet

Do these in order and write down the answer to each. "Pass / fail / what you saw" is enough. Please keep the
files `NcPlatform.log` (in the client folder) and any `Errors/WildStar64.*.txt`, and the Proton log if a step
fails.

1. **Setup.** Did steps 1 to 5 go through in Desktop Mode? Which one stopped, and with what message? Does
   `umu-run --help` work (step 3)? Do `ls /lib/ld-linux.so.2` and `vulkaninfo` show what the page expects (step 4)?
2. **Boot.** Does the client window open from Konsole? How long did the first start take?
3. **Login.** The user agreement, then the login dialog: does it appear, and does login work (with the
   keyboard first, then with the on-screen keyboard, Steam+X)?
4. **Character list.** Do you reach it, and does the character preview render?
5. **In the world.** Does the world draw, and with sound? Note the resolution the game uses.
6. **Game Mode.** Steps 6 to 9: does it start from the library in Game Mode? Does the Steam overlay and the
   Quick Access menu work over it? If the controls do nothing, say so (see troubleshooting).
7. **Camera and movement.** With the layout: walk (stick), look (right trackpad), right-click hold (L2), jump.
   Is it usable? What is the worst part?
8. **Combat.** Target (Tab), the hotbar through face buttons, back grips and the radial menu, interact (F).
   Is anything unreachable in a fight? Which keys did you move?
9. **UI and menus.** Open inventory, map, the quest log; click, drag items. Does the touchscreen help? Do you
   need an "UI" action set?
10. **Chat.** Open chat, type a line with the on-screen keyboard, send it. Does the keyboard open, does
    Enter work, is the text in the right box?
11. **Frame rate.** Record the HUD frame rate in a quiet zone and in a busy one (the cap used, the TDP). Does
    it stutter, and for how long after you enter an area?
12. **Battery.** Percentage and time after 30 minutes of play at your settings (screen brightness).
13. **Suspend.** Close the lid for a minute, wake it: does the client survive, show a disconnect, or hang? Does
    the Wi-Fi return by itself?
14. **Also tell us:** Deck model (64/256/512 GB or OLED), SteamOS version, whether the client was on
    internal or microSD, the layout you ended with (the exported name), and anything we should change on this
    page.

## Sources

* [Proton-GE install on a Steam Deck (TechRadar)](https://www.techradar.com/how-to/how-to-install-proton-ge-on-steam-deck-to-get-unsupported-games-working)
  and [ProtonUp-Qt on Steam Deck and Linux (GamingOnLinux)](https://gamingonlinux.com/2022/03/protonup-qt-got-upgraded-heres-how-to-use-it-on-steam-deck-and-linux):
  install through Discover, choose the tool per game, restart Steam.
* [ProtonUp-Qt](https://github.com/DavidoTek/ProtonUp-Qt): distributed as a Flatpak on Flathub.
* [umu-launcher](https://github.com/Open-Wine-Components/umu-launcher): `WINEPREFIX`, `GAMEID`, `PROTONPATH`.
* [Customizing Steam Deck controls (Tom's Guide)](https://www.tomsguide.com/how-to/how-to-customize-your-controller-layout-on-the-steam-deck)
  and [Deck back-button mappings (Evezone)](https://evezone.evetech.co.za/build-lab/steam-deck-back-buttons-mappings-that-save-thumbs):
  input types per button, per-game layouts, back grips.
* [Steam Deck Game Mode and Desktop Mode prefix locations (Steam Community thread)](https://steamcommunity.com/app/1675200/discussions/0/3789254716316634714)
  and [Proton-GE 9-3 `COPYPREFIX`](https://steamdeckhq.com/news/proton-ge-9-3-released-copy-modded-prefix/):
  where non-Steam prefixes live.
* A search for a WildStar entry on ProtonDB or a community WildStar Deck controller layout found none that we
  could read. If you know one, tell us; we have not copied anyone's layout.
