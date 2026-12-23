#!/bin/sh

while true; do

  mympc="mpc --host=$HOME/.config/mpd/socket"

  case "$($mympc status '[%state%]')" in
    "playing")
      song="$($mympc current -f '%title% - %album%') $($mympc status '(%songpos%#|%length%)') <span color='#6e6a86'>|</span> " ;;
    "paused")
      song=" $($mympc current -f '%title% - %album%') $($mympc status '(%songpos%#|%length%)') <span color='#6e6a86'>|</span> " ;;
    *)
      song="" ;;
  esac


  case "$(cat /sys/class/power_supply/BAT0/status)" in
    "Charging")
      batt="Chrg: $(cat /sys/class/power_supply/BAT0/capacity 2>/dev/null | head -n1)% <span color='#6e6a86'>|</span>" ;;
    *)
      batt="Batt: $(cat /sys/class/power_supply/BAT0/capacity 2>/dev/null | head -n1)% <span color='#6e6a86'>|</span>" ;;
  esac


  if echo $(wpctl get-volume @DEFAULT_AUDIO_SINK@) | grep -q "MUTED"; then
    vol=""
  else
    vol="Vol: $(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100) "%"}') <span color='#6e6a86'>|</span> "
  fi


  dt=" $(date +'%I:%M ')"

  echo "${song}${vol}${batt}${dt}"
  sleep 1
done
