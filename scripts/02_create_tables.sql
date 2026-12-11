USE LibraryDB;
DROP TABLE fines;
DROP TABLE loans;
DROP TABLE books;
DROP TABLE genres;
DROP TABLE members;
CREATE TABLE members(
member_id INT IDENTITY(1,1) PRIMARY KEY,
name      VARCHAR(50) NOT NULL,
join_date DATE NOT NULL DEFAULT GETDATE()
);
CREATE TABLE genres(
genre_id INT IDENTITY(1,1) PRIMARY KEY,
genre_name VARCHAR(70) NOT NULL UNIQUE
);
CREATE TABLE books(
book_id INT IDENTITY(1,1) PRIMARY KEY,
title VARCHAR(100) NOT NULL,
author VARCHAR(50),
genre_id INT NOT NULL,
CONSTRAINT fk_books_genre
        FOREIGN KEY (genre_id) 
        REFERENCES genres(genre_id)
);
CREATE TABLE loans(
loan_id INT IDENTITY(1,1) PRIMARY KEY,
issue_date DATE NOT NULL DEFAULT GETDATE(),
due_date DATE NOT NULL,
return_date DATE,
book_id INT NOT NULL,
member_id INT NOT NULL,
CONSTRAINT fk_loan_books
         FOREIGN KEY (book_id) 
        REFERENCES books(book_id),
CONSTRAINT fk_loan_members
		FOREIGN KEY(member_id)
		REFERENCES members(member_id),
CONSTRAINT chk_loans_due_after_issue
    CHECK (issue_date <= due_date),
CONSTRAINT chk_loans_return_after_issue
    CHECK (issue_date <= return_date)
);
CREATE TABLE fines(
fine_id INT IDENTITY(1,1) PRIMARY KEY,
amount DECIMAL(8,2) NOT NULL,
paid_status VARCHAR(10) NOT NULL,
loan_id INT NOT NULL UNIQUE,
CONSTRAINT fk_fines_loan
        FOREIGN KEY (loan_id) 
        REFERENCES loans(loan_id),
CONSTRAINT chk_fines_paid_status
    CHECK (paid_status IN ('Paid', 'Pending')),
CONSTRAINT chk_fines_amount
    CHECK (amount > 0)
);

        
