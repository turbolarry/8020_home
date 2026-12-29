# 8020 Home technical notes

[Install or update](README.md#install-or-update) · [Controls](README.md#controls) · [Disable or uninstall](README.md#disable-re-enable-or-uninstall)

## Installation help

- **USB transfer** — Choose MTP on the 8020. Use File Explorer on Windows or an MTP app on macOS. Copy the RPM to Downloads in internal storage. See the [8020 USB guide](https://downloads.commodore.net/documentation/CC8020/callback-user-guide.pdf#page=79).
- **Finding the file** — Open the default Files app and select the folder you copied the RPM into. You can also use **Settings → System → Storage → User data**, press the right select key (**Options**) and choose **File manager**.
- **Installation blocked** — This unsigned community RPM runs installation scripts. The settings app runs outside Sailjail. Only install it if you trust the source. If needed, open **Settings → System → Untrusted software** and enable **Allow untrusted software** temporarily. Turn it off after installation.
- **Original layout still active** — Open **8020 Home** in the app list and tap **Enable 8020 Home**.

## Compatibility and testing

Version 1.2.0 targets the ARM64 Callback 8020 (f671) on Sailfish OS 5.3.0.27 with the launcher files from `feature-commodore-1.1.69-1.59.2.jolla`. The RPM checks the device dependency and hashes both stock launcher files. Avoid forcing installation when these checks fail.

The RPM passed a dry run and a command-line upgrade from 1.1.0 on one 8020. The installed layout matched the device preview used to test touch scrolling, drag reordering and a stationary status bar. The upgrade preserved the saved order and preferences. The test device has the Files app. The [Callback user guide](https://downloads.commodore.net/documentation/CC8020/callback-user-guide.pdf#page=94) also describes how to open File manager from Storage. A fresh installation through Files and testing on a second device remain unverified.

The list keeps the first five entries in the original Home settings. It reads the existing sixth slot and stores additional paths in a separate local preference. During a drag the list previews the move. Releasing the row saves the new order. The keypad commands save each move immediately. No display timeout, charging, blanking or suspend settings are modified.

## How the controls work

[shortcuts.inc](shortcuts.inc) combines saved paths with the installed app list and skips unavailable and duplicate entries. [config.inc](config.inc) handles the shortcut menu, labels and icon visibility. [reorder.inc](reorder.inc) handles taps, holds and edge scrolling. The [launcher patch](home.awk) keeps the scroll offset local to the list so the system status bar stays visible.

## What changes

- On first install the [RPM scripts](nfpm.yaml) identify the foreground local user and start a one-shot setup service as that user. Upgrades migrate an active, verified v1 layout to v2 and preserve a deliberate choice of original Home. If no active session is available, open the app after signing in.
- [callback-home](callback-home) uses [home.awk](home.awk) and the phone's own launcher to generate two verified files in `~/.local/share/callback-home-v2`. It leaves the system launcher intact. If the shortcut list fails to confirm within 20 seconds, it tries to restore the previous view. A bounded startup timer retries readiness until rows appear. Restore checks that the original file exists, is readable and is nonempty. Unrelated launchers are left alone.
- The [settings app](callback-home.qml) uses the session bus to start a [one-shot service](callback-home@.service) for each switch. Its [desktop entry](callback-home.desktop) opts out of Sailjail for this app only. It runs as the phone user. No resident service or network connection is needed.
- Normal removal attempts to restore the original view for the active user. The generated files and saved preferences remain available, including when removal happens outside an active session. Switch back in the app before uninstalling.

## Recovery

If the app is missing but the enhanced view remains, reinstall a compatible RPM and use **Restore original Home**. If the UI is inaccessible and you have a working Terminal or SSH session, run the following as the regular phone user on the supported original Callback system. This replaces the active launcher selection, so check the device and original file first.

```sh
file=/usr/share/feature-commodore/launcher/CallbackLauncher.qml
test -f "$file" && test -s "$file" && test -r "$file" && test ! -L "$file" && dconf write /desktop/sailfish/silica/home_view "'/usr/share/feature-commodore/launcher/CallbackLauncher.qml'"
```

Keep a backup before system updates. If a new launcher revision fails the checks, [report your OS version](https://github.com/turbolarry/8020_home/issues). Leave personal settings and private files out of reports.

## Build and verify

Install [nFPM](https://nfpm.goreleaser.com/) (tested with 2.49.2), awk and either sha256sum or shasum. Run `sh build.sh` in the repository. The RPM and SHA256SUMS appear under dist/. Build timestamps can affect checksums. The PNGs are included. To regenerate them after editing icon.svg, run `python3 render-icons.py` with PyQt5.

Run `python3 test.py /path/to/stock-launcher-directory` with private copies of the two stock files to exercise activation and rollback with disposable settings. Pass a directory with the unmodified v1 generated layout as a second argument to test migration and rollback. Run `python3 test-gestures.py` with PyQt5 and Qt Quick for synthetic tap, flick, hold, edge scrolling and cancellation tests. For a package dry run on the phone, copy dist/, pre-install and check.sh together and run `sh check.sh` there.

For a different stock revision, audit the patch rules, retest activation and recovery, then update the expected input and output hashes together. Keep the original and generated launcher files private.

Independent community project. Commodore and Jolla have not endorsed this release.
