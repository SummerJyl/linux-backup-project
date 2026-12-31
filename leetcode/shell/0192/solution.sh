#!/usr/bin/env bash
# 192 Word Frequency (Medium)
# Count each word in words.txt. Print "word count", most frequent first.
# Say: "One word per line, sort, count the repeats, sort by number, tidy up."
# Tools: tr -s, sort, uniq -c, sort -rn, awk
# Run: bash solution.sh
tr -s '[:space:]' '\n' < words.txt | sort | uniq -c | sort -rn | awk '{print $2, $1}'