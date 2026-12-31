-- 175 Combine Two Tables (Easy)
-- Tables Person(personId, lastName, firstName), Address(addressId, personId, city, state)
-- Show firstName, lastName, city, state for every person, even with no address.
-- Say: "Every person, plus their address if they have one."
-- Tools: LEFT JOIN ... ON
SELECT p.firstName, p.lastName, a.city, a.state
FROM Person p
LEFT JOIN Address a ON p.personID = a.personID;
test.personID