#!/usr/bin/env bash

set -euo pipefail

P="${1:?Missing profile path}"
ASSETS="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$P/grub/themes/snake-nexus"
mkdir -p "$P/grub/fonts"

install -m 644 \
    "$ASSETS/grub-theme/background.png" \
    "$ASSETS/grub-theme/theme.txt" \
    "$P/grub/themes/snake-nexus/"

install -m 644 /usr/share/grub/unicode.pf2 \
    "$P/grub/fonts/"

sed -i 's/uefi.systemd-boot/uefi.grub/g' \
    "$P/profiledef.sh"

python3 - "$P/grub/grub.cfg" <<'PY'
from pathlib import Path
import sys

p = Path(sys.argv[1])
code = p.read_text()

if "# Snake Nexus graphical boot manager" in code:
    start = code.index("# Snake Nexus graphical boot manager")
else:
    start = code.index("# Use graphics-mode output")

end = code.index("# Enable serial console", start)

graphics = '''# Snake Nexus graphical boot manager
if loadfont /boot/grub/fonts/unicode.pf2; then
    insmod all_video
    insmod gfxterm
    insmod gfxmenu
    insmod png
    set gfxmode=1280x720,auto

    if terminal_output gfxterm; then
        set theme=/boot/grub/themes/snake-nexus/theme.txt
        export theme
    fi
fi

'''

p.write_text(code[:start] + graphics + code[end:])
PY

grub-script-check "$P/grub/grub.cfg"

echo "[+] Nexus Boot Manager integrated"
echo "[+] Official logo integrated"
echo "[+] GRUB syntax verified"
echo "[+] Legacy BIOS support preserved"
