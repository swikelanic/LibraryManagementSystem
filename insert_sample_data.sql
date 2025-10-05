-- Insert books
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
('Adventures of Huckleberry Finn', 'Mark Twain', '9780486280615', 4);

-- Insert users
INSERT INTO users (name, email, password, role) VALUES
('Alice Johnson', 'alice@example.com', 'password123', 'member'),
('Bob Smith', 'bob@example.com', 'password456', 'member'),
('Charlie Brown', 'charlie@example.com', 'charliepass', 'member')
ON CONFLICT (email) DO NOTHING;
