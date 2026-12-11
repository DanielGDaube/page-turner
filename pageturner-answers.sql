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