#!/usr/bin/env bash
set -euo pipefail
export XDG_RUNTIME_DIR="$(mktemp -d)"
chmod 700 "$XDG_RUNTIME_DIR"
export GDK_BACKEND=x11 GSK_RENDERER=cairo LIBGL_ALWAYS_SOFTWARE=1
export WEBKIT_DISABLE_DMABUF_RENDERER=1
# Only for isolated demo data in disposable CI, not installed app flags.
export WEBKIT_DISABLE_SANDBOX_THIS_IS_DANGEROUS=1
export HYLKI_DEMO=1 HYLKI_SHOWCASE_DELAY=10 RUST_LOG=info
out="$(realpath "${1:-visual}")"; mkdir -p "$out"
run() {
  local file="$1"; shift
  local profile rc=0
  profile="$(mktemp -d)"
  mkdir -p "$profile/config/hylki" "$profile/cache" "$profile/data"
  printf 'width = 1440\nheight = 900\nmaximized = false\n' > "$profile/config/hylki/window.toml"
  timeout -k 3s 19s dbus-run-session -- xvfb-run -a -s '-screen 0 1600x1000x24' env \
    HOME="$profile" XDG_CONFIG_HOME="$profile/config" XDG_CACHE_HOME="$profile/cache" \
    XDG_DATA_HOME="$profile/data" HYLKI_SHOWCASE="$out/$file.png" "$@" /usr/bin/hylki >"$out/$file.log" 2>&1 || rc=$?
  if [ "$rc" != 0 ] && [ "$rc" != 124 ] && [ "$rc" != 137 ]; then cat "$out/$file.log"; exit "$rc"; fi
  test -s "$out/$file.png" || { cat "$out/$file.log"; exit 1; }
  file "$out/$file.png" | grep 'PNG image data'
  # CSS parser failures are real native UI errors; other platform warnings
  # are retained in the artifact rather than treated as visual proof.
  if grep -Ei 'Theme parser error|CSS parser error' "$out/$file.log"; then exit 1; fi
  rm -rf "$profile"
}
run inbox-light HYLKI_SHOWCASE_STAGE=0 HYLKI_SHOWCASE_ROW=1 HYLKI_SHOWCASE_FLIP=light
run inbox-dark HYLKI_SHOWCASE_STAGE=0 HYLKI_SHOWCASE_ROW=1 HYLKI_SHOWCASE_FLIP=dark
run calendar HYLKI_SHOWCASE_STAGE=0 HYLKI_SHOWCASE_CALENDAR=month HYLKI_SHOWCASE_FLIP=light
run settings HYLKI_SHOWCASE_STAGE=0 HYLKI_SHOWCASE_SETTINGS=prefs HYLKI_SHOWCASE_FLIP=light
run tasks HYLKI_SHOWCASE_STAGE=0 HYLKI_SHOWCASE_TASK_PANEL=1 HYLKI_SHOWCASE_FLIP=light
