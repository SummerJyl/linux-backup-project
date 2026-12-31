#!/usr/bin/env bash
# 193 Valid Phone Numbers (Easy)
# Print lines of file.txt shaped like (123) 456-7890 or 123-456-7890.
# Say: "Show me lines that are, start to end, one of these two shapes."
# Tools: grep -E, ^ start, $ end, [0-9]{3}, | means or, \( \) real parentheses
# Run: bash solution.sh
grep -E '^(\([0-9]{3}\) [0-9]{3}-[0-9]{4}|[0-9]{3}-[0-9]{3}-[0-9]{4})$' file.txt
