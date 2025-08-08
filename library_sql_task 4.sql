SELECT * FROM books

SELECT AVG(copies_available) AS book_available FROM books

SELECT SUM(copies_available) FROM books

SELECT b.title,count(*) AS borrow_count
FROM loans l
JOIN books b ON l.book_id=b.book_id
GROUP BY b.title
ORDER BY borrow_count ASC
LIMIT 1

SELECT genre,count(*) AS total_books
	FROM books
    GROUP BY genre
    HAVING genre='Emotional'
    
SELECT * FROM loans

SELECT * FROM loans WHERE issue_date BETWEEN '2024-01-08'AND '2025-07-02

SELECT AVG(LENGTH(phone)) AS avg_number_lenght FROM members

SELECT 
    SUBSTR(address, INSTR(address, ',') + 2) AS city,
    COUNT(*) AS member_count
FROM members
GROUP BY city;

SELECT 
    SUBSTR(address, INSTR(address, ',') + 2) AS city,
    COUNT(*) AS member_count
FROM members
GROUP BY city
HAVING count(*)<=1


