## Library Management System (MySQL)

A beginner SQL project where I built a small database for a city library. It keeps track of books, members, librarians and who borrowed what. I made it to practice joins, aggregate functions, views, stored procedures and triggers.

## What this project covers

- Designing tables with primary keys and foreign keys
- Using constraints like "NOT NULL", "UNIQUE", "DEFAULT" and "CHECK"
- Inserting sample data (64 members, 85 books, 330 loans)
- Writing queries with "JOIN", "GROUP BY", "HAVING", "ORDER BY" and subqueries
- Window function ("RANK()")
- Views
- Stored procedures with transactions ("COMMIT" / "ROLLBACK")
- A trigger to stop a member from taking more than 3 books
- Indexes

## Tools used

- MySQL 8.0
- MySQL Workbench

## Database design

There are 4 tables

   Table        | What it stores 
librarians      | Staff who issue the books 
members         | People who borrow books 
books           | Book details, total copies and copies available 
loans           | One row each time a book is borrowed 

## Relationships

- One member can have many loans
- One book can have many loans
- One librarian can issue many loans
- A book that is not returned yet has "return_date = NULL"


librarians ──< loans >── members
                 │
                 v
               books


## Sample data

  Table          | Rows 
librarians       | 5 
 members         | 64 
 books           | 85 
 loans           | 330 

The books are real titles across categories like Fiction, Technology, History, Self-Help, Science and Competitive Exams. Member names, emails and loan dates are made up for practice. Loan dates run from July 2023 to November 2025, and about 33 books are still not returned.

## How to run

1. Install MySQL 8.0 or newer (CHECK constraints need 8.0.16+)
2. Download `library_mysql.sql` from this repo
3. Open it in MySQL Workbench and click Execute (the lightning icon)

Or from the terminal:

mysql -u root -p < library_mysql.sql


This creates a database called `library_db` with all tables and data. If a database with the same name already exists, the script drops it first, so be careful.

## Views

- `v_active_loans`: books that are currently issued, with days overdue
- `v_member_summary`: total loans and books currently held by each member

## Stored procedures

   sql query
-- issue book 5 to member 10, handled by librarian 2
CALL issue_book(5, 10, 2);

-- return the book for loan 1
CALL return_book(1);

`issue_book` checks if a copy is available, adds a row in `loans` and reduces `copies_available`. `return_book` sets the return date and adds the copy back. Both use a transaction, so if something fails nothing is saved halfway.

## Trigger

`trg_loan_limit` runs before every new loan. If the member already has 3 books that are not returned, it gives an error and the loan is not added.

## Some queries I wrote

1. Books that are currently issued
2. Overdue books with fine (Rs. 2 per day)
3. Top 10 most borrowed books
4. Category-wise loan count
5. Members who never borrowed a book
6. Monthly loan trend
7. Librarian workload
8. Average days a book is kept, per category
9. Members who returned books late 3 or more times
10. Ranking members by number of loans
11. Books with no copies left

All queries are at the bottom of `library_mysql.sql`.

**Example: overdue books with fine**

   sql
SELECT member_name, title, days_overdue, days_overdue * 2 AS fine_rs
FROM v_active_loans
WHERE days_overdue > 0
ORDER BY fine_rs DESC;

## What I learned

- How to connect tables using foreign keys and join them in queries
- Difference between `INNER JOIN` and `LEFT JOIN` (needed it to find members with zero loans)
- Why `HAVING` is used with `GROUP BY` instead of `WHERE`
- How transactions keep data correct when more than one update is needed
- How triggers can enforce rules automatically
- Using `DELIMITER` when writing procedures and triggers

## Things I want to add later

- A `fines` table to store fine payments
- A `reservations` table for books that are out of stock
- Different loan periods for different member types
- A small front end (maybe Python or Java) to use this database

## Files

├── library_mysql.sql   # tables, data, views, procedures, trigger, queries
└── README.md
