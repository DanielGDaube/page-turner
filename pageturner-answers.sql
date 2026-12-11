-- Q1
SELECT title, price FROM books ORDER BY price DESC;

-- Q2
SELECT title, publication_year FROM books WHERE publication_year > 2000;

-- Q3
SELECT * FROM customers WHERE country = "USA";

-- Q4
SELECT DISTINCT country FROM customers;

-- Q5
SELECT title, price FROM books ORDER BY price LIMIT 5;

-- Q6
SELECT title FROM books WHERE title LIKE '%Foundation%';

-- Q7
SELECT * FROM books WHERE stock_quantity = 0;

-- Q8
SELECT COUNT(*) AS BookCount FROM books;

-- Q9
SELECT ROUND(AVG(price),2) AS AveragePrice FROM books;

-- Q10
SELECT MAX(price) AS HighestPrice, MIN(price) AS LowestPrice FROM books;

-- Q11
SELECT COUNT(*) AS GenreCount, g.name AS GenreName FROM books b 
INNER JOIN genres g ON b.genre_id = g.genre_id 
GROUP BY b.genre_id;

-- Q12
SELECT SUM(stock_quantity) AS StockQuantity, g.name AS GenreName FROM books b 
INNER JOIN genres g ON b.genre_id = g.genre_id 
GROUP BY b.genre_id;

-- Q13
SELECT g.name AS GenreCountAbove3 FROM books b 
INNER JOIN genres g ON b.genre_id = g.genre_id 
GROUP BY b.genre_id HAVING COUNT(*) > 3;

-- Q14
SELECT COUNT(*) AS Orders, status FROM orders GROUP BY status;

-- Q15
SELECT b.title, CONCAT(a.first_name, " ", a.last_name) AS Author FROM books b
INNER JOIN authors a ON b.author_id = a.author_id;

-- Q16
SELECT b.title, g.name AS Genre FROM books b
INNER JOIN genres g ON b.genre_id = g.genre_id;

-- Q17
SELECT o.order_id, o.order_date, CONCAT(c.first_name, " ", c.last_name) AS Customer FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- Q18
SELECT o.order_item_id, b.title, o.quantity, o.unit_price FROM books b
INNER JOIN order_items o ON b.book_id = o.book_id;

-- Q19
SELECT CONCAT(a.first_name, " ", a.last_name) AS Author, COUNT(b.author_id) AS BookCount FROM authors a
LEFT JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id;

-- Q20
SELECT CONCAT(c.first_name, " ", c.last_name) AS Customer, COUNT(o.customer_id) AS Orders FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id;

-- Q21
SELECT b.title, ROUND(AVG(r.rating),1) AS AverageRating FROM books b
INNER JOIN reviews r ON b.book_id = r.book_id
GROUP BY b.book_id;

-- Q22
SELECT * FROM books WHERE price > 
(SELECT AVG(price) FROM books);

-- Q23
SELECT * FROM books b WHERE NOT EXISTS 
(SELECT book_id FROM order_items o WHERE o.book_id = b.book_id);

-- Q24
SELECT CONCAT(c.first_name, " ", c.last_name) AS Customer FROM customers c WHERE NOT EXISTS
(SELECT customer_id FROM orders o WHERE o.customer_id = c.customer_id);

-- Q25
SELECT b.title, COUNT(r.book_id) AS Reviews FROM books b
LEFT JOIN reviews r ON b.book_id = r.book_id
GROUP BY b.book_id
ORDER BY COUNT(b.book_id) DESC LIMIT 1;