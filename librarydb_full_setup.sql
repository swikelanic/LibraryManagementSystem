-- =========================================
-- Library Management System Full Setup
-- =========================================

-- --------------------------
-- 1. Drop existing tables (safe)
-- --------------------------
DROP TABLE IF EXISTS borrowed_books;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS users;

-- --------------------------
-- 2. Create tables
-- --------------------------

-- Users table
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(50) DEFAULT 'member'
);

-- Books table
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    copies_available INT DEFAULT 1
);

-- Borrowed books table
CREATE TABLE borrowed_books (
    borrow_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    book_id INT REFERENCES books(book_id),
    borrow_date DATE DEFAULT CURRENT_DATE,
    return_date DATE
);

-- --------------------------
-- 3. Insert sample data
-- --------------------------

-- Sample users
INSERT INTO users (name, email, password, role) VALUES
('Alice Johnson', 'alice@example.com', 'password123', 'member'),
('Bob Smith', 'bob@example.com', 'password456', 'member'),
('Carol Williams', 'carol@example.com', 'adminpass', 'admin'),
('Charlie Brown', 'charlie@example.com', 'charliepass', 'member'),
('David Lee', 'david@example.com', 'davidpass', 'member'),
('Emma Watson', 'emma@example.com', 'emmapass', 'member')
ON CONFLICT (email) DO NOTHING;

-- Sample books
INSERT INTO books (title, author, isbn, copies_available) VALUES
('1984', 'George Orwell', '9780451524935', 5),
('To Kill a Mockingbird', 'Harper Lee', '9780061120084', 2),
('The Great Gatsby', 'F. Scott Fitzgerald', '9780743273565', 3),
('Brave New World', 'Aldous Huxley', '9780060850524', 4),
('The Catcher in the Rye', 'J.D. Salinger', '9780316769488', 2),
('Moby-Dick', 'Herman Melville', '9781503280786', 3),
('Pride and Prejudice', 'Jane Austen', '9781503290563', 4),
('War and Peace', 'Leo Tolstoy', '9781420954300', 2),
('Crime and Punishment', 'Fyodor Dostoevsky', '9780486415871', 3),
('Adventures of Huckleberry Finn', 'Mark Twain', '9780486280615', 4)
ON CONFLICT (isbn) DO NOTHING;

-- Sample borrowed books
INSERT INTO borrowed_books (user_id, book_id, borrow_date, return_date) VALUES
(1, 2, CURRENT_DATE - INTERVAL '3 days', NULL),
(2, 1, CURRENT_DATE - INTERVAL '1 day', NULL),
(3, 4, CURRENT_DATE - INTERVAL '2 days', NULL),
(4, 5, CURRENT_DATE - INTERVAL '4 days', NULL),
(5, 3, CURRENT_DATE - INTERVAL '5 days', NULL)
ON CONFLICT DO NOTHING;

-- --------------------------
-- 4. Verification (optional)
-- --------------------------
SELECT * FROM users;
SELECT * FROM books;
SELECT * FROM borrowed_books;
