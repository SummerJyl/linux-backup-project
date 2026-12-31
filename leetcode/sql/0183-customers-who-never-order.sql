-- 183 Customers Who Never Order (Easy)
-- Tables Customers(id, name), Orders(id, customerId)
-- Show customers with no orders. Column name: Customers.
-- Say: "All customers, attach their orders, keep the ones with nothing attached."
-- Tools: LEFT JOIN, IS NULL
SELECT c.name AS Customers
FROM Customers c ON c.id = o.customerID
LEFT JOIN Orders o ON c.id = o.customerID
WHERE o.id IS NULL;