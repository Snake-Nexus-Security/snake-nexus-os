#!/usr/bin/env bash

set -euo pipefail

ROOT="${1:?Missing airootfs path}"
SYSTEM="$ROOT/etc/systemd/system"

[[ -d "$ROOT/etc" ]] || exit 1

# Remove conflicting service activation links.
find "$SYSTEM" -type l \
    \( -name 'systemd-networkd.service' \
    -o -name 'systemd-networkd.socket' \
    -o -name 'systemd-networkd-wait-online.service' \
    -o -name 'iwd.service' \) -delete

mkdir -p "$SYSTEM/multi-user.target.wants"

ln -sfn /usr/lib/systemd/system/NetworkManager.service \
    "$SYSTEM/multi-user.target.wants/NetworkManager.service"

ln -sfn /usr/lib/systemd/system/systemd-resolved.service \
    "$SYSTEM/multi-user.target.wants/systemd-resolved.service"

mkdir -p "$ROOT/etc/NetworkManager/conf.d"

cat > "$ROOT/etc/NetworkManager/conf.d/90-nexus.conf" <<'CONF'
[main]
dns=systemd-resolved
dhcp=internal

[device]
wifi.backend=wpa_supplicant
CONF

ln -sfn /run/systemd/resolve/stub-resolv.conf \
    "$ROOT/etc/resolv.conf"

# Remove duplicate wallpaper startup entry.
rm -f "$ROOT/etc/skel/.config/autostart/snake-desktop.desktop"

# Do not enable remote SSH access by default.
rm -f "$SYSTEM/multi-user.target.wants/sshd.service"

echo "[+] NetworkManager configured"
echo "[+] DNS configured"
echo "[+] Wi-Fi backend configured"
echo "[+] Conflicting service links removed"
echo "[+] Duplicate wallpaper startup removed"
echo "[+] Default SSH startup disabled"
