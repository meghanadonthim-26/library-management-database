-- =====================================================
-- LIBRARY MANAGEMENT DATABASE
-- =====================================================

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS library_management;

USE library_management;


-- =====================================================
-- 2. Create Members Table
-- =====================================================

DROP TABLE IF EXISTS Loans;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Members;

CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    join_date DATE NOT NULL
);


-- =====================================================
-- 3. Create Books Table
-- =====================================================

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    published_year YEAR,
    total_copies INT NOT NULL DEFAULT 1,
    available_copies INT NOT NULL DEFAULT 1
);


-- =====================================================
-- 4. Create Loans Table
-- =====================================================

CREATE TABLE Loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,
    status ENUM('ISSUED', 'RETURNED', 'OVERDUE') NOT NULL DEFAULT 'ISSUED',

    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);


-- =====================================================
-- 5. Insert Members
-- =====================================================

INSERT INTO Members
(member_name, email, phone, join_date)
VALUES
('Ananya Rao', 'ananya@example.com', '9876543210', '2026-01-10'),
('Rahul Kumar', 'rahul@example.com', '9876543211', '2026-02-15'),
('Megha Sharma', 'megha@example.com', '9876543212', '2026-03-05');


-- =====================================================
-- 6. Insert Books
-- =====================================================

INSERT INTO Books
(title, author, category, published_year, total_copies, available_copies)
VALUES
('Database System Concepts', 'Korth', 'Database', 2020, 5, 4),
('Python Crash Course', 'Eric Matthes', 'Programming', 2023, 4, 4),
('Clean Code', 'Robert Martin', 'Programming', 2008, 3, 2),
('The Alchemist', 'Paulo Coelho', 'Fiction', 1988, 6, 6);


-- =====================================================
-- 7. Insert Loans
-- =====================================================

INSERT INTO Loans
(member_id, book_id, issue_date, due_date, return_date, status)
VALUES
(1, 1, '2026-08-01', '2026-08-15', NULL, 'ISSUED'),
(2, 3, '2026-08-05', '2026-08-19', '2026-08-17', 'RETURNED'),
(3, 1, '2026-08-10', '2026-08-24', NULL, 'OVERDUE');


-- =====================================================
-- 8. Display All Members
-- =====================================================

SELECT * FROM Members;


-- =====================================================
-- 9. Display All Books
-- =====================================================

SELECT * FROM Books;


-- =====================================================
-- 10. Display All Loans
-- =====================================================

SELECT * FROM Loans;


-- =====================================================
-- 11. Display Currently Issued Books With Member Names
-- =====================================================

SELECT
    m.member_name,
    b.title,
    l.issue_date,
    l.due_date,
    l.status
FROM Loans l
JOIN Members m ON l.member_id = m.member_id
JOIN Books b ON l.book_id = b.book_id
WHERE l.status <> 'RETURNED';


-- =====================================================
-- 12. Count Books By Category
-- =====================================================

SELECT
    category,
    COUNT(*) AS number_of_books
FROM Books
GROUP BY category;


-- =====================================================
-- 13. Find Overdue Loans
-- =====================================================

SELECT
    m.member_name,
    b.title,
    l.due_date
FROM Loans l
JOIN Members m ON l.member_id = m.member_id
JOIN Books b ON l.book_id = b.book_id
WHERE l.status = 'OVERDUE';


-- =====================================================
-- 14. Search Books By Title
-- =====================================================

SELECT *
FROM Books
WHERE title LIKE '%Python%';


-- =====================================================
-- 15. Return A Book
-- =====================================================

UPDATE Loans
SET
    return_date = CURDATE(),
    status = 'RETURNED'
WHERE loan_id = 1;


-- =====================================================
-- 16. Increase Available Copies After Book Return
-- =====================================================

UPDATE Books
SET available_copies = available_copies + 1
WHERE book_id = 1;


-- =====================================================
-- 17. Verify Returned Loan
-- =====================================================

SELECT *
FROM Loans
WHERE loan_id = 1;


-- =====================================================
-- 18. Verify Available Book Copies
-- =====================================================

SELECT
    book_id,
    title,
    total_copies,
    available_copies
FROM Books
WHERE book_id = 1;


-- =====================================================
-- 19. Display Books With Available Copies
-- =====================================================

SELECT
    title,
    author,
    available_copies
FROM Books
WHERE available_copies > 0;


-- =====================================================
-- 20. Display Members Who Have Borrowed Books
-- =====================================================

SELECT DISTINCT
    m.member_id,
    m.member_name,
    m.email
FROM Members m
JOIN Loans l ON m.member_id = l.member_id;


-- =====================================================
-- 21. Count Loans By Status
-- =====================================================

SELECT
    status,
    COUNT(*) AS total_loans
FROM Loans
GROUP BY status;


-- =====================================================
-- END OF LIBRARY MANAGEMENT DATABASE
-- =====================================================
