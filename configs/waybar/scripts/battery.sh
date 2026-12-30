#!/usr/bin/env bash
BAT="/sys/class/power_supply/BAT0"

read_val() {
  [ -r "$BAT/$1" ] && read -r val < "$BAT/$1" && echo "$val" || echo "${2:-0}"
}

CAP=$(read_val capacity 0)
STATUS=$(read_val status "Unknown")
PROFILE=$(powerprofilesctl get 2>/dev/null || echo "balanced")

POWER_UW=$(read_val power_now 0)
ENERGY_NOW=$(read_val energy_now 0)
ENERGY_FULL=$(read_val energy_full 0)

# Если батарея отдаёт заряд в мкА·ч (charge_now) и ток в мкА (current_now)
if [ "$ENERGY_NOW" -eq 0 ]; then
  CHARGE_NOW=$(read_val charge_now 0)
  CHARGE_FULL=$(read_val charge_full 0)
  CURRENT_UA=$(read_val current_now 0)
  VOLTAGE_UV=$(read_val voltage_now 0)

  [ "$CURRENT_UA" -gt 0 ] && [ "$VOLTAGE_UV" -gt 0 ] && POWER_UW=$(( (CURRENT_UA * VOLTAGE_UV) / 1000000 ))

  if [ "$CURRENT_UA" -gt 0 ]; then
    if [ "$STATUS" = "Discharging" ]; then
      TOTAL_MINS=$(( (CHARGE_NOW * 60) / CURRENT_UA ))
      printf -v TIME_STR "%d ч %02d мин" $(( TOTAL_MINS / 60 )) $(( TOTAL_MINS % 60 ))
    elif [ "$STATUS" = "Charging" ] && [ "$CHARGE_FULL" -gt "$CHARGE_NOW" ]; then
      TOTAL_MINS=$(( ((CHARGE_FULL - CHARGE_NOW) * 60) / CURRENT_UA ))
      printf -v TIME_STR "%d ч %02d мин до 100%%" $(( TOTAL_MINS / 60 )) $(( TOTAL_MINS % 60 ))
    fi
  fi
elif [ "$POWER_UW" -gt 0 ]; then
  if [ "$STATUS" = "Discharging" ]; then
    TOTAL_MINS=$(( (ENERGY_NOW * 60) / POWER_UW ))
    printf -v TIME_STR "%d ч %02d мин" $(( TOTAL_MINS / 60 )) $(( TOTAL_MINS % 60 ))
  elif [ "$STATUS" = "Charging" ] && [ "$ENERGY_FULL" -gt "$ENERGY_NOW" ]; then
    TOTAL_MINS=$(( ((ENERGY_FULL - ENERGY_NOW) * 60) / POWER_UW ))
    printf -v TIME_STR "%d ч %02d мин до 100%%" $(( TOTAL_MINS / 60 )) $(( TOTAL_MINS % 60 ))
  fi
fi

if [ -z "$TIME_STR" ]; then
  if [ "$STATUS" = "Full" ] || [ "$STATUS" = "Not charging" ]; then
    TIME_STR="работа от сети"
  else
    TIME_STR="расчёт..."
  fi
fi

POWER_TENTHS=$(( POWER_UW / 100000 ))
POWER_W="$(( POWER_TENTHS / 10 )).$(( POWER_TENTHS % 10 ))"

case "$PROFILE" in
  performance) PROFILE_LABEL="Производительность (performance)" ;;
  power-saver) PROFILE_LABEL="Энергосбережение (power-saver)" ;;
  *)           PROFILE_LABEL="Сбалансированный (balanced)" ;;
esac

ICONS=("󰂎" "󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹")
IDX=$(( CAP / 10 ))
[ "$IDX" -gt 10 ] && IDX=10
ICON="${ICONS[$IDX]}"
CLASS="normal"

if [ "$STATUS" = "Charging" ]; then
  ICON="  "
  CLASS="charging"
elif [ "$CAP" -le 5 ]; then
  CLASS="critical"
elif [ "$CAP" -le 20 ]; then
  CLASS="warning"
fi

printf '{"text":"%s  %s%%","tooltip":"Заряд: %s%% (%s)\\nМощность: %s W\\nОсталось: %s\\nРежим питания: %s\\nЛКМ: сменить режим питания","class":"%s"}\n' \
  "$ICON" "$CAP" "$CAP" "$STATUS" "$POWER_W" "$TIME_STR" "$PROFILE_LABEL" "$CLASS"
