#!/usr/bin/env bash
# Creates 10 more practice files in ~/leetcode. Never overwrites existing files.
set -euo pipefail
root="$HOME/leetcode"
mkdir -p "$root/typescript" "$root/python"

new() {  # new <path> ; content comes from stdin
  if [ -e "$1" ]; then echo "kept    $1"; cat >/dev/null; else cat >"$1"; echo "created $1"; fi
}

ts() {  # ts <file> <title> <job> <say> <hint> <signature>
  printf '// %s\n// %s\n// Say: "%s"\n// Hint: %s\n\n%s\n  \n}\n' "$2" "$3" "$4" "$5" "$6" | new "$root/typescript/$1"
}

py() {  # py <file> <title> <job> <say> <hint> <signature>
  printf '# %s\n# %s\n# Say: "%s"\n# Hint: %s\n\nclass Solution:\n    def %s:\n        pass\n' "$2" "$3" "$4" "$5" "$6" | new "$root/python/$1"
}

ts 2620-counter.ts "2620 Counter (Easy)" "Return a function that gives n, then n+1, and so on." \
  "Remember a number, hand it back, then add one." "closure, n++" \
  "function createCounter(n: number): () => number {"
ts 2635-map.ts "2635 Apply Transform Over Each Element (Easy)" "Write your own map, without using .map." \
  "Go through each item, change it, keep the result." "loop, pass the value and index" \
  "function map(arr: number[], fn: (n: number, i: number) => number): number[] {"
ts 2626-reduce.ts "2626 Array Reduce Transformation (Easy)" "Write your own reduce, without using .reduce." \
  "Start with init, fold in one number at a time." "for...of, one running value" \
  $'type Fn = (accum: number, curr: number) => number\n\nfunction reduce(nums: number[], fn: Fn, init: number): number {'
ts 2623-memoize.ts "2623 Memoize (Medium)" "Cache results so the same arguments never run fn twice." \
  "Seen these inputs? Return the saved answer. If not, work it out and save it." "Map, JSON.stringify(args)" \
  "function memoize(fn: (...args: number[]) => number) {"
ts 2627-debounce.ts "2627 Debounce (Medium)" "Run fn only after t milliseconds pass with no new call." \
  "New call? Cancel the old timer and start a fresh one." "setTimeout, clearTimeout" \
  "function debounce(fn: (...args: number[]) => void, t: number) {"

py 0217_contains_duplicate.py "217 Contains Duplicate (Easy)" "True if any number appears twice." \
  "Have I seen this one before?" "set" "containsDuplicate(self, nums: list[int]) -> bool"
py 0001_two_sum.py "1 Two Sum (Easy)" "Return the positions of two numbers that add to target." \
  "What number do I need, and have I already seen it?" "dictionary of number to position" \
  "twoSum(self, nums: list[int], target: int) -> list[int]"
py 0242_valid_anagram.py "242 Valid Anagram (Easy)" "True if t uses exactly the letters of s." \
  "Count each letter in both and compare." "collections.Counter or a dictionary" \
  "isAnagram(self, s: str, t: str) -> bool"
py 0020_valid_parentheses.py "20 Valid Parentheses (Easy)" "True if every bracket closes in the right order." \
  "Stack up the openers; each closer must match the top one." "list as a stack, append and pop" \
  "isValid(self, s: str) -> bool"
py 0121_best_time_stock.py "121 Best Time to Buy and Sell Stock (Easy)" "Biggest profit from one buy, then one later sell." \
  "Track the cheapest day so far and the best profit so far." "one loop, min and max" \
  "maxProfit(self, prices: list[int]) -> int"
echo "Done. Your files are in $root"
