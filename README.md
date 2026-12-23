# My PKGBUILDs

Personal Arch Linux packages.

| Package | Description |
| --- | --- |
| [OpenVR-AdvancedSettings-bin](OpenVR-AdvancedSettings-bin) | OpenVR Advanced Settings (prebuilt release) |
| [SeamenPerformanceOverlay-LinuxFork-bin](SeamenPerformanceOverlay-LinuxFork-bin) | Seamen Performance Overlay, Linux fork (latest release incl. prereleases) |
| [frame-finger-tuning-bin](frame-finger-tuning-bin) | Frame Finger Tuning, Linux fork (latest release incl. prereleases) |
| [slimevr-beta-bin](slimevr-beta-bin) | SlimeVR Server (beta / release candidates) |

## Use with paru

Add to `~/.config/paru/paru.conf`:

```ini
[grzesjam]
Url = https://github.com/grzesjam/pkgbuilds.git
```

Then:

```sh
paru -Sy                 # sync this repo
paru -Pl                 # list packages
paru -S grzesjam/<package> # install
paru -Syu                # updates include these packages
```

## Adding a package

Create a new folder named after the package containing its `PKGBUILD`
(plus any `.install`/patch files), commit and push.
