#!/bin/bash

# Toggle script
WINDOWS=$(hyprctl clients | awk '{print $1}')

for WIN in $WINDOWS; do
    CURRENT=$(hyprctl dispatch getopacity "$WIN" | awk '{print $2}')
    
    # Eğer tam opak değilse tam opak yap, değilse düşük opaklığa düşür
    if (( $(echo "$CURRENT < 1" | bc -l) )); then
        hyprctl dispatch opacity "$WIN" 1
    else
        hyprctl dispatch opacity "$WIN" 0.4  # arka plan görünür
    fi
done

