#!/bin/bash

timestamp=$(/usr/bin/date "+%Y-%m-%d %H:%M:%S")
cpu=$(/usr/bin/top -bn1 | /usr/bin/grep "Cpu(s)" | /usr/bin/awk '{print $2+$4}') #prints top cpu usage, adds sys cpu and usr 
memory=$(/usr/bin/free | /usr/bin/awk 'NR==2{printf "%.2f" ,$3*100/$2}') #total free memory/total memory into
disk=$(/usr/bin/df -h / | /usr/bin/awk 'NR==2{print $5}') # total disk usage by usr
echo "${timestamp},${cpu},${memory},${disk},$(/usr/bin/hostname)" >> /var/log/server_log.csv 
