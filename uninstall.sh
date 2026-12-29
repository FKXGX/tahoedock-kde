#!/usr/bin/env bash
set -euo pipefail
if command -v kpackagetool6 >/dev/null 2>&1; then
  kpackagetool6 --type Plasma/Applet --remove io.github.tahoedock.custom
else
  echo 'kpackagetool6 is needed to uninstall this Plasma widget.' >&2; exit 1
fi
echo 'Remove its panel in KDE Edit Mode if you created a dedicated panel.'
