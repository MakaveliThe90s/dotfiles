#!/bin/bash

text=$(playerctl metadata --format "{{ title }} - {{ artist }}" 2>/dev/null)
width=51   # eşik: bu kadar karakterden sonra kaydır
delay=0.3  # kayma hızı
view=50    # ekranda aynı anda gözükecek kısım

if [ -z "$text" ]; then
    echo "No song"
    exit
fi

# Eğer yazı kısa ise sabit göster
if [ ${#text} -le $width ]; then
    echo "$text"
    exit
fi

# Uzun şarkılar için scroll
i=0
while true; do
    part="${text:i:view}"
    if [ ${#part} -lt $view ]; then
        part="$part${text:0:$((view - ${#part}))}"
    fi
    echo "$part"
    sleep $delay
    i=$(( (i+1) % ${#text} ))
done

