#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
PKG="$ROOT/package"
PLUGIN="io.github.tahoedock.custom"
if [[ "${XDG_SESSION_TYPE:-}" != "wayland" ]]; then
  printf 'Note: Designed for KDE Plasma 6 on Wayland. Current session: %s\n' "${XDG_SESSION_TYPE:-unknown}"
fi
if ! command -v kpackagetool6 >/dev/null 2>&1; then
  echo 'Missing kpackagetool6; run: sudo apt install kpackagetool6' >&2
  exit 1
fi
if [[ -e "$HOME/.local/share/plasma/plasmoids/$PLUGIN" ]]; then
  printf 'An existing Tahoe Dock widget was found. Updating it.\n'
  kpackagetool6 --type Plasma/Applet --upgrade "$PKG"
else
  kpackagetool6 --type Plasma/Applet --install "$PKG"
fi
cat <<'MSG'

Tahoe Dock v0.2 installed into your account; no system files were changed.

FINISH IN KDE:
  1. Right-click desktop -> Enter Edit Mode -> Add Panel -> Empty Panel.
  2. Position it BOTTOM, center it, set width to Fit Content.
  3. Add Widgets -> search for "Tahoe Dock" -> drag onto the NEW panel.
  4. Configure panel height to ~94-100 px, Floating ON, Visibility -> Auto Hide.
  5. Verify launch, switch, dot indicators, pin/unpin, Trash and zoom.
  6. ONLY AFTER TESTING: remove your old bottom dock/panel (not top bar).

If the widget isn't in Add Widgets, log out and back in once.
MSG
