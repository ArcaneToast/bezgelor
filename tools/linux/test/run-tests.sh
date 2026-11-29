#!/usr/bin/env bash
# Tests for tools/linux/bezgelor-linux.sh. No test framework: plain bash, run with
#
#   tools/linux/test/run-tests.sh
#
# Every test runs in a temporary HOME; the real prefix and configuration are never touched. Fake
# lspci / pacman / dpkg / rpm / dnf programs (written below) stand in for the system's.
set -uo pipefail
# The script runs main() when executed; the tests source it.
export BEZGELOR_SOURCE_ONLY=1

HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
SCRIPT=$HERE/../bezgelor-linux.sh
FIX=$HERE/fixtures
WORK=$(mktemp -d "${TMPDIR:-/tmp}/bezgelor-linux-test.XXXXXX")
trap 'rm -rf "$WORK"' EXIT

PASSED=0
FAILED=0

ok() { PASSED=$((PASSED + 1)); }
bad() {
  FAILED=$((FAILED + 1))
  printf 'FAIL: %s\n' "$1" >&2
  [[ -z ${2:-} ]] || printf '%s\n' "$2" | sed 's/^/      /' >&2
}
assert_eq() { # name expected actual
  if [[ $2 == "$3" ]]; then ok; else bad "$1" "expected: $2
actual:   $3"; fi
}
assert_has() { # name needle haystack
  if [[ $3 == *"$2"* ]]; then ok; else bad "$1" "missing: $2
in:
$3"; fi
}
assert_lacks() { # name needle haystack
  if [[ $3 != *"$2"* ]]; then ok; else bad "$1" "unexpected: $2
in:
$3"; fi
}

# ---- fake system programs ---------------------------------------------------------------------
STUBS=$WORK/stubs
mkdir -p "$STUBS"
cat >"$STUBS/lspci" <<'EOF'
#!/bin/sh
[ -n "$FAKE_LSPCI" ] && cat "$FAKE_LSPCI"
EOF
for p in pacman dpkg-query rpm; do
  printf '#!/bin/sh\n[ "$1" = "-Si" ] && exit 0\nexit 1\n' >"$STUBS/$p"
done
printf '#!/bin/sh\nexit 0\n' >"$STUBS/dpkg"
printf '#!/bin/sh\nexit 0\n' >"$STUBS/dnf"
printf '#!/bin/sh\necho "umu-launcher version 9.9.9 (test)"\n' >"$STUBS/umu-run"
chmod +x "$STUBS"/*
export PATH="$STUBS:$PATH"

# A client folder with the files install and doctor look for.
CLIENT=$WORK/WildStar
mkdir -p "$CLIENT/Client64" "$CLIENT/Patch"
: >"$CLIENT/Client64/WildStar64.exe"
: >"$CLIENT/Patch/ClientData.archive"

# A fake 32-bit and 64-bit library tree.
LIB32=$WORK/lib32
LIB64=$WORK/lib64
mkdir -p "$LIB32" "$LIB64"
printf '\177ELF\001\001\001' >"$LIB32/libvulkan.so.1"
printf '\177ELF\001\001\001' >"$LIB32/libvulkan_intel.so"
printf '\177ELF\002\001\001' >"$LIB64/libvulkan.so.1"
printf '\177ELF\002\001\001' >"$LIB64/libvulkan_intel.so"

new_home() {
  local h
  h=$(mktemp -d "$WORK/home.XXXXXX")
  echo "$h"
}

# in_script HOME VARS... -- command: run a command with the script sourced, in a clean environment.
run_fn() { # home os-release lspci -- code
  local home=$1 osr=$2 gpu=$3
  shift 4
  env -i HOME="$home" PATH="$PATH" TMPDIR="$WORK" BEZGELOR_SOURCE_ONLY=1 \
    BEZGELOR_OS_RELEASE="$FIX/os-release/$osr" FAKE_LSPCI="${gpu:+$FIX/lspci/$gpu}" \
    BEZGELOR_LIBDIRS32="$LIB32" BEZGELOR_LIBDIRS64="$LIB64" BEZGELOR_LD32="$LIB32/ld-linux.so.2" \
    BEZGELOR_PACMAN_CONF="$WORK/pacman.conf" \
    bash -c 'source "$1"; init_paths; set_colours; shift; eval "$@"' _ "$SCRIPT" "$@"
}
printf '[options]\n[multilib]\nInclude = /etc/pacman.d/mirrorlist\n' >"$WORK/pacman.conf"

# ---- distribution detection ---------------------------------------------------------------------
detect() { run_fn "$(new_home)" "$1" "" -- "detect_family \"\$OS_RELEASE\""; }
for pair in arch:arch omarchy:arch manjaro:arch endeavouros:arch steamos:steamos debian:debian ubuntu:debian \
  mint:debian pop:debian fedora:fedora nobara:fedora opensuse:suse alpine:unknown; do
  assert_eq "detect_family ${pair%%:*}" "${pair##*:}" "$(detect "${pair%%:*}")"
done
assert_eq "detect_family on a missing file" "unknown" "$(run_fn "$(new_home)" arch "" -- 'detect_family /nonexistent')"

# ---- GPU detection and package mapping ----------------------------------------------------------
gpus() { run_fn "$(new_home)" arch "$1" -- 'detect_gpus'; }
assert_eq "gpu intel" "intel" "$(gpus intel)"
assert_eq "gpu amd" "amd" "$(gpus amd)"
assert_eq "gpu nvidia" "nvidia" "$(gpus nvidia)"
assert_eq "gpu hybrid" "intel nvidia" "$(gpus hybrid)"

pk() { run_fn "$(new_home)" "$1" "" -- "pkg_list $2 '$3'"; }
assert_eq "arch intel packages" "lib32-glibc lib32-mesa lib32-vulkan-icd-loader vulkan-icd-loader lib32-vulkan-intel vulkan-intel" "$(pk arch arch intel)"
assert_has "arch amd packages" "lib32-vulkan-radeon" "$(pk arch arch amd)"
assert_has "arch nvidia packages" "lib32-nvidia-utils" "$(pk arch arch nvidia)"
assert_eq "debian packages" "libc6:i386 libvulkan1:i386 mesa-vulkan-drivers:i386" "$(pk debian debian intel)"
assert_eq "fedora packages" "glibc.i686 vulkan-loader.i686 mesa-vulkan-drivers.i686" "$(pk fedora fedora amd)"
assert_has "suse intel packages" "libvulkan_intel-32bit" "$(pk opensuse suse intel)"
assert_eq "unknown family has no packages" "" "$(pk alpine unknown intel)"

# ---- configuration -------------------------------------------------------------------------------
H=$(new_home)
run_fn "$H" arch "" -- 'config_write play.example /games/WildStar /prefix/dir' >/dev/null
assert_eq "config file text" 'SERVER="play.example"
CLIENT_DIR="/games/WildStar"
PREFIX="/prefix/dir"' "$(grep -v '^#' "$H/.config/bezgelor/linux.conf")"
assert_eq "config_get" "/games/WildStar" "$(run_fn "$H" arch "" -- 'config_get "$CONF_FILE" CLIENT_DIR')"
assert_eq "load_settings reads the file" "play.example|/games/WildStar|/prefix/dir" \
  "$(run_fn "$H" arch "" -- 'SERVER="" CLIENT_DIR="" PREFIX=""; load_settings; echo "$SERVER|$CLIENT_DIR|$PREFIX"')"
assert_eq "environment beats the file" "other.example" \
  "$(env BEZGELOR_SERVER=other.example bash -c 'source "$1"; HOME="$2"; init_paths; SERVER=""; CLIENT_DIR=""; PREFIX=""; load_settings; echo "$SERVER"' _ "$SCRIPT" "$H")"
assert_eq "valid host" "ok" "$(run_fn "$H" arch "" -- 'valid_host bezgelor.com && valid_host 192.0.2.10 && ! valid_host "a b" && ! valid_host "x;y" && echo ok')"

# ---- doctor output ------------------------------------------------------------------------------
out=$(run_fn "$H" arch "" -- 'result PASS "Label" "detail"; result FAIL "Bad thing" "broken" "do this"; result WARN "Odd" "hmm"; echo "$D_PASS $D_WARN $D_FAIL"')
assert_has "result PASS line" "PASS  Label                  detail" "$out"
assert_has "result FAIL line and fix" "FAIL  Bad thing              broken
      Fix: do this" "$out"
assert_has "result counters" "1 1 1" "$out"
assert_lacks "result WARN without a fix has no Fix line" "Fix: hmm" "$out"

# ---- the installer in dry-run, per distribution --------------------------------------------------
dry() { # os-release gpu
  run_fn "$(new_home)" "$1" "$2" -- "cmd_install --dry-run --server play.example --client-dir '$CLIENT'" 2>&1
}
arch_out=$(dry arch intel)
assert_has "arch: pacman command" "sudo pacman -S --needed --noconfirm lib32-glibc lib32-mesa lib32-vulkan-icd-loader vulkan-icd-loader lib32-vulkan-intel vulkan-intel" "$arch_out"
debian_out=$(dry ubuntu intel)
assert_has "ubuntu: add the architecture" "sudo dpkg --add-architecture i386" "$debian_out"
assert_has "ubuntu: apt command" "sudo apt-get install -y libc6:i386 libvulkan1:i386 mesa-vulkan-drivers:i386" "$debian_out"
fedora_out=$(run_fn "$(new_home)" fedora amd -- "find_umu() { return 1; }; cmd_install --dry-run --server play.example --client-dir '$CLIENT'" 2>&1)
assert_has "fedora: dnf command" "sudo dnf install -y glibc.i686 vulkan-loader.i686 mesa-vulkan-drivers.i686 umu-launcher" "$fedora_out"
suse_out=$(dry opensuse intel)
assert_has "suse: zypper command" "sudo zypper --non-interactive install glibc-32bit libvulkan1-32bit libvulkan_intel-32bit" "$suse_out"
unknown_out=$(dry alpine intel)
assert_has "unknown: prints what to install" "This distribution is not handled automatically" "$unknown_out"
steam_out=$(dry steamos intel)
assert_has "steamos: nothing to install" "Nothing to install" "$steam_out"
assert_has "dry run changes nothing" "Dry run: nothing is changed" "$arch_out"
assert_has "dry run asks no question and says so" "yes (dry run)" "$arch_out"
assert_has "dry run writes the config text" 'SERVER="play.example"' "$arch_out"
assert_has "dry run shows the desktop entry" "bezgelor-launcher.desktop" "$arch_out"

# a dry run leaves the home folder empty
H=$(new_home)
run_fn "$H" arch intel -- "cmd_install --dry-run --server play.example --client-dir '$CLIENT'" >/dev/null 2>&1
assert_eq "dry run creates no files" "" "$(find "$H" -mindepth 1 | head -n 1)"

# bad client folder
bad_out=$(run_fn "$(new_home)" arch intel -- "cmd_install --dry-run --server play.example --client-dir '$WORK'" 2>&1 || true)
assert_has "install rejects a folder without Client64" "is not a WildStar client folder" "$bad_out"
bad_out=$(run_fn "$(new_home)" arch intel -- "cmd_install --dry-run --server 'a b' --client-dir '$CLIENT'" 2>&1 || true)
assert_has "install rejects an invalid server" "not a valid server address" "$bad_out"

# ---- play in dry-run -----------------------------------------------------------------------------
H=$(new_home)
mkdir -p "$H/bin"
printf '#!/bin/sh\nexit 0\n' >"$H/bin/umu-run"
chmod +x "$H/bin/umu-run"
: >"$LIB32/ld-linux.so.2"
play_out=$(run_fn "$H" arch intel -- "UMU_RUN='$H/bin/umu-run'; cmd_play --dry-run --server play.example --client-dir '$CLIENT' -- /extra" 2>&1)
assert_has "play command line" "/auth play.example /authNc play.example /lang en /patcher play.example /SettingsKey WildStar /realmDataCenterId 9 /extra" "$play_out"
assert_has "play links the install folder" "ln -s $CLIENT" "$play_out"
rm -f "$LIB32/ld-linux.so.2"
play_out=$(run_fn "$H" arch intel -- "UMU_RUN='$H/bin/umu-run'; cmd_play --dry-run --server play.example --client-dir '$CLIENT'" 2>&1 || true)
assert_has "play refuses without the 32-bit loader" "no 32-bit loader" "$play_out"

# ---- doctor in a prepared home -------------------------------------------------------------------
H=$(new_home)
mkdir -p "$H/.local/share/Steam/compatibilitytools.d/GE-Proton99-1" "$H/.local/share/bezgelor/prefix/drive_c/Program Files (x86)/NCSOFT"
ln -s "$CLIENT" "$H/.local/share/bezgelor/prefix/drive_c/Program Files (x86)/NCSOFT/WildStar"
: >"$H/.local/share/bezgelor/wildstar-start.exe"
printf 'x' >"$H/.local/share/bezgelor/wildstar-start.exe"
: >"$LIB32/ld-linux.so.2"
doc_out=$(run_fn "$H" arch intel -- "SERVER=127.0.0.1; CLIENT_DIR='$CLIENT'; PREFIX=\"\$STATE_DIR/prefix\"; CONFIG_PRESENT=1; UMU_RUN='$H/bin/umu-run'; doctor_run" 2>&1 || true)
assert_has "doctor: loader" "PASS  32-bit loader" "$doc_out"
assert_has "doctor: 32-bit driver" "PASS  Vulkan driver (32) intel" "$doc_out"
assert_has "doctor: proton" "PASS  GE-Proton              GE-Proton99-1" "$doc_out"
assert_has "doctor: link" "PASS  Install folder link" "$doc_out"
assert_has "doctor: server port names the failing port" "FAIL  Server Auth port 6600" "$doc_out"
rm -f "$LIB32/ld-linux.so.2" "$LIB32/libvulkan_intel.so"
doc_out=$(run_fn "$H" arch intel -- "SERVER=127.0.0.1; CLIENT_DIR='$CLIENT'; PREFIX=\"\$STATE_DIR/prefix\"; CONFIG_PRESENT=1; doctor_run" 2>&1 || true)
assert_has "doctor: missing loader is a FAIL with the package command" "FAIL  32-bit loader" "$doc_out"
assert_has "doctor: fix names the packages" "Fix: sudo pacman -S --needed --noconfirm lib32-glibc" "$doc_out"
assert_has "doctor: missing 32-bit driver" "FAIL  Vulkan driver (32) intel" "$doc_out"
# a copy instead of a link
rm "$H/.local/share/bezgelor/prefix/drive_c/Program Files (x86)/NCSOFT/WildStar"
mkdir "$H/.local/share/bezgelor/prefix/drive_c/Program Files (x86)/NCSOFT/WildStar"
doc_out=$(run_fn "$H" arch intel -- "SERVER=127.0.0.1; CLIENT_DIR='$CLIENT'; PREFIX=\"\$STATE_DIR/prefix\"; CONFIG_PRESENT=1; doctor_run" 2>&1 || true)
assert_has "doctor: a copied install folder is a FAIL" "FAIL  Install folder link" "$doc_out"

# ---- the report removes what identifies the person -----------------------------------------------
rep=$(HOME=/home/exampleuser USER=exampleuser bash -c 'source "$1"; SERVER=10.9.8.7; printf "%s\n" "/home/exampleuser/x user exampleuser connects 192.168.1.5 and 10.9.8.7 file WildStar64.16042.Error.00007FF.1.NEXUS-SIX.251213.120931.log" | report_filter' _ "$SCRIPT")
assert_has "report: home folder" "~/x" "$rep"
assert_lacks "report: user name" "exampleuser" "$rep"
assert_has "report: other IPs hidden" "x.x.x.x" "$rep"
assert_has "report: server kept" "10.9.8.7" "$rep"
assert_lacks "report: computer name in a crash file" "NEXUS-SIX" "$rep"

# ---- uninstall keeps the client ------------------------------------------------------------------
H=$(new_home)
run_fn "$H" arch "" -- "SERVER=''; CLIENT_DIR='$CLIENT'; config_write play.example '$CLIENT' \"\$STATE_DIR/prefix\"; mkdir -p \"\$BIN_DIR\"; : >\"\$LAUNCHER\"" >/dev/null
run_fn "$H" arch "" -- "cmd_uninstall --yes" >/dev/null 2>&1
assert_eq "uninstall removed the launcher" "no" "$([[ -e $H/.local/bin/bezgelor-launcher ]] && echo yes || echo no)"
assert_eq "uninstall removed the configuration" "no" "$([[ -e $H/.config/bezgelor/linux.conf ]] && echo yes || echo no)"
assert_eq "uninstall keeps the client folder" "yes" "$([[ -f $CLIENT/Client64/WildStar64.exe ]] && echo yes || echo no)"


# ---- piped run: curl ... | bash -s -- install ---------------------------------------------------------
# The script is fed on standard input, as the one-line command does. It has no file, so the launcher is
# downloaded from the address baked into the script (a local web server stands in for the portal).
SERVE=$WORK/serve
mkdir -p "$SERVE/downloads"
cp "$SCRIPT" "$SERVE/downloads/bezgelor-linux.sh"
python3 -I - "$SERVE" "$WORK/port" >"$WORK/http.log" 2>&1 <<'PY' &
import functools, http.server, sys
handler = functools.partial(http.server.SimpleHTTPRequestHandler, directory=sys.argv[1])
srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), handler)
open(sys.argv[2], "w").write(str(srv.server_address[1]))
srv.serve_forever()
PY
HTTP_PID=$!
trap 'kill "$HTTP_PID" 2>/dev/null; rm -rf "$WORK"' EXIT
for _ in $(seq 1 50); do [[ -s $WORK/port ]] && break; sleep 0.1; done
URL=http://127.0.0.1:$(cat "$WORK/port")/downloads/bezgelor-linux.sh
BAKED=$WORK/baked.sh
sed "s|^BEZGELOR_INSTALLER_URL=\"\"|BEZGELOR_INSTALLER_URL=\"$URL\"|; s|^BAKED_SERVER=\"\"|BAKED_SERVER=\"play.example\"|" "$SCRIPT" >"$BAKED"

piped() { # home script args...: run the script from a pipe, in a clean environment
  local home=$1 script=$2
  shift 2
  env -i HOME="$home" PATH="$PATH" TMPDIR="$WORK" BEZGELOR_OS_RELEASE="$FIX/os-release/arch" \
    FAKE_LSPCI="$FIX/lspci/intel" BEZGELOR_PACMAN_CONF="$WORK/pacman.conf" \
    BEZGELOR_LIBDIRS32="$LIB32" BEZGELOR_LIBDIRS64="$LIB64" BEZGELOR_LD32="$LIB32/ld-linux.so.2" \
    bash -s -- "$@" <"$script" 2>&1
}

H=$(new_home)
out=$(piped "$H" "$BAKED" install --dry-run --client-dir "$CLIENT")
assert_has "piped dry run starts" "Bezgelor installer for Linux" "$out"
assert_has "piped dry run uses the baked server" "Server:   play.example" "$out"
assert_has "piped dry run downloads the launcher" "+ download $URL to $H/.local/bin/bezgelor-launcher" "$out"
assert_eq "piped dry run creates no files" "" "$(find "$H" -mindepth 1 | head -n 1)"

: >"$LIB32/ld-linux.so.2"
printf '\177ELF\001\001\001' >"$LIB32/libvulkan_intel.so"
H=$(new_home)
out=$(piped "$H" "$BAKED" install --yes --no-packages --no-warmup --client-dir "$CLIENT")
assert_has "piped install downloads the launcher" "launcher downloaded: $H/.local/bin/bezgelor-launcher" "$out"
assert_eq "piped install: the launcher is executable" "yes" "$([[ -x $H/.local/bin/bezgelor-launcher ]] && echo yes || echo no)"
assert_eq "piped install: the launcher is the served script" "yes" \
  "$(cmp -s "$H/.local/bin/bezgelor-launcher" "$SERVE/downloads/bezgelor-linux.sh" && echo yes || echo no)"
assert_has "piped install: menu entry" "Name=Bezgelor" "$(cat "$H/.local/share/applications/bezgelor-launcher.desktop")"
assert_has "piped install: config" 'SERVER="play.example"' "$(cat "$H/.config/bezgelor/linux.conf")"
assert_has "piped install: doctor ran" "passed," "$out"
rm -f "$LIB32/ld-linux.so.2"

# an install made under the game's name (bezgelor-wildstar) is replaced, not duplicated
: >"$LIB32/ld-linux.so.2"
printf '\177ELF\001\001\001' >"$LIB32/libvulkan_intel.so"
H=$(new_home)
mkdir -p "$H/.local/bin" "$H/.local/share/applications"
printf '#!/bin/sh\n' >"$H/.local/bin/bezgelor-wildstar"
printf '[Desktop Entry]\n' >"$H/.local/share/applications/bezgelor-wildstar.desktop"
out=$(piped "$H" "$BAKED" install --yes --no-packages --no-warmup --client-dir "$CLIENT")
assert_has "legacy install: the old launcher is reported removed" "removed the old launcher file: $H/.local/bin/bezgelor-wildstar" "$out"
assert_eq "legacy install: the old launcher is gone" "gone" "$([[ -e $H/.local/bin/bezgelor-wildstar ]] && echo kept || echo gone)"
assert_eq "legacy install: the old menu entry is gone" "gone" "$([[ -e $H/.local/share/applications/bezgelor-wildstar.desktop ]] && echo kept || echo gone)"
assert_eq "legacy install: the new launcher is there" "yes" "$([[ -x $H/.local/bin/bezgelor-launcher ]] && echo yes || echo no)"
rm -f "$LIB32/ld-linux.so.2"

# the launcher download refuses something that is not this installer
mkdir -p "$SERVE/other"
printf '#!/usr/bin/env bash\necho hello\n' >"$SERVE/other/x.sh"
H=$(new_home)
out=$(run_fn "$H" arch "" -- "BEZGELOR_INSTALLER_URL=${URL%/downloads/*}/other/x.sh; fetch_launcher" 2>&1)
assert_has "launcher download rejects another script" "did not return this installer" "$out"
assert_eq "no launcher was installed" "no" "$([[ -e $H/.local/bin/bezgelor-launcher ]] && echo yes || echo no)"
out=$(run_fn "$(new_home)" arch "" -- "BEZGELOR_INSTALLER_URL=''; fetch_launcher" 2>&1)
assert_has "no file and no address is reported" "no file and no download address" "$out"

# ---- a script cut short never runs ---------------------------------------------------------------------
total=$(wc -l <"$BAKED")
H=$(new_home)
head -n $((total - 1)) "$BAKED" >"$WORK/cut-last.sh" # everything except the final call
out=$(piped "$H" "$WORK/cut-last.sh" install --yes --client-dir "$CLIENT")
assert_eq "script without its final call does nothing" "" "$out"
head -n $((total / 2)) "$BAKED" >"$WORK/cut-half.sh" # cut in the middle
out=$(piped "$H" "$WORK/cut-half.sh" install --yes --client-dir "$CLIENT" || true)
assert_lacks "script cut in the middle does not start" "Bezgelor installer for Linux" "$out"
assert_eq "cut scripts create no files" "" "$(find "$H" -mindepth 1 | head -n 1)"
head -n $((total / 2)) "$BAKED" >"$WORK/cut-half2.sh"
if run_fn "$H" arch "" -- "is_installer_script '$WORK/cut-half2.sh'" >/dev/null 2>&1; then bad "a half script passes is_installer_script"; else ok; fi
if run_fn "$H" arch "" -- "is_installer_script '$BAKED'" >/dev/null 2>&1; then ok; else bad "the complete script fails is_installer_script"; fi

# ---- the embedded starter program is the one in mkstart.py ----------------------------------------
if python3 -I "$HERE/../embed_mkstart.py" --check; then ok; else bad "bezgelor-linux.sh embeds a stale mkstart.py: run python3 -I tools/linux/embed_mkstart.py"; fi

# ---- static checks ---------------------------------------------------------------------------------
if bash -n "$SCRIPT"; then ok; else bad "bash -n bezgelor-linux.sh"; fi
if command -v shellcheck >/dev/null 2>&1; then
  if shellcheck -x "$SCRIPT" "$0"; then ok; else bad "shellcheck"; fi
else
  echo "shellcheck is not installed: skipped (bash -n only)"
fi

printf '%s passed, %s failed\n' "$PASSED" "$FAILED"
[[ $FAILED -eq 0 ]]
