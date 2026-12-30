# Signalis Eye themed SDDM
Inspired by main menu of Signalis.

## Dependencies
This theme is built with Qt 5 (QtQuick 2.15 and QtQuick.Controls 2.15). Ensure the following packages are installed:
• Arch Linux: sddm, qt5-declarative, qt5-quickcontrols2
• Debian / Ubuntu: sddm, qml-module-qtquick2, qml-module-qtquick-controls2
(Note: All required fonts in fonts/ and image assets in eye_parts_png/ are bundled with the theme.)

## Installation
1. Copy the theme to the SDDM themes directory:
```
sudo cp -r <theme-folder-name> /usr/share/sddm/themes/
```
2. Preview the theme safely without logging out:

```
sddm-greeter --test-mode --theme /usr/share/sddm/themes/<theme-folder-name>

```
3. Apply the theme by editing /etc/sddm.conf (or /etc/sddm.conf.d/theme.conf)

```
[Theme]
Current=<theme-folder-name>

```
## Note

• 1080p Resolution Only: Layout dimensions and sprite offsets are hardcoded for 1920x1080 displays. Elements may clip or misalign on other aspect ratios or resolutions.
• Default Username: The username field defaults to "randomerror". To change or clear it, edit line 8 in LoginPanel.qml:
```
property string username: ""
```
• KDE Plasma Wayland Filter: The session dropdown currently filters strictly for plasmawayland.desktop. If you use X11 or another desktop/window manager (Hyprland, Sway, GNOME, etc.), remove or modify lines 331–332 in LoginPanel.qml:
```
  if (filename !== "plasmawayland.desktop")
  return
```
```
