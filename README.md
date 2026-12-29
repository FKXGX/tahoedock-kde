# TahoeDock KDE

I built this macOS-inspired dock for KDE Plasma 6 on Wayland. Moving the pointer across the panel enlarges nearby icons, including Trash. Running apps and pinned launchers share a single row.

## Install

Keep your current panel available while testing. From the repository directory, run these commands as your normal user with `unzip` and `kpackagetool6` installed.

```bash
unzip package.zip
bash install.sh
```

Enter Plasma Edit Mode, add an empty panel and drag **Tahoe Dock** onto it. Centre it at the bottom, set the width to **Fit Content** and enable **Floating**. Start with a height of 94–100 px so the magnified icons have room. Plasma controls auto-hide and translucency.

To remove the widget, run `bash uninstall.sh`. You can remove the empty panel separately in Edit Mode.

## How I built it

I let the panel draw the background and used QML for the icons. In `package/contents/ui/main.qml`, I filter duplicate launchers before calculating the distance from each icon to the pointer. That keeps the magnification smooth when switching between neighbouring apps.

The settings panel in `configGeneral.qml` lets you tune the effect. Try 48 px at rest, 76 px at full size and a 115 ms transition. Apps with identical display names can still be grouped incorrectly.

Version 0.2.0 is experimental. The widget is licensed under GPL-3.0-or-later.
