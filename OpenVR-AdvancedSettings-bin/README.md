# OpenVR-AdvancedSettings-bin

Arch Linux package for [OpenVR Advanced Settings](https://github.com/OpenVR-Advanced-Settings/OpenVR-AdvancedSettings), built from the official prebuilt Linux release.

- Installs to: `/opt/OpenVR-AdvancedSettings-bin/`
- Command: `advancedsettings`
- App menu entry: "OpenVR Advanced Settings" (opens in a normal desktop window, outside VR)
- Your settings: `~/.config/AdvancedSettings-Team/`

## Install

In this folder:

```sh
makepkg -si
```

This downloads the release, builds the package, and installs it with pacman (asks for your password).

Then, **as your normal user (not root)**:

1. Start SteamVR.
2. Run `advancedsettings` once. This adds the overlay to SteamVR and turns on autostart.
3. If it doesn't autostart next time, run:
   ```sh
   advancedsettings --force-install-manifest
   ```

## Uninstall

1. With SteamVR running, as your normal user, remove the SteamVR registration
   (pacman can't do this, so SteamVR would otherwise keep a broken entry):
   ```sh
   /opt/OpenVR-AdvancedSettings-bin/bin/AdvancedSettings --force-remove-manifest
   ```
2. Remove the package:
   ```sh
   sudo pacman -Rns OpenVR-AdvancedSettings-bin
   ```
3. Optional: delete your settings:
   ```sh
   rm -rf ~/.config/AdvancedSettings-Team
   ```

## Update to a new release

1. Check the latest version at https://github.com/OpenVR-Advanced-Settings/OpenVR-AdvancedSettings/releases
2. In `PKGBUILD`, set `pkgver=` to the new version (without the `v`) and reset `pkgrel=1`.
3. Update the checksums (`updpkgsums` comes from the `pacman-contrib` package):
   ```sh
   updpkgsums
   ```
4. Build and install:
   ```sh
   makepkg -si
   ```

## Useful commands

| Command | What it does |
| --- | --- |
| `advancedsettings --desktop-mode` | Open settings in a desktop window instead of VR |
| `advancedsettings --force-install-manifest` | Register with SteamVR and enable autostart |
| `advancedsettings --force-remove-manifest` | Unregister from SteamVR |
| `advancedsettings --reset-steamvr-settings` | Reset the SteamVR settings it changes back to defaults |
| `pacman -Qi OpenVR-AdvancedSettings-bin` | Show the installed version |
| `pacman -Ql OpenVR-AdvancedSettings-bin` | List every file the package installed |

## Cleaning up build files

`makepkg` leaves downloads and build folders here. To remove them:

```sh
rm -rf src pkg *.zip *.pkg.tar.zst
```
