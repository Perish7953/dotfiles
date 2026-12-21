#!/bin/sh

while true; do

  batt=$(cat /sys/class/power_supply/BAT0/capacity 2>/dev/null | head -n1)
  dt=$(date +'%I:%M ')

  #if [[ $(mpc --host=$HOME/.config/mpd/socket status '[%state%]') == playing ]]; then
  #  song="$(mpc --host=$HOME/.config/mpd/socket current -f '%title% - %albumartist%')"
  #elif [[ $(mpc --host=$HOME/.config/mpd/socket status '[%state%]') == paused ]]; then
  #  song=" $(mpc --host=$HOME/.config/mpd/socket current -f '%title% - %albumartist%')"
  #else
  #  song=""
  #fi

  case "$(mpc --host=$HOME/.config/mpd/socket status '[%state%]')" in
    "playing")
      song="$(mpc --host=$HOME/.config/mpd/socket current -f '%title% - %albumartist%')" ;;
    "paused")
      song=" $(mpc --host=$HOME/.config/mpd/socket current -f '%title% - %albumartist%')" ;;
    *)
      song="" ;;
  esac


  echo "${song}  <span color='#6e6a86'>|</span>  Batt: ${batt}%  <span color='#6e6a86'>|</span>  ${dt}"
  sleep 1
done
