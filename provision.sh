#!/bin/bash
# ============================================================
# provision.sh
#
# Purpose:
#   - Create a non-root user
#   - Set username/password explicitly
#   - Grant sudo access
#   - Enable password-based SSH login
#
# Notes:
#   - This runs as root via Vagrant
#   - Safe to re-run (idempotent)
#
# ============================================================

set -e

USERNAME="devuser"
PASSWORD="devpass123"

echo "[INFO] Creating user if not exists"

if ! id "$USERNAME" &>/dev/null; then
  useradd -m -s /bin/bash "$USERNAME"
fi

echo "[INFO] Setting user password"
echo "$USERNAME:$PASSWORD" | chpasswd

echo "[INFO] Granting sudo access"
usermod -aG sudo "$USERNAME"

echo "[INFO] Enabling SSH password authentication"

SSHD_CONFIG="/etc/ssh/sshd_config"

# Enable password authentication (replace if present)
sed -i 's/^#\?PasswordAuthentication .*/PasswordAuthentication yes/' "$SSHD_CONFIG"
sed -i 's/^#\?UsePAM .*/UsePAM yes/' "$SSHD_CONFIG"

# Ensure directives exist if they were missing (e.g. default config with no line)
grep -q '^PasswordAuthentication yes' "$SSHD_CONFIG" || echo "PasswordAuthentication yes" >> "$SSHD_CONFIG"
grep -q '^UsePAM yes' "$SSHD_CONFIG" || echo "UsePAM yes" >> "$SSHD_CONFIG"

echo "[INFO] Restarting SSH service"
systemctl restart ssh

echo "[INFO] Provisioning completed"
