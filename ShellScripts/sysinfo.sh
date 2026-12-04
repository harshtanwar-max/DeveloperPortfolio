#!/bin/bash
# Author: Harsh Tanwar

#!/bin/bash
# Author: Harsh Tanwar

echo "=============================================="
echo "Name: Harsh Tanwar | Roll No: <2601730139> | Date: $(date +%d-%m-%Y)"
echo "=============================================="

echo ""
echo "--- CPU Information ---"
lscpu | grep "Model name"
echo "Cores: $(nproc)"

echo ""
echo "--- Memory (Total / Used) ---"
free -h | awk '/^Mem:/ {print "Total: " $2 "  Used: " $3}'

echo ""
echo "--- Top 3 Processes by CPU ---"
ps aux --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
