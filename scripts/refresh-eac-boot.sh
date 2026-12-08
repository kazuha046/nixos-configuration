#!/usr/bin/env bash
set -euo pipefail

### HERE
### sudo cp -f /nix/store/$(basename $(readlink -f $(nix build --no-link --print-out-paths /etc/nixos#nixosConfigurations.desktop.pkgs.systemd-boot-cachyos-signed)) )/systemd-bootx64.efi.signed /boot/EFI/cachyos-eac/systemd-bootx64.efi

# Refresh EAC boot artifacts after nixos-rebuild / bootloader updates.
#
# What it does:
#   1) Updates the manual systemd-boot entry used by the CachyOS-signed
#      systemd-boot (Boot0002 / "CachyOS EAC (systemd-boot)"):
#      copies kernel/initrd from the eac-v2-beta specialisation profile and
#      rewrites /boot/loader/entries/nixos-eac.conf.
#   2) Re-signs Limine EFI binaries with YOUR sbctl keys (if sbctl is present).
#
# What it NEVER does:
#   - does NOT sign CachyOS-signed EAC artifacts (EAC kernel, CachyOS systemd-boot)
#   - does NOT change UEFI boot order / BIOS settings / Secure Boot keys
#   - does NOT modify Limine config
#
# Usage:
#   sudo /etc/nixos/scripts/refresh-eac-boot.sh
#   sudo /etc/nixos/scripts/refresh-eac-boot.sh --sign-limine-kernels

SIGN_LIMINE_KERNELS=0
for arg in "$@"; do
  case "$arg" in
    --sign-limine-kernels) SIGN_LIMINE_KERNELS=1 ;;
    -h|--help)
      sed -n '1,40p' "$0"
      exit 0
      ;;
    *)
      echo "Unknown arg: $arg" >&2
      exit 2
      ;;
  esac
done

if [[ ${EUID:-$(id -u)} -ne 0 ]]; then
  echo "Run as root: sudo $0" >&2
  exit 1
fi

PROFILE="/nix/var/nix/profiles/system/specialisation/eac-v2-beta"
BOOT="/boot"
EAC_EFI_DIR="$BOOT/EFI/nixos-eac"
ENTRY="$BOOT/loader/entries/nixos-eac.conf"
LOADER_CONF="$BOOT/loader/loader.conf"

if [[ ! -d "$PROFILE" ]]; then
  echo "Missing specialisation profile: $PROFILE" >&2
  echo "Build/switch the system first (nixos-rebuild ... #desktop)." >&2
  exit 1
fi

echo "==> Updating NixOS EAC systemd-boot entry"
install -d -m 0755 "$EAC_EFI_DIR" "$(dirname "$ENTRY")"
install -m 0644 "$PROFILE/kernel" "$EAC_EFI_DIR/kernel"
install -m 0644 "$PROFILE/initrd" "$EAC_EFI_DIR/initrd"

INIT="$(readlink -f "$PROFILE/init")"
PARAMS="$(cat "$PROFILE/kernel-params")"

cat > "$ENTRY" <<EOF
title   NixOS (EAC v2 beta)
linux   /EFI/nixos-eac/kernel
initrd  /EFI/nixos-eac/initrd
options init=$INIT $PARAMS
EOF

# Keep loader.conf pointing at the EAC entry (used only by the separate
# CachyOS-signed systemd-boot installed at /boot/EFI/cachyos-eac/).
cat > "$LOADER_CONF" <<'EOF'
default nixos-eac.conf
timeout 3
editor no
EOF

echo "    wrote $ENTRY"
echo "    kernel/initrd copied from $PROFILE"

# Re-sign Limine EFI binaries with your own sbctl keys.
# Do NOT touch /boot/EFI/cachyos-eac/* (CachyOS-signed).
sign_if_exists() {
  local f="$1"
  if [[ -f "$f" ]]; then
    echo "==> sbctl sign $f"
    sbctl sign -s "$f"
  fi
}

if command -v sbctl >/dev/null 2>&1; then
  echo "==> Re-signing Limine EFI binaries (your sbctl key)"
  sign_if_exists "$BOOT/EFI/limine/BOOTX64.EFI"
  # Fallback EFI binary. On this machine it may be Limine or systemd-boot;
  # signing with your own key is safe for your normal boot path.
  sign_if_exists "$BOOT/EFI/BOOT/BOOTX64.EFI"

  if [[ "$SIGN_LIMINE_KERNELS" -eq 1 ]]; then
    echo "==> Re-signing non-EAC Limine kernels (skipping *cachyos-eac*)"
    shopt -s nullglob
    for k in "$BOOT"/limine/kernels/*bzImage; do
      if [[ "$k" == *cachyos-eac* ]]; then
        echo "    skip (CachyOS-signed): $k"
        continue
      fi
      echo "==> sbctl sign $k"
      sbctl sign -s "$k"
    done
    shopt -u nullglob
  fi
else
  echo "==> sbctl not found; skipping EFI signing"
  echo "    (run inside eac-v2-beta or install sbctl in PATH)"
fi

echo
echo "Done."
echo "Notes:"
echo " - Test EAC boot: sudo efibootmgr --bootnext 0002 && systemctl reboot"
echo " - Do NOT sbctl-sign /boot/EFI/cachyos-eac/* or CachyOS EAC kernel files."
