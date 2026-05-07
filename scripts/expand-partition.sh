#!/bin/bash
# =============================================================================
# expand-partition.sh — Expand SD card partition after LineageOS flash
# Usage: sudo ./expand-partition.sh /dev/sdX
# =============================================================================

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()  { echo -e "${GREEN}[INFO]${NC} $1"; }
warn()  { echo -e "${YELLOW}[WARN]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# --- Argument check ---
if [ -z "$1" ]; then
  error "No device specified. Usage: sudo ./expand-partition.sh /dev/sdX"
fi

DEVICE="$1"

if [ ! -b "$DEVICE" ]; then
  error "Device $DEVICE not found or is not a block device."
fi

if [ "$EUID" -ne 0 ]; then
  error "This script must be run as root: sudo ./expand-partition.sh $DEVICE"
fi

# --- Safety check ---
warn "This will resize the last partition on $DEVICE to use all available space."
warn "Make sure this is your SD card and NOT your system drive."
echo ""
read -rp "Type 'yes' to continue: " CONFIRM
if [ "$CONFIRM" != "yes" ]; then
  echo "Aborted."
  exit 0
fi

# --- Get last partition ---
LAST_PART=$(lsblk -lnpo NAME "$DEVICE" | tail -1)
PART_NUM=$(echo "$LAST_PART" | grep -o '[0-9]*$')

info "Expanding partition $PART_NUM on $DEVICE..."

# --- Use parted to resize ---
if ! command -v parted &>/dev/null; then
  info "Installing parted..."
  apt install parted -y
fi

parted "$DEVICE" resizepart "$PART_NUM" 100%

info "Running e2fsck and resize2fs..."
e2fsck -f "$LAST_PART"
resize2fs "$LAST_PART"

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Partition expanded successfully!      ${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
lsblk "$DEVICE"
