# Raspberry Pi 3 — LineageOS 17.1 (Android 10 TV) Setup Guide

Legacy setup guide for running Android TV on a Raspberry Pi 3B/3B+.

> ⚠️ This build is discontinued and intended for **personal/educational use only** under a non-commercial license.

---

## Requirements

- Raspberry Pi 3B or 3B+
- 16GB+ Class 10 SD card
- HDMI cable + TV/monitor
- USB keyboard or compatible remote
- PC for flashing

---

## Supported Features

| Category | Working | Not Working |
|----------|---------|-------------|
| Connectivity | Wi-Fi, Ethernet, Bluetooth, USB GPS | SELinux (permissive mode only) |
| Peripherals | Mouse, Keyboard, IR Remotes, Touchscreens | Hardware video decoding/encoding |
| Audio/Visual | HDMI, 3.5mm jack, USB Microphones | (Software decoding only) |
| Expansion | GPIO, I2C, SPI, RTC | — |

> ⚠️ No hardware video decoding means all video is decoded in software. This significantly limits streaming performance.

---

## Step 1 — Download LineageOS 17.1

> https://konstakang.com/devices/rpi3/LineageOS17.1/

Download the `.img.xz` and extract to `.img`.

---

## Step 2 — Flash the Image

1. Open **Raspberry Pi Imager**
2. **Choose OS** → **Use custom** → select `.img`
3. **Choose Storage** → select SD card
4. Click **Write**

---

## Step 3 — Configure Resolution

The default resolution is **1280x720**. To change it:

1. Copy `config/resolution.txt.example` to the SD card's `/boot/` partition as `resolution.txt`
2. Edit the file and set your desired resolution (see the example file for options)

---

## Step 4 — First Boot

Insert SD card, connect HDMI + keyboard, and power on. The first boot may take 2–3 minutes.

---

## Step 5 — GApps (Optional — Not Recommended)

Installing GApps on the Pi 3 is **strongly discouraged**. The Pi 3's limited RAM causes severe performance degradation with Google services running in the background.

If you still want to proceed, use MindTheGapps ARM (Android 10) — the same recovery install process as Pi 4 applies, but expect sluggish performance.

---

## Step 6 — Audio Configuration

Toggle audio output between HDMI and the 3.5mm jack:

```bash
# Switch to 3.5mm jack
su rpi3-audio.sh jack

# Switch to HDMI audio
su rpi3-audio.sh hdmi
```

Or go to **Settings → Sound** in the UI.

---

## Step 7 — Graphics Driver

```bash
# Hardware rendering (default — use for most cases)
su rpi3-graphics.sh mesa

# Software rendering (required for official 7" Raspberry Pi touchscreen)
su rpi3-graphics.sh swiftshader
```

---

## Step 8 — DIY Power Button (Optional)

Connect a momentary push button between **GPIO21** and **Ground** on the Pi 3's GPIO header. This acts as a hardware power button.

---

## Step 9 — Developer Options

1. **Settings → Device Preferences → About** → tap **Build number** 7 times
2. **Settings → System → Developer options**
   - Root access → Apps and ADB
   - Local terminal → ON

### Sync Hardware Clock Manually
```bash
su hwclock -w -f /dev/rtc0
```

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Laggy UI | Normal on Pi 3 — avoid GApps, close background apps |
| Wrong resolution | Edit `/boot/resolution.txt` — see `config/resolution.txt.example` |
| No audio | Run `su rpi3-audio.sh hdmi` or `su rpi3-audio.sh jack` |
| Touchscreen not working | Switch to SwiftShader: `su rpi3-graphics.sh swiftshader` |
| No internet | Check Wi-Fi settings; Ethernet is more reliable on Pi 3 |
