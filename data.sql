-- Insert Sample Data
INSERT INTO Customers VALUES
(1, 'Rahul', 'India'),
(2, 'Sneha', 'India'),
(3, 'Michael', 'USA'),
(4, 'Emma', 'UK');

INSERT INTO Orders VALUES
(101, 1, '2024-01-02', 1200),
(102, 2, '2024-01-15', 800),
(103, 1, '2024-02-10', 1500),
(104, 3, '2024-02-12', 900);

INSERT INTO Products VALUES
(201, 'Laptop', 700),
(202, 'Headphones', 50),
(203, 'Keyboard', 40);

INSERT INTO OrderItems VALUES
(101, 201, 1),
(101, 202, 2),
(102, 202, 1),
(103, 201, 1),
(104, 203, 3);