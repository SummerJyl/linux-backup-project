#!/usr/bin/env bash
# 194 Transpose File (Medium, save for last)
# Turn columns into rows. Fields are separated by one space.
# Say: "For every field, add it to that column's line. At the end, print the lines."
# Tools: awk, NF (number of fields), NR (line number), END block
# Run: bash solution.sh
awk '{for (i=1; i<=NF; i++) a[i,NR]=$i; max=(NF>max?NF:max)} END {for (i=1; i<=max; i++) {for (j=1; j<=NR; j++) printf "%s%s", a[i,j], (j<NR?" ":"\n")}}' file.txt
