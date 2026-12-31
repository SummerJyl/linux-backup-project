-- 595 Big Countries (Easy, start here)
-- Table World(name, continent, area, population, gdp)
-- Show name, population, area where area >= 3000000 OR population >= 25000000.
-- Say: "Select these columns from World where it's big in land or in people."
SELECT name, population, area
FROM World
Where area >= 3000000 OR population >= 25000000;