SELECT *
FROM customers
LIMIT 5;

SELECT COUNT(*)
FROM customers;

SELECT COUNT(*) FROM customers WHERE country = 'USA';

SELECT country, COUNT(*) AS total_customers FROM customers GROUP BY country ORDER BY total_customers DESC;

SELECT COUNT(*) FROM customers WHERE country = 'USA';

SELECT country, COUNT(*) AS total_customers
FROM customers
GROUP BY country
ORDER BY total_customers DESC
LIMIT 5;

SELECT
    customers.customerName,
    orders.orderNumber,
    orders.status
FROM customers
INNER JOIN orders
ON customers.customerNumber = orders.customerNumber;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT
    customers.customerName,
    COUNT(orders.orderNumber) AS total_orders
FROM customers
INNER JOIN orders
ON customers.customerNumber = orders.customerNumber
GROUP BY customers.customerName
ORDER BY total_orders DESC
LIMIT 10;

SELECT
    customers.customerNumber,
    customers.customerName,
    orders.orderNumber
FROM customers
LEFT JOIN orders
ON customers.customerNumber = orders.customerNumber;

SELECT
    customers.customerNumber,
    customers.customerName
FROM customers
LEFT JOIN orders
ON customers.customerNumber = orders.customerNumber
WHERE orders.orderNumber IS NULL;

SELECT
    customers.customerName,
    SUM(payments.amount) AS total_payment
FROM customers
INNER JOIN payments
ON customers.customerNumber = payments.customerNumber
GROUP BY customers.customerNumber, customers.customerName
ORDER BY total_payment DESC
LIMIT 10;

SELECT
    customers.customerNumber,
    customers.customerName
FROM customers
LEFT JOIN orders
ON customers.customerNumber = orders.customerNumber
WHERE orders.orderNumber IS NULL;

SELECT
    products.productName,
    SUM(orderdetails.quantityOrdered) AS total_quantity_sold
FROM products
INNER JOIN orderdetails
ON products.productCode = orderdetails.productCode
GROUP BY products.productCode, products.productName
ORDER BY total_quantity_sold DESC
LIMIT 10;

SELECT
    products.productName,
    SUM(orderdetails.quantityOrdered * orderdetails.priceEach) AS total_revenue
FROM products
INNER JOIN orderdetails
ON products.productCode = orderdetails.productCode
GROUP BY products.productCode, products.productName
ORDER BY total_revenue DESC
LIMIT 10;

SELECT
    strftime('%Y-%m', orders.orderDate) AS sales_month,
    SUM(orderdetails.quantityOrdered * orderdetails.priceEach) AS monthly_revenue
FROM orders
INNER JOIN orderdetails
ON orders.orderNumber = orderdetails.orderNumber
GROUP BY sales_month
ORDER BY sales_month;

SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;

SELECT
    orders.orderNumber,
    orders.orderDate,
    orders.status,
    SUM(orderdetails.quantityOrdered * orderdetails.priceEach) AS order_revenue
FROM orders
INNER JOIN orderdetails
ON orders.orderNumber = orderdetails.orderNumber
GROUP BY orders.orderNumber, orders.orderDate, orders.status
ORDER BY order_revenue DESC
LIMIT 10;