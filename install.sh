#!/bin/zsh
# SvR 2008 on macOS — one-script native Apple Silicon installer.
# Usage: ./install.sh /path/to/your-svr2008.iso [game folder]
set -euo pipefail
ISO="${1:-}"
GAME_DIR="${2:-$HOME/Games/WWE-SVR2008-RECOMP}"
UPSTREAM="https://github.com/nefariousjosiah/WWE-SVR2008-RECOMP.git"
APP_DEST="$HOME/Applications/SvR 2008.app"
HERE="${0:A:h}"
die() { print -P "%F{red}error:%f $1" >&2; exit 1; }
step() { print -P "\n%F{cyan}=== $1%f"; }
[[ -n "$ISO" ]] || die "usage: ./install.sh /path/to/your-svr2008.iso [game folder]"
[[ -f "$ISO" ]] || die "ISO not found: $ISO"
[[ "$(uname -s)" == "Darwin" ]] || die "macOS only"
[[ "$(uname -m)" == "arm64" ]] || die "Apple Silicon only"
command -v brew >/dev/null || die "Homebrew missing: https://brew.sh"
step "Installing build tools"
brew install cmake ninja python
if [[ ! -d "$GAME_DIR/.git" ]]; then
  step "Cloning upstream recomp -> $GAME_DIR"
  mkdir -p "${GAME_DIR:h}"
  git clone "$UPSTREAM" "$GAME_DIR"
fi
cd "$GAME_DIR"
step "Applying macOS fixes"
git apply --check "$HERE/patches/macos-fixes.patch" 2>/dev/null && git apply "$HERE/patches/macos-fixes.patch" || echo "patch already applied or skipped"
mkdir -p tools/macos
cp "$HERE/tools-macos/"*.sh tools/macos/
chmod +x tools/macos/*.sh
step "Setup: dependencies, ISO extraction, shader-dump build"
tools/macos/setup.sh --iso "$ISO"
if [[ ! -f generated/native/shader_cache.cpp ]]; then
  echo "Collect shaders: play menus + one match in slow dump mode, then quit. Full dump is 449 shaders."
  printf "Press Enter to launch shader-dump build..."; read -r _
  SVR_DUMP_SHADERS="$PWD/logs/shaders" tools/macos/run.sh --census || true
  count=$(find logs/shaders -type f 2>/dev/null | wc -l | tr -d ' ')
  echo "Collected $count shader files."
  tools/macos/build_shader_cache.sh
fi
step "Building native version"
tools/macos/build.sh --native
step "Packaging app -> $APP_DEST"
mkdir -p "$HOME/Applications"
tools/macos/package_app.sh --app "$APP_DEST"
echo "Done. Open SvR 2008 from ~/Applications. Game files: $GAME_DIR"
