CREATE DATABASE library_db;

USE library_db;

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100) NOT NULL
);

CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(150) NOT NULL,
    author_id INT,
    category_id INT,
    total_copies INT DEFAULT 1,
    available_copies INT DEFAULT 1,

    FOREIGN KEY (author_id)
    REFERENCES authors(author_id),

    FOREIGN KEY (category_id)
    REFERENCES categories(category_id)
);

CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    join_date DATE
);

CREATE TABLE book_issues (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(20) DEFAULT 'Issued',

    FOREIGN KEY (book_id)
    REFERENCES books(book_id),

    FOREIGN KEY (member_id)
    REFERENCES members(member_id)
);

CREATE TABLE fines (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,
    issue_id INT,
    fine_amount DECIMAL(10,2),
    payment_status VARCHAR(20) DEFAULT 'Unpaid',

    FOREIGN KEY (issue_id)
    REFERENCES book_issues(issue_id)
);

INSERT INTO categories (category_name)
VALUES
('Programming'),
('Database'),
('Fiction'),
('Science');

INSERT INTO authors (author_name)
VALUES
('Robert C. Martin'),
('Ramez Elmasri'),
('J.K. Rowling'),
('Stephen Hawking');

INSERT INTO books
(book_name, author_id, category_id, total_copies, available_copies)
VALUES
('Clean Code', 1, 1, 5, 5),
('Database Systems', 2, 2, 4, 4),
('Harry Potter', 3, 3, 6, 6),
('Brief History of Time', 4, 4, 3, 3);

INSERT INTO members
(member_name, email, phone, join_date)
VALUES
('Rahul', 'rahul@gmail.com', '9876543210', '2026-01-10'),
('Priya', 'priya@gmail.com', '9876543211', '2026-01-12'),
('Aman', 'aman@gmail.com', '9876543212', '2026-01-15');

INSERT INTO book_issues
(book_id, member_id, issue_date, due_date, return_date, status)
VALUES
(1, 1, '2026-12-01', '2026-12-15', NULL, 'Issued'),
(2, 2, '2026-12-05', '2026-12-19', NULL, 'Issued'),
(3, 3, '2026-12-10', '2026-12-20', '2026-12-18', 'Returned'),
(4, 1, '2026-12-01', '2026-12-10', NULL, 'Issued');

INSERT INTO fines
(issue_id, fine_amount, payment_status)
VALUES
(1, 50.00, 'Unpaid'),
(2, 25.00, 'Paid'),
(3, 0.00, 'Paid'),
(4, 75.00, 'Unpaid');

/*Query 1: Display all books with author names*/
SELECT
    b.book_name,
    a.author_name,
    c.category_name,
    b.available_copies
FROM books b
JOIN authors a
ON b.author_id = a.author_id
JOIN categories c
ON b.category_id = c.category_id;

/*Query 2: Find available books*/
SELECT *
FROM books
WHERE available_copies > 0;

/*Query 3: Find issued books with member names*/

SELECT* FROM book_issues;

SELECT
    m.member_name,
    b.book_name,
    bi.issue_date,
    bi.due_date
FROM book_issues bi
JOIN members m
ON bi.member_id = m.member_id
JOIN books b
ON bi.book_id = b.book_id
WHERE bi.status = 'Issued';

/*Query 4: Find overdue books*/
SELECT *
FROM book_issues
WHERE due_date < CURDATE()
AND return_date IS NULL;

/*Query 5: Count books in each category*/
SELECT
    c.category_name,
    COUNT(b.book_id) AS total_books
FROM categories c
LEFT JOIN books b
ON c.category_id = b.category_id
GROUP BY c.category_name;

/*Query 6:Display fines with member names*/
SELECT
    m.member_name,
    b.book_name,
    f.fine_amount,
    f.payment_status
FROM fines f
JOIN book_issues bi
ON f.issue_id = bi.issue_id
JOIN members m
ON bi.member_id = m.member_id
JOIN books b
ON bi.book_id = b.book_id;