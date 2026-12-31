#!/usr/bin/env bash
# Creates 9 LeetCode practice files in ~/leetcode. Never overwrites existing files.
set -euo pipefail
root="$HOME/leetcode"
mkdir -p "$root/sql"

new() {  # new <path> ; content comes from stdin
  mkdir -p "$(dirname "$1")"
  if [ -e "$1" ]; then echo "kept    $1"; cat >/dev/null; else cat >"$1"; echo "created $1"; fi
}

new "$root/shell/0192/solution.sh" <<'EOF'
#!/usr/bin/env bash
# 192 Word Frequency (Medium)
# Count each word in words.txt. Print "word count", most frequent first.
# Say: "One word per line, sort, count the repeats, sort by number, tidy up."
# Tools: tr -s, sort, uniq -c, sort -rn, awk
# Run: bash solution.sh
EOF
new "$root/shell/0192/words.txt" <<'EOF'
the day is sunny the the
the sunny is is
EOF

new "$root/shell/0193/solution.sh" <<'EOF'
#!/usr/bin/env bash
# 193 Valid Phone Numbers (Easy)
# Print lines of file.txt shaped like (123) 456-7890 or 123-456-7890.
# Say: "Show me lines that are, start to end, one of these two shapes."
# Tools: grep -E, ^ start, $ end, [0-9]{3}, | means or, \( \) real parentheses
# Run: bash solution.sh
EOF
new "$root/shell/0193/file.txt" <<'EOF'
987-123-4567
123 456 7890
(123) 456-7890
EOF

new "$root/shell/0194/solution.sh" <<'EOF'
#!/usr/bin/env bash
# 194 Transpose File (Medium, save for last)
# Turn columns into rows. Fields are separated by one space.
# Say: "For every field, add it to that column's line. At the end, print the lines."
# Tools: awk, NF (number of fields), NR (line number), END block
# Run: bash solution.sh
EOF
new "$root/shell/0194/file.txt" <<'EOF'
name age
alice 21
ryan 30
EOF

new "$root/sql/0595-big-countries.sql" <<'EOF'
-- 595 Big Countries (Easy, start here)
-- Table World(name, continent, area, population, gdp)
-- Show name, population, area where area >= 3000000 OR population >= 25000000.
-- Say: "Select these columns from World where it's big in land or in people."
EOF
new "$root/sql/0584-find-customer-referee.sql" <<'EOF'
-- 584 Find Customer Referee (Easy)
-- Table Customer(id, name, referee_id)
-- Show names of customers NOT referred by customer 2, including those with no referee.
-- Say: "Names where the referee isn't 2, or there's no referee at all."
-- Hint: NULL needs IS NULL, not =
EOF
new "$root/sql/0182-duplicate-emails.sql" <<'EOF'
-- 182 Duplicate Emails (Easy)
-- Table Person(id, email)
-- Show each email that appears more than once. Column name: Email.
-- Say: "Group by email, keep groups with more than one."
-- Tools: GROUP BY, HAVING, COUNT(*)
EOF
new "$root/sql/0183-customers-who-never-order.sql" <<'EOF'
-- 183 Customers Who Never Order (Easy)
-- Tables Customers(id, name), Orders(id, customerId)
-- Show customers with no orders. Column name: Customers.
-- Say: "All customers, attach their orders, keep the ones with nothing attached."
-- Tools: LEFT JOIN, IS NULL
EOF
new "$root/sql/0175-combine-two-tables.sql" <<'EOF'
-- 175 Combine Two Tables (Easy)
-- Tables Person(personId, lastName, firstName), Address(addressId, personId, city, state)
-- Show firstName, lastName, city, state for every person, even with no address.
-- Say: "Every person, plus their address if they have one."
-- Tools: LEFT JOIN ... ON
EOF
new "$root/sql/0181-employees-earning-more-than-managers.sql" <<'EOF'
-- 181 Employees Earning More Than Their Managers (Easy)
-- Table Employee(id, name, salary, managerId)
-- Show employees paid more than their manager. Column name: Employee.
-- Say: "Line each worker up with their boss, keep the ones who earn more."
-- Tools: join a table to itself using two nicknames (e and m)
EOF
echo "Done. Your files are in $root"