-- Authors table
CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    nationality VARCHAR(50),
    birth_year INT,
    death_year INT
);

-- Books table
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author_id INT REFERENCES authors(author_id) ON DELETE CASCADE,
    genres TEXT[],
    published_year INT,
    available BOOLEAN DEFAULT TRUE
);

-- Patrons table
CREATE TABLE patrons (
    patron_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20)
);

-- Borrowed books table
CREATE TABLE borrowed_books (
    borrow_id SERIAL PRIMARY KEY,
    book_id INT REFERENCES books(book_id),
    patron_id INT REFERENCES patrons(patron_id),
    borrow_date DATE DEFAULT CURRENT_DATE,
    return_date DATE
);
