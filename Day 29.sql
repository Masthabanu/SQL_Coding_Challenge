-- You are creating a database for an online bookstore.
CREATE DATABASE bookstore;
USE bookstore;

-- Define a primary key for Books(BookID) and a foreign key in Orders(BookID) referencing Books

CREATE TABLE Books(
BookID INT PRIMARY KEY,
BookName VARCHAR(100),
ISBN VARCHAR(20)
);

CREATE TABLE Orders(
OrderID INT PRIMARY KEY,
BookID INT,
qty INT,
FOREIGN KEY (BookID) REFERENCES Books (BookID)
);

INSERT INTO Books VALUES
(101, 'The Alchemist', 'ISBN001'),
(102, 'Rich Dad Poor Dad', 'ISBN002'),
(103, 'Atomic Habits', 'ISBN003'),
(104, 'Think and Grow Rich', 'ISBN004'),
(105, 'Wings of Fire', 'ISBN005');

INSERT INTO Orders VALUES
(1, 101, 2),
(2, 102, 1),
(3, 103, 3),
(4, 101, 1),
(5, 105, 2);

-- Add a UNIQUE constraint to the ISBN column in Books. 

ALTER TABLE Books
MODIFY COLUMN ISBN VARCHAR(20) UNIQUE;

-- Demonstrate DELETE with WHERE clause and TRUNCATE for Orders table. 

DELETE FROM Orders
WHERE BookID = 101;

TRUNCATE TABLE Orders;

SELECT * FROM Orders;
SELECT * FROM Books;














