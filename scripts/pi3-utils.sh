#!/bin/bash
# =============================================================================
# pi3-utils.sh — Raspberry Pi 3 utility helpers for LineageOS 17.1
# Run from the Android terminal with root: su
# =============================================================================

USAGE="
Pi 3 Utility Script
-------------------
Usage: su pi3-utils.sh <command>

Commands:
  audio hdmi        Switch audio output to HDMI
  audio jack        Switch audio output to 3.5mm jack
  graphics mesa     Switch to hardware graphics driver (MESA)
  graphics swift    Switch to software graphics driver (SwiftShader)
  rtc-sync          Sync system time to hardware RTC clock
  info              Show current audio/graphics config
  help              Show this message
"

# --- Helpers ---
info()  { echo "[INFO] $1"; }
error() { echo "[ERROR] $1"; exit 1; }

# --- Commands ---
case "$1" in

  audio)
    case "$2" in
      hdmi)
        info "Switching audio to HDMI..."
        su rpi3-audio.sh hdmi
        info "Done. Reboot may be required."
        ;;
      jack)
        info "Switching audio to 3.5mm jack..."
        su rpi3-audio.sh jack
        info "Done. Reboot may be required."
        ;;
      *)
        error "Unknown audio target. Use: audio hdmi | audio jack"
        ;;
    esac
    ;;

  graphics)
    case "$2" in
      mesa)
        info "Switching to MESA hardware graphics driver..."
        su rpi3-graphics.sh mesa
        info "Done. Reboot required."
        ;;
      swift|swiftshader)
        info "Switching to SwiftShader software graphics driver..."
        info "(Required for official Raspberry Pi 7-inch touchscreen)"
        su rpi3-graphics.sh swiftshader
        info "Done. Reboot required."
        ;;
      *)
        error "Unknown driver. Use: graphics mesa | graphics swift"
        ;;
    esac
    ;;

  rtc-sync)
    info "Syncing system time to hardware RTC..."
    hwclock -w -f /dev/rtc0
    info "RTC sync complete."
    hwclock -r -f /dev/rtc0
    ;;

  info)
    echo "--- Pi 3 System Info ---"
    echo "Kernel : $(uname -r)"
    echo "Uptime : $(uptime -p)"
    echo "Memory : $(free -h | awk '/Mem/{print $3 " used / " $2 " total"}')"
    echo "Storage: $(df -h / | awk 'NR==2{print $3 " used / " $2 " total"}')"
    ;;

  help|--help|-h|"")
    echo "$USAGE"
    ;;

  *)
    error "Unknown command: $1. Run 'su pi3-utils.sh help' for usage."
    ;;

esac
