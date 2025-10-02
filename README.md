Task 7 — Creating and Using Views (Oracle SQL)
This project is part of my SQL Developer Internship at Elevate Labs.
It demonstrates how to create and use SQL Views for abstraction, reusability, and data security in Oracle SQL.
Objectives
Learn to define reusable SQL logic using views.
Use CREATE OR REPLACE VIEW with joins, filters, and aggregations.
Abstract sensitive details (e.g., only expose name and email).
Query views just like tables for simplified analysis.
Repository Structure
.
├── task7_views_oracle.sql        # SQL script to create views
├── task7_varification_oracle.sql # SQL script with SELECT queries for verification
├── screenshots/
│   ├── task7_vw_books_authors.png       # Books with their authors
│   ├── task7_vw_current_borrowings.png  # Currently borrowed books
│   ├── task7_vw_member_borrow_count.png # Borrow count per member
│   ├── task7_vw_book_borrow_summary.png # Book borrowing summary
│   └── task7_vw_member_contacts.png     # Member contacts (restricted info)
Created Views & Verification Queries
1. Books with Authors
File: screenshots/task7_vw_books_authors.png
CREATE OR REPLACE VIEW vw_books_authors AS
SELECT b.book_id, b.title, a.name AS author_name
FROM books b
JOIN book_authors ba ON b.book_id = ba.book_id
JOIN authors a ON ba.author_id = a.author_id;

SELECT * FROM vw_books_authors ORDER BY book_id;
2. Currently Borrowed Books
File: screenshots/task7_vw_current_borrowings.png
CREATE OR REPLACE VIEW vw_current_borrowings AS
SELECT br.borrow_id, m.name AS member_name, b.title AS book_title, br.borrow_date, br.due_date
FROM borrowings br
JOIN members m ON br.member_id = m.member_id
JOIN books b ON br.book_id = b.book_id
WHERE br.status = 'borrowed';

SELECT * FROM vw_current_borrowings ORDER BY borrow_date;
3. Borrow Count per Member
File: screenshots/task7_vw_member_borrow_count.png
CREATE OR REPLACE VIEW vw_member_borrow_count AS
SELECT m.member_id, m.name, COUNT(br.borrow_id) AS borrow_count
FROM members m
LEFT JOIN borrowings br ON m.member_id = br.member_id
GROUP BY m.member_id, m.name;

SELECT * FROM vw_member_borrow_count ORDER BY borrow_count DESC;
4. Book Borrowing Summary
File: screenshots/task7_vw_book_borrow_summary.png
CREATE OR REPLACE VIEW vw_book_borrow_summary AS
SELECT b.book_id, b.title,
       COUNT(br.borrow_id) AS times_borrowed,
       MAX(br.borrow_date) AS last_borrowed
FROM books b
LEFT JOIN borrowings br ON b.book_id = br.book_id
GROUP BY b.book_id, b.title;

SELECT * FROM vw_book_borrow_summary ORDER BY times_borrowed DESC;
5. Member Contacts (Security Example)
File: screenshots/task7_vw_member_contacts.png
CREATE OR REPLACE VIEW vw_member_contacts AS
SELECT name, email FROM members;

SELECT * FROM vw_member_contacts;
Outcome
Successfully created 5 different views for abstraction, security, and simplified queries.
Demonstrated joins, aggregations, filters, and selective exposure of data.
Captured results with screenshots to validate correctness.
Organized scripts and outputs for easy reference in GitHub.
👨‍💻 Author: Sachin Dimri
📅 Internship @ Elevate Labs (SQL Developer Intern)
