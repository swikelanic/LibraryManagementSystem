-- View all books
SELECT * FROM books;

-- View a book by ID or title
SELECT * FROM books WHERE book_id = 1;
SELECT * FROM books WHERE title = '1984';

-- View books by a specific author
SELECT b.title, b.published_year, b.genres
FROM books b
JOIN authors a ON b.author_id = a.author_id
WHERE a.name = 'George Orwell';

-- Borrow a book
UPDATE books SET available = FALSE WHERE book_id = 1;
INSERT INTO borrowed_books (book_id, patron_id) VALUES (1, 1);

-- Return a book
UPDATE books SET available = TRUE WHERE book_id = 1;
UPDATE borrowed_books SET return_date = CURRENT_DATE WHERE book_id = 1 AND patron_id = 1;

-- Delete a book
DELETE FROM books WHERE book_id = 10;

-- Delete an author (cascades to their books)
DELETE FROM authors WHERE author_id = 10;

-- Advanced queries
SELECT title, published_year FROM books WHERE published_year < 1950;
SELECT title FROM books WHERE 'Dystopian' = ANY(genres) AND available = TRUE;
UPDATE books SET available = TRUE WHERE published_year < 1900;
