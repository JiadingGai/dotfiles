#!/bin/sh

export LC_ALL=C

# Use the second sample so CPU usage reflects a measured interval.
snapshot=$(/usr/bin/top -l 2 -s 1 -n 0 2>/dev/null)
cpu=$(printf '%s\n' "$snapshot" | /usr/bin/awk '
    /^CPU usage:/ { idle = $7 }
    END { if (idle != "") printf "%.0f%%", 100 - idle }
')
ram=$(printf '%s\n' "$snapshot" | /usr/bin/awk '/^PhysMem:/ { used = $2 } END { print used }')
total=$(/usr/sbin/sysctl -n hw.memsize 2>/dev/null | /usr/bin/awk 'NF { printf "%.0fG", $1 / 1073741824 }')
disk=$(/bin/df -P "$HOME" 2>/dev/null | /usr/bin/awk 'NR == 2 { print $5 }')
battery=$(/usr/bin/pmset -g batt 2>/dev/null | /usr/bin/awk '
    match($0, /[0-9]+%/) { print substr($0, RSTART, RLENGTH); exit }
')

printf 'CPU %s · RAM %s · Disk %s' "${cpu:-?}" "${ram:-?}${total:+/$total}" "${disk:-?}"
if [ -n "$battery" ]; then
    printf ' · Bat %s' "$battery"
fi
printf '\n'
