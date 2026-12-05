```bash
#!/usr/bin/env bash

# AWS VPC Peering Connectivity Test
# Usage: ./connectivity-test.sh <target-private-ip>

set -u

TARGET_IP="${1:-}"

if [[ -z "$TARGET_IP" ]]; then
    echo "Usage: $0 <target-private-ip>"
    echo "Example: $0 10.20.1.33"
    exit 2
fi

if ! command -v ping >/dev/null 2>&1; then
    echo "Error: ping utility is not installed."
    exit 127
fi

echo "======================================"
echo " AWS VPC Peering Connectivity Test"
echo "======================================"

echo "Target Private IP: $TARGET_IP"
echo "Sending 4 ICMP requests..."
echo

ping -c 4 -W 2 "$TARGET_IP"
RESULT=$?

echo

if [[ $RESULT -eq 0 ]]; then
    echo "SUCCESS: Connectivity established."
else
    echo "FAILED: Connectivity test unsuccessful."
    echo "Check routing, Security Groups and instance status."
fi

exit "$RESULT"
```
