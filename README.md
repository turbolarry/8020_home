# 8020 Home

A scrollable shortcut list for the **Commodore Callback 8020**. Keep your favorite apps within reach, give them shorter names on Home and move them with a finger or the keypad.

**[Download 8020 Home 1.2.0 for your phone](https://github.com/turbolarry/8020_home/releases/download/v1.2.0/callback-home-1.2.0-1.aarch64.rpm)** · [Release notes and checksum](https://github.com/turbolarry/8020_home/releases/tag/v1.2.0)

Tested on **Sailfish OS 5.3.0.27**. The installer checks the phone model and launcher files. You only need the RPM for normal installation.

## Install or update

1. Open the **[RPM download](https://github.com/turbolarry/8020_home/releases/download/v1.2.0/callback-home-1.2.0-1.aarch64.rpm)** in your phone’s browser.
2. Go to **Settings → Transfers**, tap **callback-home-1.2.0-1.aarch64.rpm** and choose **Install**.
3. Return to Home. Select **Config → Add app** to add a shortcut.

If you still see the original layout, open **8020 Home** in the app list, tap **Enable 8020 Home** and return to Home. If you previously switched back to the original layout, updating preserves that choice.

> This unsigned community RPM runs installation scripts. The settings app runs outside Sailjail. Only install it if you trust the source. If Sailfish blocks installation, temporarily enable **Settings → Untrusted software → Allow untrusted software**, retry step 2 and turn it off afterwards. [Sailfish installation help](https://docs.sailfishos.org/Support/Help_Articles/System_Monitor/)

## What’s new in 1.2.0

- **More than six shortcuts.** Add as many eligible apps as you like. Long lists scroll while the status bar stays in place.
- **Drag to reorder.** Hold a shortcut until it lifts. Drag it between rows and release to save the new order.
- **More reliable startup and restore.** Home gives slower app lists time to load and checks for the original launcher before switching back.

## Controls

| Action | Touch or keypad |
| --- | --- |
| Open an app | Tap its shortcut, or highlight it with **↑ / ↓** and press **Run**. |
| Scroll the list | Swipe up or down. The arrow keys also scroll as you move the highlight. |
| Move a shortcut | Hold until it lifts, drag and release. To move beyond the screen, pause near the top or bottom edge while dragging. |
| Reorder with the keypad | Highlight the shortcut and choose **Config → Move up** or **Move down**. Repeat to move it farther. |
| Open the full app list | Press **Drawer** on Home. |
| Use a menu | Tap a choice or highlight it and press **OK**. **Back** returns one level. **Done** closes the menu. |

### Customize a shortcut

Highlight a row with **↑ / ↓**, then press **Config**.

- **Add app** appends a shortcut. The picker leaves out apps already on Home.
- **Rename shortcut** changes only the Home label. Enter up to 32 characters and choose **Save**. Choose **Reset** to bring back the app’s name.
- **Replace app** puts a different app in the same position.
- **Remove shortcut** keeps the app installed. At least one shortcut must remain.
- **Hide icons** or **Show icons** applies to the whole list.
- **Home settings** opens the phone’s original shortcut settings.

The first five positions are shared with the original Home. Moving apps into or out of those slots changes what you’ll see when you switch back. Extra shortcuts, labels and icon preferences stay on your phone. Sailfish still controls screen dimming and sleep.

## Disable, re-enable or uninstall

Open **8020 Home** from the app list.

- **Disable** with **Restore original Home**. The app stays installed.
- **Re-enable** with **Enable 8020 Home**. Your saved shortcuts and labels return.
- **Uninstall** by restoring the original Home first, then removing **8020 Home** from the app list. Local layout files and preferences remain for a future reinstall.

Before a Sailfish OS update, restore the original Home and uninstall 8020 Home. If the launcher compatibility check fails after updating, wait for a compatible build.

[Testing, recovery and source builds](MAINTENANCE.md) · [Report a problem](https://github.com/turbolarry/8020_home/issues)
