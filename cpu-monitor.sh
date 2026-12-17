
#!/bin/bash

# CPU Usage Monitor

echo "CPU PERFORMANCE MONITOR"
echo "-----------------------"

# Take first CPU reading
read -r cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

total1=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle1=$((idle + iowait))

# Wait for one second
sleep 1

# Take second CPU reading
read -r cpu user nice system idle iowait irq softirq steal guest guest_nice < /proc/stat

total2=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle2=$((idle + iowait))

# Calculate CPU usage
total_diff=$((total2 - total1))
idle_diff=$((idle2 - idle1))

cpu_usage=$(awk -v total="$total_diff" -v idle="$idle_diff" \
'BEGIN {
    if (total <= 0) print "0.00"
    else printf "%.2f", (total - idle) / total * 100
}')

echo "CPU Usage: ${cpu_usage}%"
