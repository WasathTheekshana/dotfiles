#!/usr/bin/env bash
# macOS preferences used with these dotfiles.
set -euo pipefail
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Free Ctrl+Space for tmux: disable "Select the previous input source" (60)
# and "Select next source in Input menu" (61).
for id in 60 61; do
  defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add "$id" \
    '<dict><key>enabled</key><false/><key>value</key><dict><key>type</key><string>standard</string><key>parameters</key><array><integer>32</integer><integer>49</integer><integer>262144</integer></array></dict></dict>'
done
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u 2>/dev/null || true

# Terminal.app: import the "Clear Dark" profile (Nerd Font, 80% opacity, 40% blur)
# and make it the default.
python3 -I - "$DOTFILES/terminal/Clear Dark.terminal" <<'PY'
import plistlib, subprocess, sys
profile = plistlib.load(open(sys.argv[1], "rb"))
name = profile["name"]
try:
    raw = subprocess.run(["defaults", "export", "com.apple.Terminal", "-"], capture_output=True, check=True).stdout
    prefs = plistlib.loads(raw)
except Exception:
    prefs = {}
prefs.setdefault("Window Settings", {})[name] = profile
prefs["Default Window Settings"] = name
prefs["Startup Window Settings"] = name
subprocess.run(["defaults", "import", "com.apple.Terminal", "-"], input=plistlib.dumps(prefs), check=True)
print(f"Terminal profile '{name}' installed as default (open a new Terminal window to see it)")
PY
