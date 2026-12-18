
#!/bin/bash
# Simple Interest Calculator - Bash Script
# Formula: SI = (P * R * T) / 100

echo "Simple Interest Calculator"
echo "--------------------------"

# User Input
read -p "Enter Principal: " principal
read -p "Enter Rate of Interest (%): " rate
read -p "Enter Time Period (years): " time

# Calculate Simple Interest using bc for decimal calculation
simple_interest=$(echo "scale=2; $principal * $rate * $time / 100" | bc)
total_amount=$(echo "scale=2; $principal + $simple_interest" | bc)

# Output
echo "--------------------------"
echo "Principal: $principal"
echo "Rate of Interest: $rate%"
echo "Time Period: $time years"
echo "Simple Interest: $simple_interest"
echo "Total Amount: $total_amount"
