#!/usr/bin/env bash

# Simple Interest Calculator
# Formula: SI = (P * R * T) / 100
# Total Amount: A = P + SI

read -rp "Enter Principal amount: " principal
read -rp "Enter Rate of interest (% per annum): " rate
read -rp "Enter Time period (in years): " time_period

if ! [[ "$principal" =~ ^[0-9]+(\.[0-9]+)?$ ]] || ! [[ "$rate" =~ ^[0-9]+(\.[0-9]+)?$ ]] || ! [[ "$time_period" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
  echo "Error: Please enter valid non-negative numbers for principal, rate, and time period."
  exit 1
fi

simple_interest=$(awk -v p="$principal" -v r="$rate" -v t="$time_period" 'BEGIN { printf "%.2f", (p * r * t) / 100 }')
total_amount=$(awk -v p="$principal" -v si="$simple_interest" 'BEGIN { printf "%.2f", p + si }')

echo "----------------------------------------"
echo "Principal:       $principal"
echo "Rate of Interest: ${rate}%"
echo "Time Period:     ${time_period} years"
echo "Simple Interest: $simple_interest"
echo "Total Amount:    $total_amount"
echo "----------------------------------------"
