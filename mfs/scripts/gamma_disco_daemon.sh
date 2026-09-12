#!/bin/bash

OUTPUT="HDMI-4"

while true; do
    r=$(awk -v r=$RANDOM 'BEGIN { printf "%.2f", 0.3 + (r/32767)*1.7 }')
    g=$(awk -v r=$RANDOM 'BEGIN { printf "%.2f", 0.3 + (r/32767)*1.7 }')
    b=$(awk -v r=$RANDOM 'BEGIN { printf "%.2f", 0.3 + (r/32767)*1.7 }')
    
    xrandr --output "$OUTPUT" --gamma "$r":"$g":"$b"
    sleep 0.2
done
