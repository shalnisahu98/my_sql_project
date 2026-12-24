
# 📚 Library Management System – SQL Project

## 📌 Project Overview

The **Library Management System** is a database management project developed using MySQL. It is designed to manage library operations such as book records, authors, categories, member details, book issuing, returning, and fine management.

This project helps maintain library records in an organized way and makes it easier to retrieve information using SQL queries.

## 🎯 Project Objectives

- Store and manage book information.
- Maintain author and book category records.
- Manage library member details.
- Track issued and returned books.
- Identify overdue books.
- Calculate and manage library fines.
- Retrieve useful information using SQL JOINs and aggregate functions.

## 🛠️ Technologies Used

- **Database:** MySQL
- **Language:** SQL
- **Concepts:** DDL, DML, Primary Keys, Foreign Keys, Constraints, JOINs, GROUP BY, Aggregate Functions, and Filtering.

## 🗄️ Database Structure

Database Name: `library_db`

The project contains six tables:

| Table Name | Description |
|---|---|
| `categories` | Stores book categories. |
| `authors` | Stores author information. |
| `books` | Stores book details and copy availability. |
| `members` | Stores library member details. |
| `book_issues` | Tracks issued and returned books. |
| `fines` | Stores fine amounts and payment status. |

## 🔗 Database Relationships

- One category can have multiple books.
- One author can write multiple books.
- One member can issue multiple books.
- One book can appear in multiple issue records over time.
- Book issue records are linked to fine records.

## ✨ Key Features

1. **Book Management:** Store book names, authors, categories, and available copies.
2. **Author Management:** Maintain author records.
3. **Category Management:** Organize books into different categories.
4. **Member Management:** Store member names, email addresses, and contact numbers.
5. **Book Issue Management:** Track issue dates, due dates, and return dates.
6. **Overdue Book Tracking:** Identify books that have crossed their due dates.
7. **Fine Management:** Maintain fine amounts and payment status.

## 📊 SQL Queries Implemented

This project includes the following SQL queries:

| Query | Description | SQL Concepts |
|---|---|---|
| 1 | Display all books with author and category names | INNER JOIN |
| 2 | Find available books | WHERE |
| 3 | Find issued books with member names | INNER JOIN |
| 4 | Find overdue books | WHERE, CURDATE() |
| 5 | Count books in each category | LEFT JOIN, GROUP BY, COUNT() |
| 6 | Display fines with member names | Multiple JOINs |

## 🚀 How to Run the Project

Follow these steps to execute the project:

**Step 1:** Install MySQL or MySQL Workbench.

**Step 2:** Open MySQL Workbench.

**Step 3:** Create a new SQL query tab.

**Step 4:** Copy the SQL source code into the query editor.

**Step 5:** Execute the complete SQL script.

**Step 6:** Refresh the Schemas section and open `library_db` to view the tables.

**Step 7:** Run the SELECT queries to view the results.

## 📁 Project Structure

Library-Management-System/
│
├── README.md
│
└── my_project.sql

## 🎓 Learning Outcomes

Through this project, I learned:

- How to create and manage relational databases.
- How to use PRIMARY KEY and FOREIGN KEY constraints.
- How to establish relationships between multiple tables.
- How to perform INNER JOIN and LEFT JOIN operations.
- How to filter and retrieve records using WHERE conditions.
- How to use aggregate functions such as COUNT().
- How to manage library records using SQL queries.

## 🔮 Future Enhancements

- Add stored procedures for issuing and returning books.
- Automatically update available book copies.
- Calculate late-return fines automatically.
- Add triggers for book issue and return operations.
- Create a frontend interface using HTML, CSS, and JavaScript.
- Connect the database with PHP or Python.

## 👩‍💻 Author

**Sanli Sahu**

B.Tech – Computer Science (AI & ML)

Interested in SQL, Database Management, Web Development, and Data Analytics.

---

⭐ If you find this project useful, feel free to explore and learn from it!
