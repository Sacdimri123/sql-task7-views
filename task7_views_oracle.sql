
-- Task 7: Creating and Using Views (Oracle SQL)
SET DEFINE OFF;

-- 1) Simple view: books with authors
CREATE OR REPLACE VIEW vw_books_authors AS
SELECT b.book_id, b.title, a.name AS author_name
FROM books b
JOIN book_authors ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id;

-- Usage: select from view
SELECT * FROM vw_books_authors ORDER BY book_id;

-- 2) View with join and filter: currently borrowed books
CREATE OR REPLACE VIEW vw_current_borrowings AS
SELECT br.borrow_id, m.name AS member_name, b.title AS book_title, br.borrow_date, br.due_date
FROM borrowings br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
WHERE br.status = 'borrowed';

-- Usage
SELECT * FROM vw_current_borrowings ORDER BY borrow_date;

-- 3) Aggregated view: borrow count per member
CREATE OR REPLACE VIEW vw_member_borrow_count AS
SELECT m.member_id, m.name, COUNT(br.borrow_id) AS borrow_count
FROM members m
LEFT JOIN borrowings br ON m.member_id = br.member_id
GROUP BY m.member_id, m.name;

-- Usage
SELECT * FROM vw_member_borrow_count ORDER BY borrow_count DESC;

-- 4) Aggregated view: book borrowing summary
CREATE OR REPLACE VIEW vw_book_borrow_summary AS
SELECT b.book_id, b.title,
       COUNT(br.borrow_id) AS times_borrowed,
       MAX(br.borrow_date) AS last_borrowed
FROM books b
LEFT JOIN borrowings br ON b.book_id = br.book_id
GROUP BY b.book_id, b.title;

-- Usage
SELECT * FROM vw_book_borrow_summary ORDER BY times_borrowed DESC;

-- 5) Security/abstraction example: public view (only names + emails of members)
CREATE OR REPLACE VIEW vw_member_contacts AS
SELECT name, email FROM members;

-- Usage
SELECT * FROM vw_member_contacts;
