-- 584 Find Customer Referee (Easy)
-- Table Customer(id, name, referee_id)
-- Show names of customers NOT referred by customer 2, including those with no referee.
-- Say: "Names where the referee isn't 2, or there's no referee at all."
-- Hint: NULL needs IS NULL, not =
SELECT name
FROM Customer
WHERE referee_id != 2 OR referee_id IS NULL;