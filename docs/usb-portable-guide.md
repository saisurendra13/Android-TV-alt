# Portable Google TV on USB Drive — PC Setup Guide

Turn any PC into a Google TV device using a bootable USB 3.0 drive or external SSD. No installation to the PC required.

---

## Requirements

- USB 3.0 drive or external SSD (64GB recommended)
- A PC with UEFI or legacy BIOS (Secure Boot **must be disabled**)
- **Rufus** (Windows) — https://rufus.ie/
- Google TV ISO image
- Windows Disk Management (built into Windows)

---

## Step 1 — Download Google TV ISO

Download the Google TV x86_64 ISO from your source and note the file location.

---

## Step 2 — Flash with Rufus

1. Open **Rufus** as Administrator
2. **Device** → select your USB drive
3. **Boot selection** → select the Google TV ISO
4. **Partition scheme:**
   - `GPT` for modern UEFI systems
   - `MBR` for older BIOS systems
5. **Persistent partition size** → drag slider to **maximum**
6. Click **Start** → accept any format warnings

---

## Step 3 — Recreate the Persistence Partition (exFAT)

Rufus creates a FAT32 persistence partition by default, which has a 4GB file size limit. This must be replaced with exFAT to support large app storage.

**On Windows:**

1. Press `Win + X` → **Disk Management**
2. Find your USB drive in the list
3. Right-click the **persistence** partition → **Delete Volume**
4. Right-click the unallocated space → **New Simple Volume**
5. Set size:
   - 16GB, 32GB, or 64GB depending on your drive
6. **File system → exFAT**
7. Complete the wizard

---

## Step 4 — Set Up Virtual Storage (VHD)

1. Open the USB drive in File Explorer
2. Move `system.sfs` from the boot partition to the new exFAT partition
3. Copy a pre-built `data.img` file to the exFAT partition

> **Recommended:** Use a 32GB `data.img` on a 64GB drive for best stability.

The `data.img` represents the internal storage of the Android TV system (installed apps, user data, settings).

---

## Step 5 — Disable Secure Boot in BIOS

1. Restart your PC and enter BIOS (usually `Del`, `F2`, or `F10` at startup)
2. Find **Secure Boot** under the Security or Boot tab
3. Set it to **Disabled**
4. Save and exit

> Secure Boot blocks unsigned operating systems. Google TV on USB is not signed.

---

## Step 6 — Boot from USB

1. Restart PC with the USB drive plugged in
2. Enter the boot menu (usually `F12`, `F8`, or `Esc` at startup)
3. Select your USB drive
4. At the Google TV boot menu, choose a kernel:

| Kernel Option | Use When |
|---------------|----------|
| Normal Kernel | Using the laptop's internal screen |
| External Display | Connected via HDMI or DisplayPort |

---

## Step 7 — First Boot Setup

1. Connect to Wi-Fi
2. Sign into your Google account
3. Install apps from the Play Store

---

## Navigation (Keyboard Shortcuts)

| Key | Action |
|-----|--------|
| `F1` | Home |
| `F2` | Back |
| `F3` | Multi-tasking / Recents |
| Arrow keys | Navigate UI |
| `Enter` | Select |
| `Esc` | Back |

A USB or Bluetooth Android TV remote also works.

---

## GApps for USB/PC Build

Use **Open GApps TVStock (x86_64)** for the best experience:
> https://opengapps.org/ → Platform: x86_64 → Android version matching your build → Variant: TVStock

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| PC won't boot from USB | Check BIOS boot order; ensure Secure Boot is OFF |
| Black screen after kernel select | Try the other kernel option (Normal vs External) |
| Apps won't install (storage full) | Recreate `data.img` with a larger size |
| System very slow | Use USB 3.0 SSD instead of a standard flash drive |
| Netflix not working | Expected — Widevine L1 not certified on custom builds |
| No Wi-Fi on some laptops | Some Intel Wi-Fi cards need drivers; use USB Wi-Fi adapter |
