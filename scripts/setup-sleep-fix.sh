#!/usr/bin/env bash
set -euo pipefail

RULE_FILE="/etc/udev/rules.d/90-disable-spurious-wakeup.rules"

echo "==> Writing $RULE_FILE to prevent spurious s2idle wakeups (I2C touchpad/touchscreen + USB controllers)..."
sudo tee "$RULE_FILE" >/dev/null <<'EOF'
# Prevent spurious s2idle wakeups on Lenovo 82XM (Ryzen 7 5825U)
# Touchpad/touchscreen & USB still work normally when awake; laptop wakes via lid or power button.
ACTION=="add|bind", SUBSYSTEM=="i2c", KERNEL=="i2c-FTCS0038:00", ATTR{power/wakeup}="disabled"
ACTION=="add|bind", SUBSYSTEM=="i2c", KERNEL=="i2c-GTCH7503:00", ATTR{power/wakeup}="disabled"
ACTION=="add|bind", SUBSYSTEM=="pci", KERNEL=="0000:04:00.3", ATTR{power/wakeup}="disabled"
ACTION=="add|bind", SUBSYSTEM=="pci", KERNEL=="0000:04:00.4", ATTR{power/wakeup}="disabled"
EOF

echo "==> Reloading udev rules..."
sudo udevadm control --reload-rules
sudo udevadm trigger --subsystem-match=i2c --subsystem-match=pci

echo "==> Current wakeup states:"
grep -H "" \
  /sys/bus/i2c/devices/i2c-FTCS0038:00/power/wakeup \
  /sys/bus/i2c/devices/i2c-GTCH7503:00/power/wakeup \
  /sys/bus/pci/devices/0000:04:00.3/power/wakeup \
  /sys/bus/pci/devices/0000:04:00.4/power/wakeup 2>/dev/null || true
