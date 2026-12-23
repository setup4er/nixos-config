#!/usr/bin/env bash

cur=$(powerprofilesctl get)

case "$cur" in
  "balanced")
    next="performance"
    label="Производительность (Performance)"
    icon="power-profile-performance-symbolic"
    ;;
  "performance")
    next="power-saver"
    label="Энергосбережение (Power Saver)"
    icon="power-profile-power-saver-symbolic"
    ;;
  *)
    next="balanced"
    label="Баланс (Balanced)"
    icon="power-profile-balanced-symbolic"
    ;;
esac

powerprofilesctl set "$next"
swayosd-client --custom-icon "$icon" --custom-message "$label"

