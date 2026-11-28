DROP DATABASE IF EXISTS budget_tracker;
CREATE DATABASE budget_tracker;
USE budget_tracker;

CREATE TABLE expenses (
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100),
amount DECIMAL (10,2),
category VARCHAR(50),
expense_date DATE 
);

INSERT INTO expenses (name, amount, category, expense_date) VALUES
('Groceries', 85.50, 'Food', '2026-11-20'),
('Gas', 40.00, 'Transport', '2026-11-21'),
('Coffee', 5.75, 'Food', '2026-11-22');

SELECT * FROM expenses;

SELECT SUM(amount) AS total_spent FROM expenses;

SELECT category, SUM(amount) AS total_by_category
FROM expenses
GROUP BY category;