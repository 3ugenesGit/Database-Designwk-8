-- ==========================================================
-- Library Management System Database
-- ==========================================================
-- This schema manages books, members, librarians, borrow records,
-- and supports relationships between entities.
-- ==========================================================

-- Create the database
CREATE DATABASE library_management;
USE library_management;

-- ==========================================================
-- Table: Members
-- ==========================================================
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,  -- Unique ID for each library member
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,        -- Ensure no duplicate emails
    phone VARCHAR(20),
    join_date DATE NOT NULL
);

-- ==========================================================
-- Table: Librarians
-- ==========================================================
CREATE TABLE librarians (
    librarian_id INT AUTO_INCREMENT PRIMARY KEY, -- Unique ID for librarian
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL
);

-- ==========================================================
-- Table: Books
-- ==========================================================
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,     -- Unique ID for each book
    title VARCHAR(255) NOT NULL,
    author VARCHAR(150) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,           -- Unique ISBN for each book
    published_year YEAR,
    category VARCHAR(100),
    total_copies INT NOT NULL,
    available_copies INT NOT NULL
);

-- ==========================================================
-- Table: Borrow_Records (Many-to-Many relationship between Members & Books)
-- ==========================================================
CREATE TABLE borrow_records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    librarian_id INT NOT NULL,

    -- Foreign Keys
    FOREIGN KEY (member_id) REFERENCES members(member_id)
        ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id)
        ON DELETE CASCADE,
    FOREIGN KEY (librarian_id) REFERENCES librarians(librarian_id)
);

-- ==========================================================
-- Table: Fines (One-to-One with Borrow_Records if overdue)
-- ==========================================================
CREATE TABLE fines (
    fine_id INT AUTO_INCREMENT PRIMARY KEY,
    record_id INT UNIQUE NOT NULL,        -- One fine per borrow record
    amount DECIMAL(8,2) NOT NULL,
    paid_status TINYINT DEFAULT 0,        -- 0 = unpaid, 1 = paid

    FOREIGN KEY (record_id) REFERENCES borrow_records(record_id)
        ON DELETE CASCADE
);

-- ==========================================================
-- Sample Relationships:
-- 1. One-to-Many: One member can have many borrow_records.
-- 2. One-to-Many: One book can be borrowed multiple times.
-- 3. One-to-Many: One librarian handles many borrow_records.
-- 4. One-to-One: One borrow_record can have one fine.
-- ==========================================================
