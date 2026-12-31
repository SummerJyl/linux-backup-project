-- 182 Duplicate Emails (Easy)
-- Table Person(id, email)
-- Show each email that appears more than once. Column name: Email.
-- Say: "Group by email, keep groups with more than one."
-- Tools: GROUP BY, HAVING, COUNT(*)
SELECT email AS Email
FROM Person
GROUP BY email
HAVING COUNT(*) > 1;