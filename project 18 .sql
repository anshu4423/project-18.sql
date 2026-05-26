-- 1. Create a table with specific constraints
CREATE TABLE salespeople (
    salesman_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL, -- This field CANNOT be left empty
    city VARCHAR(50),          -- This field CAN be NULL
    commission DECIMAL(4,2)    -- This field CAN be NULL
);

-- 2. Insert test records (including missing/NULL values)
INSERT INTO salespeople (salesman_id, name, city, commission) VALUES
(5001, 'James Hoog', 'New York', 0.15),
(5002, 'Nail Knite', 'Paris', NULL),      -- Missing commission
(5003, 'Lauson Hen', NULL, 0.12),         -- Missing city
(5005, 'Pit Alex', 'London', 0.11),
(5006, 'Mc Lyon', 'Paris', 0.14),
(5007, 'Paul Adam', 'Rome', NULL);         -- Missing commission

-- 3. Query to FIND THE NULLS 
-- (Find salespeople who do not have a commission assigned)
SELECT salesman_id, name, city 
FROM salespeople 
WHERE commission IS NULL;

-- 4. Query to FIND THE NOT NULLS 
-- (Find salespeople who have both a city and a commission recorded)
SELECT * FROM salespeople 
WHERE city IS NOT NULL AND commission IS NOT NULL;
