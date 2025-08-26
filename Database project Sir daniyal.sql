
CREATE DATABASE CafeOrders;
USE CafeOrders;


CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Phone VARCHAR(20)
);


CREATE TABLE Menu (
    ItemID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Price DECIMAL(8,2)
);


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    ItemID INT,
    Quantity INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ItemID) REFERENCES Menu(ItemID)
);


INSERT INTO Customers (Name, Phone) VALUES
('Ali Khan', '03001234567'),
('Sara Ahmed', '03112223344');


INSERT INTO Menu (Name, Price) VALUES
('Burger', 450),
('Pizza', 800),
('Cold Coffee', 250);


INSERT INTO Orders (CustomerID, ItemID, Quantity) VALUES
(1, 1, 2), 
(1, 3, 1), 
(2, 2, 1); 


SELECT o.OrderID, c.Name AS CustomerName, m.Name AS ItemName, o.Quantity, m.Price
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Menu m ON o.ItemID = m.ItemID;
