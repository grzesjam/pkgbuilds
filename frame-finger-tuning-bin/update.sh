#!/bin/sh
# Bump PKGBUILD to the newest release (including prereleases).
set -e
cd "$(dirname "$0")"

tag=$(curl -fsSL "https://api.github.com/repos/grzesjam/frame-finger-tuning/releases?per_page=1" \
  | grep '"tag_name"' | head -n1 | cut -d'"' -f4)
[ -n "$tag" ] || { echo "Could not determine latest release" >&2; exit 1; }

current=$(sed -n 's/^_tag=//p' PKGBUILD)
if [ "$tag" = "$current" ]; then
  echo "Already at $tag"
  exit 0
fi

sed -i -e "s/^_tag=.*/_tag=${tag}/" -e "s/^pkgrel=.*/pkgrel=1/" PKGBUILD
updpkgsums
makepkg --printsrcinfo > .SRCINFO
if [ -n "$current" ]; then
  rm -f "app-icon-${current}.png" "FrameFingerTuning-${current}-linux-x86_64.tar.gz"
fi
echo "Updated $current -> $tag"
