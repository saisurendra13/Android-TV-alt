# Raspberry Pi 4 — LineageOS 20 Setup Guide

Full walkthrough for installing LineageOS 20 (Android 13 TV) on a Raspberry Pi 4 with Google Play Store.

---

## Requirements

- Raspberry Pi 4 (2GB RAM minimum, 4GB recommended)
- 32GB+ SD card (Class 10 / A1) or USB 3.0 SSD
- HDMI cable + TV/monitor
- USB keyboard + mouse (initial setup only)
- A PC for flashing
- Empty USB drive (for GApps transfer)

---

## Step 1 — Download Files

**LineageOS 20 image:**
> https://konstakang.com/devices/rpi4/LineageOS20/

Download the `.img.xz` file and extract it to get the `.img` file.

**MindTheGapps (Android 13 / ARM64 / ATV):**
> https://github.com/MindTheGapps/13.0.0-arm64

Download the ATV zip — do not rename it.

---

## Step 2 — Flash the Image

1. Open **Raspberry Pi Imager**
2. Click **Choose OS** → **Use custom** → select the `.img` file
3. Click **Choose Storage** → select your SD card
4. Click **Write** and wait

---

## Step 3 — Expand the Storage Partition

The image leaves unallocated space on the SD card. Reclaim it:

**Option A — Script:**
```bash
chmod +x scripts/expand-partition.sh
sudo ./scripts/expand-partition.sh /dev/sdX   # replace sdX with your SD card
```

**Option B — GParted (GUI):**
1. Open GParted → select your SD card
2. Right-click the last partition → **Resize/Move**
3. Drag right handle to the end → **Apply**

---

## Step 4 — Copy GApps to USB Drive

1. Copy the `MindTheGapps-13.0.0-arm64-atv-*.zip` to the **root** of an empty USB drive
2. Do not put it inside any folder
3. Safely eject

---

## Step 5 — Boot into Recovery

1. Insert SD card into Pi 4
2. Plug the GApps USB drive into a USB port
3. Power on the Pi
4. At the boot screen, select **Recovery**

> Alternatively: **Settings → System → Developer options → Reboot to recovery**

---

## Step 6 — Install GApps

In the Recovery interface:

1. Tap **Apply update**
2. Tap **Apply from USB**
3. Select the MindTheGapps zip
4. Wait for installation to finish

---

## Step 7 — Factory Reset (Required)

Do not skip this step — it is required for GApps to work correctly.

1. Tap **Factory Reset** → confirm
2. Tap **Reboot system now**

---

## Step 8 — First Boot Setup

1. Connect to Wi-Fi
2. Sign into your Google account
3. Play Store will be available

---

## Step 9 — Performance Optimization

### Enable Performance Mode
**Settings → Raspberry Pi settings → CPU governor → Performance**

> Only enable with proper cooling (heatsink + fan).

### Optional Overclock
Edit `/boot/config.txt` and add:
```
arm_freq=1800
gpu_freq=600
over_voltage=2
```

---

## Step 10 — Developer Options (Optional)

1. Go to **Settings → Device Preferences → About**
2. Tap **Build number** 7 times
3. Go to **Settings → System → Developer options**
   - Root access → Apps and ADB
   - Local terminal → ON

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Black screen on boot | Use USB 3.0 SSD instead of SD card |
| GApps not found in recovery | Ensure zip is at USB root, not in a subfolder |
| Play Store missing after install | You skipped the factory reset — redo from Step 6 |
| Overheating / lag | Add heatsink + fan; disable overclock |
| Netflix not working | Expected — Widevine L1 not available on custom builds |
