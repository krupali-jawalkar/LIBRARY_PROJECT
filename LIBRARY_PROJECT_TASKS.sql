SELECT * FROM ISSUED_STATUS
SELECT * FROM BOOKS
SELECT * FROM MEMBERS


-- Task 1. Create a New Book Record 
-- "978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')"

INSERT INTO BOOKS ( isbn, book_title, category, rental_price, status, author, publisher )
VALUES ('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')

SELECT * FROM BOOKS



-- Task 2: Update an Existing Member's Address

SELECT * FROM MEMBERS

UPDATE MEMBERS 
SET member_address = 'A/202 Dahisar'
WHERE member_id = 'C101'


-- Task 3: Delete a Record from the Issued Status Table 
-- Objective: Delete the record with issued_id = 'IS121' from the issued_status table.


SELECT * FROM ISSUED_STATUS

DELETE FROM ISSUED_STATUS
WHERE issued_id = 'IS121'


-- Task 4: Retrieve All Books Issued by a Specific Employee 
-- Objective: Select all books issued by the employee with emp_id = 'E101'.

SELECT * FROM ISSUED_STATUS

SELECT * FROM ISSUED_STATUS
WHERE issued_emp_id = 'E101'


-- Task 5: List Members Who Have Issued More Than One Book 
-- Objective: Use GROUP BY to find members who have issued more than one book.


SELECT 
issued_emp_id ,
COUNT (*) AS issued_book
FROM ISSUED_STATUS
GROUP BY issued_emp_id
HAVING COUNT (*) > 1


-- CTAS (Create Table As Select)
-- Task 6: Create Summary Tables: 
-- Used CTAS to generate new tables based on query results - each book and total book_issued_cnt**



SELECT b.isbn,
B.book_title,
COUNT(IST.issued_id) AS CNT_ISSUED_NO
INTO BOOK_CNT
FROM BOOKS AS B
JOIN ISSUED_STATUS AS IST 
ON ist.issued_book_isbn = B.isbn
GROUP BY isbn, book_title

SELECT * FROM BOOK_CNT

--4. Data Analysis & Findings

-- Task 7. Retrieve All Books in a Specific Category:

SELECT * FROM BOOKS
WHERE category = 'Children'

-- Task 8: Find Total Rental Income by Category:

SELECT B.category,
SUM(B.rental_price) AS Total_Rental_Income,
COUNT(*) AS ISSUED_NO
FROM BOOKS AS B
JOIN ISSUED_STATUS AS IST 
ON ist.issued_book_isbn = B.isbn
group by category


-- Task 9 : List Members Who Registered in the Last 180 Days:

SELECT * FROM MEMBERS 
WHERE reg_date >= DATEADD(DAY, -180, GETDATE());

-- SYNTAX : WHERE date_column >= DATEADD(date_part, number, GETDATE());

-- GETDATE(): Returns the current date and time.

-- DATEADD() : Adds or subtracts time from a date.


INSERT INTO MEMBERS (member_id, member_name, member_address, reg_date)
VALUES 
('C120', 'SAM', '145 MAIN ST', '2026-02-20'),
('C121', 'PAM', '149 MAIN ST', '2026-02-10')

-- Task 10: List Employees with Their Branch Manager's Name and their branch details:

SELECT * FROM EMPLOYEES
-- emp_name, position, salary, branch_id 
SELECT * FROM BRANCH
-- position = manager

SELECT 
EM.emp_id,
EM2.emp_name AS Employee_Name,
EM.emp_name AS MANAGER, 
EM.position, 
EM.salary,
BR.*
FROM EMPLOYEES AS EM
JOIN BRANCH AS BR
ON EM.branch_id = BR.branch_id 
JOIN EMPLOYEES AS EM2
ON EM.emp_id = br.manager_id


-- Task 11. Create a Table of Books with Rental Price Above a Certain Threshold 7USD:

SELECT *
INTO BOOKS_PRICE_ABOVE_7
FROM BOOKS
WHERE rental_price > 7

SELECT * FROM BOOKS_PRICE_ABOVE_7

-- Task 12: Retrieve the List of Books Not Yet Returned

SELECT * 
FROM ISSUED_STATUS AS IST
LEFT JOIN RET_STATUS AS RST 
ON IST.issued_id = RST.issued_id
WHERE RST.issued_id IS NULL
