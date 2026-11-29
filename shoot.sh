#!/bin/sh
# Render poster.html into entry.png with the Playwright headless shell.
# Deterministic: same HTML in, same PNG bytes out.
set -eu
cd "$(dirname "$0")"
CHROME="$HOME/.cache/ms-playwright/chromium_headless_shell-1255/chrome-headless-shell-linux64/chrome-headless-shell"
"$CHROME" --headless --disable-gpu --no-sandbox --disable-dev-shm-usage \
  --hide-scrollbars --window-size=1024,1024 \
  --screenshot=entry.png "file://$PWD/poster.html"
python3 - "$PWD/entry.png" <<'EOF'
import struct, sys
p = sys.argv[1]
d = open(p, 'rb').read()
assert d[:8] == b'\x89PNG\r\n\x1a\n', 'not a PNG'
w, h = struct.unpack('>II', d[16:24])
print(f'{p}: {len(d)} bytes, {w}x{h}')
assert (w, h) == (1024, 1024), 'wrong size'
assert len(d) <= 1048576, 'over 1 MiB'
EOF
sha256sum entry.png
