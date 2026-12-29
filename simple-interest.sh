#!/bin/bash

echo "Simple Interest Calculator"

read -p "Enter Principal Amount: " principal
read -p "Enter Rate of Interest: " rate
read -p "Enter Time in Years: " time

awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN {
    interest = (p * r * t) / 100
    total = p + interest
    printf "Simple Interest: %.2f\n", interest
    printf "Total Amount: %.2f\n", total
}'
