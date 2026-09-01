
# Library Management Database

A SQL-based Library Management Database System for managing books, members, and loans efficiently.

## Internship Details

- INTERN ID- CITS8931
- INTERN NAME - Meghana d m
- NO OF WEEKS - 4
- PROJECT NAME - LIBRARY MANAGEMENT DATABASE  

## 📌 Project Overview

This project demonstrates how SQL can be used to manage a library database. It stores information about books and members and keeps track of book loans and returns.

## 🗄️ Database Tables

The database contains three main tables:

### 1. Members

Stores library member information:
-Member ID
-Member Name
-Email
-Phone
-Join Date

### 2. Books
Stores book information:
- Book ID
- Title
- Author
- Category
- Published Year
- Total Copies
- Available Copies

### 3. Loans
Stores information about borrowed books:
- Loan ID
- Member ID
- Book ID
- Issue Date
- Due Date
- Return Date
- Status

## 🔑 Database Relationships

- `Members` → `Loans` through `member_id`
- `Books` → `Loans` through `book_id`
- Primary keys uniquely identify records.
- Foreign keys connect members and books with loan records.

## 💻 SQL Operations Used

The project demonstrates:

- CREATE DATABASE
- CREATE TABLE
- INSERT
- SELECT
- UPDATE
- JOIN
- GROUP BY
- WHERE
- LIKE
- Aggregate functions
- Primary Keys
- Foreign Keys

## 🔍 Sample Queries

The project includes queries to:

- Display all books
- Display all members
- Display currently issued books
- Count books by category
- Find overdue loans
- Search books by title
- Return a book and update availability

## 🛠️ Technologies Used

- MySQL 8.0
- SQL
- MySQL Command Line Client

## ▶️ How to Run

1. Open MySQL Command Line Client.
2. Log in to MySQL.
3. Open the `library_management.sql` file.
4. Copy the SQL commands into the MySQL Command Line Client.
5. Execute the commands section by section.
6. Use `USE library_management;` to select the database.
7. Run the SELECT queries to view the results.

## 📂 Project Files

- `library_management.sql` — Complete SQL database script
- `README.md` — Project documentation

## 🎯 Project scope

The Library Management Database is designed to manage books, library members, and loan transactions efficiently. It supports storing and retrieving book information, tracking members and issued books, managing returns and overdue books, and generating useful reports using SQL queries.

## 🎯 Objective

The objective of this project is to demonstrate practical SQL and database management concepts through a simple Library Management System.

## Output Screenshots

### Output 1
![Output 1](output1.jpeg)

### Output 2
![Output 2](output2.jpeg)

### Output 3
![Output 3](output3.jpeg)
