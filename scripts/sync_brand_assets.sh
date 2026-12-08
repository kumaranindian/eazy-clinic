#!/usr/bin/env bash
# Copies app-ready brand assets and fonts from the repo-level assets/ folder
# into the design_system package (Flutter packages can only bundle their own
# files). Run after changing anything under assets/branding, assets/fonts or
# assets/illustrations/avatars (regenerate avatars with
# packages/design_system/tool/generate_role_avatars.dart).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PKG="$ROOT/packages/design_system/assets"
mkdir -p "$PKG/branding" "$PKG/fonts" "$PKG/avatars"
cp "$ROOT/assets/branding/eazyclinic_logo.png" "$ROOT/assets/branding/eazyclinic_icon.png" "$PKG/branding/"
cp "$ROOT"/assets/fonts/inter/*.ttf "$ROOT/assets/fonts/inter/LICENSE.txt" "$PKG/fonts/"
cp "$ROOT"/assets/illustrations/avatars/*.svg "$PKG/avatars/"
echo "Synced brand assets, role avatars and fonts into packages/design_system/assets."
