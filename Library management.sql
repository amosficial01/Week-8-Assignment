
CREATE DATABASE IF NOT EXISTS Library_Management_System;
USE Library_Management_System;

--
-- Table structure for `Authors`
--
-- This table stores information about the authors.
--
CREATE TABLE Authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    nationality VARCHAR(50)
);

--
-- Table structure for `Publishers`
--
-- This table stores information about the publishers.
--
CREATE TABLE Publishers (
    publisher_id INT PRIMARY KEY AUTO_INCREMENT,
    publisher_name VARCHAR(100) NOT NULL,
    headquarters VARCHAR(100),
    established_date INT
);

--
-- Table structure for `Members`
--
-- This table stores information about library members.
-- It has a UNIQUE constraint on the email to prevent duplicate entries.
--
CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--
-- Table structure for `Books`
--
-- This table stores information about the books in the library.
-- It has a One-to-Many relationship with `Publishers`.
--
CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    isbn VARCHAR(13) NOT NULL UNIQUE,
    publication_year INT,
    publisher_id INT,
    FOREIGN KEY (publisher_id) REFERENCES Publishers(publisher_id)
);

--
-- Table structure for `Book_Copies`
--
-- This table represents the physical copies of books available in the library.
-- It has a One-to-Many relationship with `Books` to track individual copies.
.
CREATE TABLE Book_Copies (
    copy_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    status ENUM('available', 'on_loan', 'lost', 'damaged') NOT NULL,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

--
-- Table structure for `Book_Authors`
--
-- This is a junction table to handle the Many-to-Many relationship between `Books` and `Authors`.
-- A book can have multiple authors, and an author can write multiple books.
--
CREATE TABLE Book_Authors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);


-- This table tracks which member has borrowed which book copy.
-- It models a One-to-Many relationship from both `Members` and `Book_Copies`.


CREATE TABLE Loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    copy_id INT NOT NULL UNIQUE, -- One-to-One with Book_Copies
    member_id INT NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (copy_id) REFERENCES Book_Copies(copy_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    CHECK (loan_date <= due_date)
);

--
-- Table structure for `Reservations`
--
-- This table stores information about book reservations made by members.
-- It handles a Many-to-Many relationship between `Members` and `Books`.

CREATE TABLE Reservations (
    reservation_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    reservation_date DATE NOT NULL,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    CONSTRAINT unique_reservation UNIQUE (member_id, book_id, reservation_date)
);
