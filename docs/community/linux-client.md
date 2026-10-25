# Running the WildStar client on Linux (Proton)

This is a recipe for running your own, already installed WildStar client on Linux through Proton-GE and
[umu-launcher](https://github.com/Open-Wine-Components/umu-launcher), pointed at a Bezgelor server. It uses
open-source pieces only (Proton-GE, Wine, DXVK, VKD3D). Nothing here ships or downloads the game: you need
your own copy of the client files.

Status: the client starts under Proton-GE and renders its first-run language and user agreement screen
(checked on Arch with an Intel GPU, in a virtual display). Past that screen (login, character list, in
world) is **not yet verified**; on a machine without the 32-bit libraries the client crashes right after
the user agreement (see "The 32-bit libraries"); see "What is verified" below. Report what you find.

## What you need

* The WildStar client folder, with `Client64/WildStar64.exe` inside. Call its parent `<client>`.
* A Bezgelor server address, `<server>`. The client takes the same host for authentication, the
  auth-NC server and the patcher (see [self-hosting](self-hosting/README.md) for the ports the server
  listens on: 6600 auth, 23115 realm, 24000 world).
* A Vulkan-capable GPU and driver (Mesa `vulkan-radeon` / `vulkan-intel`, or the NVIDIA driver), plus the
  32-bit Vulkan packages if your distribution splits them out.
* **The 32-bit libraries and a 32-bit Vulkan driver.** The launcher you see first is 64-bit, but the game
  (`Wildstar.exe`) is a 32-bit program. See "The 32-bit libraries" below; this is the step that is easy to
  miss.
* `umu-launcher`. On Arch: `sudo pacman -S umu-launcher` (in the repositories when this was written) or
  the AUR package of the same name. Elsewhere, the umu-launcher release zipapp works without root:
  put `umu-run` somewhere on your `PATH`.

You do not need to install Wine or Proton yourself: umu downloads the newest Proton-GE on first run
(about 500 MB, into `~/.local/share/umu` and `~/.local/share/Steam/compatibilitytools.d`).

## Run it

```bash
export WILDSTAR_CLIENT_DIR=<client>      # default: ~/.local/share/bezgelor/client
tools/linux/wildstar-proton.sh <server>
```

The script creates a dedicated Wine prefix at `~/.local/share/bezgelor/prefix` on first run (set
`WILDSTAR_PREFIX` to move it), writes the Proton log to `~/.local/share/bezgelor/logs/`, and starts

```
WildStar64.exe /auth <server> /authNc <server> /lang en /patcher <server> /SettingsKey WildStar /realmDataCenterId 9
```

which is the same command line the Windows connect file uses. Extra arguments after `<server>` are passed on
to the client. `DXVK_HUD=fps,devinfo` shows the frame rate.

The first start takes a few minutes (Proton download, prefix creation). The client then asks for its display
language and shows the WildStar user agreement. That dialog is the game's own: read it, and click
"I accept" yourself.

### Without the script (Steam, Lutris, Heroic)

Add `Client64/WildStar64.exe` as a non-Steam game, force a Proton-GE compatibility tool, and put the
arguments above, with your server in place of `<server>`, in the launch options. Use a prefix of its own.

## The 32-bit libraries

Symptom: the user agreement shows, you click "I accept", a few seconds pass and the window disappears.
`NcPlatform.log` in the client folder says `Fatal error (6): Logging threads` (that is only the client
dumping its threads after an earlier fatal error), and the Proton log has, just before it,

```
err:   DxvkInstance::createInstance: Failed to create Vulkan instance
err:   Failed to initialize DXVK.
```

and a `W: Cannot determine ld.so for i386-linux-gnu` line from pressure-vessel at the top.

Cause: the host has no 32-bit loader (`/lib/ld-linux.so.2` is missing), so pressure-vessel cannot run its
32-bit helpers and imports no 32-bit Vulkan driver into the container. DXVK in the 32-bit game finds no
Vulkan device and the game stops.

Fix, on Arch (enable the `[multilib]` repository in `/etc/pacman.conf` first; it usually is), for an
Intel GPU:

```bash
sudo pacman -S --needed lib32-glibc lib32-mesa lib32-vulkan-icd-loader lib32-vulkan-intel
```

Use `lib32-vulkan-radeon` for AMD, or `lib32-nvidia-utils` (matching your driver) for NVIDIA. Other
distributions: the 32-bit ("i386", "multiarch") Mesa Vulkan driver package for your GPU. Check with
`ls /lib/ld-linux.so.2`; the script refuses to start without it.

## Known problems and fixes

* **A window opens on your desktop and takes focus.** The client always opens a window. To keep it off your
  screen, run it in a virtual display (below).
* **Nothing starts, `umu-run` complains about a runtime.** umu downloads the Steam Linux Runtime on first run;
  it needs network access and about 700 MB under `~/.local/share/umu`.
* **Wayland.** Run under XWayland. If a Wayland session gives trouble, `PROTON_ENABLE_WAYLAND=0` forces X11.
* **The patcher.** The client is told `/patcher <server>`. Point it at the server; no patch is downloaded for
  a client that is already at the current version.
* **No Vulkan device.** `vulkaninfo --summary` must list your GPU. On a machine without one, a software
  Vulkan driver (`vulkan-swrast`, the lavapipe driver) lets the client render, slowly; use it for tests only.

## Trying it without touching your screen

On a headless or shared machine, run the script under a virtual X server. Xvfb works; with the software
Vulkan driver the login dialog renders:

```bash
Xvfb :77 -screen 0 1280x800x24 &
DISPLAY=:77 PROTON_ENABLE_WAYLAND=0 \
  VK_ICD_FILENAMES=/usr/share/vulkan/icd.d/lvp_icd.json \
  tools/linux/wildstar-proton.sh <server>
DISPLAY=:77 import -window root shot.png      # ImageMagick; a screenshot of the virtual display
```

(On Arch the pieces are `xorg-server-xvfb` and `vulkan-swrast`. A nested Wayland compositor started with
Hyprland's headless backend did not work; Xvfb did.)

## What is verified

* Verified: Proton-GE 11 under umu-launcher 1.4.4 starts `WildStar64.exe` with the arguments above, in a fresh
  prefix, and the client draws its first-run language and user agreement dialog.
* Reproduced, with its cause found but the fix not yet confirmed: on the real machine and in a virtual
  display the client dies right after "I accept" with the error above. The host had no 32-bit libraries
  at all. Whether installing them gets the client to the login screen is still to be checked.
* Not verified: logging in, the character list, entering the world, movement, combat and telegraphs, the
  Lua UI, a long session, frame rate on a real GPU, Steam Deck, macOS (open-source Wine and DXVK over
  MoltenVK only).
