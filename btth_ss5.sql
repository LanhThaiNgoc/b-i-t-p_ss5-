DROP TABLE IF EXISTS Customers;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(255),
    Email VARCHAR(255),
    RegistrationDate DATE,
    City VARCHAR(100),
    Status VARCHAR(50)
);
INSERT INTO Customers (CustomerID, FullName, Email, RegistrationDate, City, Status) VALUES
(1, 'Nguyen Van An', 'an.nguyen@email.com', '2023-01-15', 'Ho Chi Minh', 'Active'),
(2, 'Tran Thi Ba', 'ba.tran@email.com', '2023-02-20', 'Hanoi', 'Active'),
(3, 'Le Van Cuong', 'cuong.le@email.com', '2023-02-25', 'Da Nang', 'Inactive'),
(4, 'Pham Thi Dung', 'dung.pham@email.com', '2023-03-10', 'Hanoi', 'Potential'),
(5, 'Hoang Van Em', 'em.hoang@email.com', '2023-04-01', 'Ho Chi Minh', 'Active');

-- nhiệm vụ 1
INSERT INTO Customers (CustomerID, FullName, Email, RegistrationDate, City, Status)
VALUES (6, 'Ly Thi Giang', 'giang.ly@email.com', '2023-05-20', 'Can Tho', 'Potential');

-- nhiệm vụ 2
-- a. lấy các danh sách tên gmail 
SELECT FullName, Email
FROM Customers;
-- b. 
SELECT DISTINCT City
FROM Customers;
-- c. 
SELECT *
FROM Customers
ORDER BY RegistrationDate DESC;
-- d. 
SELECT *
FROM Customers
WHERE City = 'Hanoi';
-- e.
SELECT *
FROM Customers
WHERE City = 'Ho Chi Minh'
  AND Status = 'Active';

-- nhiệm vụ 3. cập nhật và xóa dữ liệu 
-- a. 
UPDATE Customers
SET Status = 'Active'
WHERE CustomerID = 3;
-- b.
SELECT *
FROM Customers
WHERE CustomerID = 3;
-- c.
DELETE FROM Customers
WHERE CustomerID = 4;


