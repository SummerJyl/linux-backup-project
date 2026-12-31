-- 181 Employees Earning More Than Their Managers (Easy)
-- Table Employee(id, name, salary, managerId)
-- Show employees paid more than their manager. Column name: Employee.
-- Say: "Line each worker up with their boss, keep the ones who earn more."
-- Tools: join a table to itself using two nicknames (e and m)
SELECT e.name AS Employee
FROM Employee e
JOIN Employee m on e.managerID =m.id
WHERE e.salary > m.salary;