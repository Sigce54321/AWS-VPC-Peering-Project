```bash
#!/usr/bin/env bash

# AWS VPC Peering - SSH through Bastion Host
# Usage: ./ssh-bastion.sh <private-key-path> [target-private-ip]

set -euo pipefail

BASTION_USER="ubuntu"
BASTION_PUBLIC_IP="3.27.235.7"

TARGET_USER="ubuntu"
DEFAULT_TARGET_IP="10.20.1.33"

KEY_PATH="${1:-}"
TARGET_PRIVATE_IP="${2:-$DEFAULT_TARGET_IP}"

if [[ -z "$KEY_PATH" ]]; then
    echo "Usage: $0 <private-key-path> [target-private-ip]"
    exit 2
fi

if [[ ! -f "$KEY_PATH" ]]; then
    echo "Error: Private key file not found."
    exit 1
fi

if ! command -v ssh >/dev/null 2>&1; then
    echo "Error: SSH client is not installed."
    exit 127
fi

chmod 400 "$KEY_PATH"

echo "======================================"
echo " AWS Bastion SSH Connection"
echo "======================================"

echo "Bastion Host: $BASTION_PUBLIC_IP"
echo "Target Private IP: $TARGET_PRIVATE_IP"
echo

ssh -i "$KEY_PATH" \
    -o IdentitiesOnly=yes \
    -o "ProxyCommand=ssh -i $KEY_PATH -o IdentitiesOnly=yes -W %h:%p $BASTION_USER@$BASTION_PUBLIC_IP" \
    "$TARGET_USER@$TARGET_PRIVATE_IP"
```
