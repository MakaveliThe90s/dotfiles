#!/usr/bin/env bash

INTERFACE="enp7s0"

RX1=$(cat /sys/class/net/$INTERFACE/statistics/rx_bytes)
TX1=$(cat /sys/class/net/$INTERFACE/statistics/tx_bytes)
sleep 1
RX2=$(cat /sys/class/net/$INTERFACE/statistics/rx_bytes)
TX2=$(cat /sys/class/net/$INTERFACE/statistics/tx_bytes)

RX=$((RX2 - RX1))
TX=$((TX2 - TX1))

# Convert to MB/s
RX_MB=$(awk "BEGIN {printf \"%.1f\", $RX/1024/1024}")
TX_MB=$(awk "BEGIN {printf \"%.1f\", $TX/1024/1024}")

echo "↓ ${RX_MB} MB ↑ ${TX_MB} MB"

