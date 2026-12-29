# 8020 Home technical notes

[Phone installation guide](README.md)

## Compatibility and testing

Version 1.1.1 targets the ARM64 Callback 8020 (f671) on Sailfish OS 5.3.0.27 with the launcher files from `feature-commodore-1.1.69-1.59.2.jolla`. The RPM checks the device dependency and hashes both stock launcher files. Avoid forcing installation when these checks fail.

The same application files passed installation, removal, reinstallation and both switch tests on one 8020. The package was rebuilt with a generic build hostname and a new version number. Installation through Transfers and installation on a second device still need testing.

## What changes

- On first install the [RPM scripts](nfpm.yaml) identify the foreground local user and start a one-shot setup service as that user. Upgrades preserve a deliberate choice of original Home. If no active session is available, open the app after signing in.
- [callback-home](callback-home) uses [home.awk](home.awk) and the phone's own launcher to generate two verified files in `~/.local/share/callback-home-v1`. It leaves the system launcher intact. If the shortcut list fails to confirm within 20 seconds, it tries to restore the previous view. Unrelated launchers are left alone.
- The [settings app](callback-home.qml) uses the session bus to start a [one-shot service](callback-home@.service) for each switch. Its [desktop entry](callback-home.desktop) opts out of Sailjail for this app only. It runs as the phone user. No resident service or network connection is needed.
- Normal removal attempts to restore the original view for the active user. The generated files and saved preferences remain available, including when removal happens outside an active session. Switch back in the app before uninstalling.

## Recovery

If the app is missing but the enhanced view remains, reinstall a compatible RPM and use **Restore original Home**. If the UI is inaccessible and you have a working Terminal or SSH session, run the following as the regular phone user on the supported original Callback system. This replaces the active launcher selection, so check the device and original file first.

```sh
test -r /usr/share/feature-commodore/launcher/CallbackLauncher.qml && dconf write /desktop/sailfish/silica/home_view "'/usr/share/feature-commodore/launcher/CallbackLauncher.qml'"
```

Keep a backup before system updates. If a new launcher revision fails the checks, [report your OS version](https://github.com/turbolarry/8020_home/issues). Leave personal settings and private files out of reports.

## Build and verify

Install [nFPM](https://nfpm.goreleaser.com/) (tested with 2.49.2), awk and either sha256sum or shasum. Run `sh build.sh` in the repository. The RPM and SHA256SUMS appear under dist/. Build timestamps can affect checksums. The PNGs are included. To regenerate them after editing icon.svg, run `python3 render-icons.py` with PyQt5.

Run `python3 test.py /path/to/stock-launcher-directory` with private copies of the two stock files to exercise activation and rollback with disposable settings. For a package dry run on the phone, copy dist/, pre-install and check.sh together and run `sh check.sh` there.

For a different stock revision, audit the patch rules, retest activation and recovery, then update the expected input and output hashes together. Keep the original and generated launcher files private.

Independent community project. Commodore and Jolla have not endorsed this release.
