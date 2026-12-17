# slimevr-beta-bin

Arch Linux package for [SlimeVR Server](https://github.com/SlimeVR/SlimeVR-Server), built from the official `.deb` release (including betas / release candidates).

## Install

```sh
paru -S mypkgs/slimevr-beta-bin
```

## Update to a new release

1. Check the latest version at https://github.com/SlimeVR/SlimeVR-Server/releases
2. In `PKGBUILD`, set `_tag=` to the new release tag exactly as on GitHub (e.g. `v22.0.0-rc.7`) and reset `pkgrel=1`.
3. Update the checksums and package info (`updpkgsums` comes from the `pacman-contrib` package):
   ```sh
   updpkgsums
   makepkg --printsrcinfo > .SRCINFO
   ```
4. Optional: test the build:
   ```sh
   makepkg -f
   ```
5. Commit and push:
   ```sh
   git commit -am "slimevr-beta-bin: <version>"
   git push
   ```
6. Install the update:
   ```sh
   paru -Syu
   ```
