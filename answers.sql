USE salesdb;
-- Question 1: Total payment amount per date (top 5 latest)
SELECT 
    paymentDate,
    SUM(amount) AS total_amount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;

-- Question 2: Average credit limit per customer and country
SELECT 
    customerName,
    country,
    AVG(creditLimit) AS average_credit_limit
FROM customers
GROUP BY customerName, country;

-- Question 3: Total price for each product ordered
SELECT 
    productCode,
    quantityOrdered,
    SUM(priceEach * quantityOrdered) AS total_price
FROM orderdetails
GROUP BY productCode, quantityOrdered;

-- Question 4: Highest payment amount per check number
SELECT 
    checkNumber,
    MAX(amount) AS highest_payment
FROM payments
GROUP BY checkNumber;