# 📺 Google TV & Android TV on Alternative Hardware

Deploy Android-based TV operating systems on Raspberry Pi or a bootable USB drive — turning budget hardware into a fully functional smart TV system.

---

## 🗺️ Project Overview

| Method | Hardware | OS | Use Case |
|--------|----------|----|----------|
| Pi 4 Build | Raspberry Pi 4 | LineageOS 20 (Android 13) | Dedicated TV box |
| Pi 3 Build | Raspberry Pi 3 | LineageOS 17.1 (Android 10) | Legacy / educational |
| USB Portable | Any PC (UEFI/BIOS) | Google TV ISO | Portable smart TV |

---

## 📦 Repository Structure

```
android-tv-alt/
├── README.md
├── docs/
│   ├── pi4-setup-guide.md        # LineageOS 20 on Pi 4
│   ├── pi3-setup-guide.md        # LineageOS 17.1 on Pi 3
│   └── usb-portable-guide.md     # Bootable USB Google TV on PC
├── scripts/
│   ├── expand-partition.sh       # Resize SD card after flashing
│   └── pi3-utils.sh              # Audio toggle, graphics driver switch
└── config/
    └── resolution.txt.example    # Pi 3 display resolution config
```

---

## ⚡ Quick Start

### Raspberry Pi 4
```
1. Flash LineageOS 20 image to SD card via Raspberry Pi Imager
2. Expand partition with scripts/expand-partition.sh or GParted
3. Boot into Recovery → install MindTheGapps ATV (ARM64)
4. Factory reset → reboot
```

### Raspberry Pi 3
```
1. Flash LineageOS 17.1 image to SD card
2. Configure resolution via config/resolution.txt.example
3. Skip GApps on Pi 3 (insufficient RAM)
```

### Portable USB (PC)
```
1. Write Google TV ISO to USB with Rufus (GPT + max persistence)
2. Recreate persistence partition as exFAT in Disk Management
3. Disable Secure Boot in BIOS
4. Boot USB → select kernel (Normal or External Display)
```

---

## 🧰 Hardware Requirements

### Raspberry Pi Builds

| Component | Pi 4 (Recommended) | Pi 3 (Legacy) |
|-----------|-------------------|---------------|
| Board | Raspberry Pi 4 (2GB+ RAM) | Raspberry Pi 3B/3B+ |
| Storage | 32GB+ Class 10 SD / USB SSD | 16GB+ Class 10 SD |
| Cooling | Heatsink + fan (mandatory for OC) | Basic heatsink |
| Input | USB/Bluetooth remote or keyboard | USB/Bluetooth remote |

### Portable USB Build

| Component | Requirement |
|-----------|-------------|
| USB Drive | USB 3.0 or external SSD, 64GB+ |
| PC | UEFI or legacy BIOS, Secure Boot **disabled** |
| Storage | 32GB `data.img` on a 64GB drive |

---

## 🔧 GApps Package Reference

| Package | Architecture | Use Case |
|---------|-------------|----------|
| MindTheGapps ATV ARM64 | Pi 4 | Play Store on Pi 4 |
| MindTheGapps ATV ARM | Pi 3 | Not recommended (low RAM) |
| Open GApps TVStock x86_64 | PC/USB | Full TV experience |
| Open GApps Pico | Any | Minimal — Play Store only |

---

## ⚠️ Known Limitations

- **Netflix** may not work — Widevine certification unavailable on custom builds
- **Pi 3** has no hardware video decoding — software-only playback
- **GApps on Pi 3** degrades performance significantly — avoid
- **SELinux** runs in permissive mode on Pi 3
- **Secure Boot** must be disabled for USB PC builds

---

## 🎮 Keyboard Shortcuts (USB/PC Build)

| Key | Action |
|-----|--------|
| `F1` | Home |
| `F2` | Back |
| Arrow keys | Navigate |
| `Enter` | Select |

---

## 🔑 Key Commands Reference

```bash
# Toggle Pi 3 audio output
su rpi3-audio.sh jack       # 3.5mm jack
su rpi3-audio.sh hdmi       # HDMI audio

# Switch Pi 3 graphics driver
su rpi3-graphics.sh mesa        # Hardware (MESA)
su rpi3-graphics.sh swiftshader # Software (required for 7" touchscreen)

# Sync hardware clock manually
su hwclock -w -f /dev/rtc0

# Enable root: Settings → System → Developer options → Root access
# Terminal:    Settings → System → Developer options → Local terminal
```

---

## 📚 References

- [LineageOS for Raspberry Pi](https://konstakang.com/devices/rpi4/)
- [MindTheGapps](https://github.com/MindTheGapps)
- [Open GApps](https://opengapps.org/)
- [Rufus](https://rufus.ie/)

---

## 📄 License

MIT — for personal and educational use only. LineageOS Pi 3 builds are non-commercial.
