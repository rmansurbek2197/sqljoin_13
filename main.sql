CREATE TABLE Employees (
  EmployeeID int,
  Name varchar(255),
  ManagerID int
);

INSERT INTO Employees (EmployeeID, Name, ManagerID)
VALUES
(1, 'John', NULL),
(2, 'Alice', 1),
(3, 'Bob', 1),
(4, 'Mike', 2),
(5, 'Emma', 2),
(6, 'Tom', 3),
(7, 'Linda', 3),
(8, 'Jack', 4),
(9, 'Sarah', 4),
(10, 'David', 5);

SELECT E1.Name AS Employee, E2.Name AS Manager
FROM Employees E1
LEFT JOIN Employees E2
ON E1.ManagerID = E2.EmployeeID;

SELECT E1.Name AS Level1, E2.Name AS Level2, E3.Name AS Level3
FROM Employees E1
LEFT JOIN Employees E2
ON E1.EmployeeID = E2.ManagerID
LEFT JOIN Employees E3
ON E2.EmployeeID = E3.ManagerID;

SELECT E1.Name AS Level1, E2.Name AS Level2, E3.Name AS Level3, E4.Name AS Level4
FROM Employees E1
LEFT JOIN Employees E2
ON E1.EmployeeID = E2.ManagerID
LEFT JOIN Employees E3
ON E2.EmployeeID = E3.ManagerID
LEFT JOIN Employees E4
ON E3.EmployeeID = E4.ManagerID;

SELECT E1.Name AS Level1, E2.Name AS Level2, E3.Name AS Level3, E4.Name AS Level4, E5.Name AS Level5
FROM Employees E1
LEFT JOIN Employees E2
ON E1.EmployeeID = E2.ManagerID
LEFT JOIN Employees E3
ON E2.EmployeeID = E3.ManagerID
LEFT JOIN Employees E4
ON E3.EmployeeID = E4.ManagerID
LEFT JOIN Employees E5
ON E4.EmployeeID = E5.ManagerID;

SELECT COUNT(*) AS TotalEmployees, E2.Name AS Manager
FROM Employees E1
LEFT JOIN Employees E2
ON E1.ManagerID = E2.EmployeeID
GROUP BY E2.Name;

SELECT E1.Name AS Employee, E2.Name AS Manager, E3.Name AS GrandManager
FROM Employees E1
LEFT JOIN Employees E2
ON E1.ManagerID = E2.EmployeeID
LEFT JOIN Employees E3
ON E2.ManagerID = E3.EmployeeID;