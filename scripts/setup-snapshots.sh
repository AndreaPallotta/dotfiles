#!/usr/bin/env bash
set -euo pipefail

echo "==> Ensuring Snapper, snap-pac, and btrfs-assistant are installed..."
sudo pacman -Syu --needed snapper snap-pac btrfs-assistant

if [[ ! -f /etc/snapper/configs/root ]]; then
  echo "==> Creating Snapper root configuration for /..."
  sudo snapper -c root create-config /
else
  echo "==> Snapper root config already exists, updating retention policy..."
fi

echo "==> Applying Snapper retention policy (5 hourly, 7 daily, 20 pacman snapshots)..."
sudo snapper -c root set-config \
  ALLOW_USERS="$USER" \
  TIMELINE_CREATE="yes" \
  TIMELINE_CLEANUP="yes" \
  TIMELINE_LIMIT_HOURLY="5" \
  TIMELINE_LIMIT_DAILY="7" \
  TIMELINE_LIMIT_WEEKLY="0" \
  TIMELINE_LIMIT_MONTHLY="0" \
  TIMELINE_LIMIT_YEARLY="0" \
  NUMBER_CLEANUP="yes" \
  NUMBER_LIMIT="20" \
  NUMBER_LIMIT_IMPORTANT="10"

echo "==> Enabling Snapper timeline and cleanup timers..."
sudo systemctl enable --now snapper-timeline.timer snapper-cleanup.timer

echo "==> Creating baseline snapshot..."
sudo snapper -c root create --description "Dev environment baseline"

echo "==> Current Snapper snapshots:"
sudo snapper -c root list
