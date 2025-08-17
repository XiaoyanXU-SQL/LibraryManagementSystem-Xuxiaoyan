-- ============================= Database Creation =============================
-- Create Database and Use It
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- Create Tables
-- a) Create Books table with columns BOOK_ID, TITLE, AUTHOR, GENRE, YEAR_PUBLISHED, AVAILABLE_COPIES
CREATE TABLE Books (
    BOOK_ID INT PRIMARY KEY AUTO_INCREMENT,
    TITLE VARCHAR(255) NOT NULL,
    AUTHOR VARCHAR(255) NOT NULL,
    GENRE VARCHAR(100),
    YEAR_PUBLISHED INT,
    AVAILABLE_COPIES INT NOT NULL
);

-- b) Create Members table with columns MEMBER_ID, NAME, EMAIL, PHONE_NO, ADDRESS, MEMBERSHIP_DATE
CREATE TABLE Members (
    MEMBER_ID INT PRIMARY KEY AUTO_INCREMENT,
    NAME VARCHAR(255) NOT NULL,
    EMAIL VARCHAR(255) UNIQUE NOT NULL,
    PHONE_NO VARCHAR(15),
    ADDRESS TEXT,
    MEMBERSHIP_DATE DATE NOT NULL
);

-- c) Create BorrowingRecords table with columns BORROW_ID, MEMBER_ID, BOOK_ID, BORROW_DATE, RETURN_DATE.
-- Set foreign key constraints linking MEMBER_ID to Members and BOOK_ID to Books
CREATE TABLE BorrowingRecords (
    BORROW_ID INT PRIMARY KEY AUTO_INCREMENT,
    MEMBER_ID INT,
    BOOK_ID INT,
    BORROW_DATE DATE NOT NULL,
    RETURN_DATE DATE,
    FOREIGN KEY (MEMBER_ID) REFERENCES Members(MEMBER_ID),
    FOREIGN KEY (BOOK_ID) REFERENCES Books(BOOK_ID)
);

-- ============================= Data Creation =============================
-- Insert sample data into all three tables

-- Insert 10 sample books with various genres
INSERT INTO Books (TITLE, AUTHOR, GENRE, YEAR_PUBLISHED, AVAILABLE_COPIES) VALUES
('Harry Potter and the Sorcerer\'s Stone', 'J.K. Rowling', 'Fantasy', 1997, 5),
('Harry Potter and the Chamber of Secrets', 'J.K. Rowling', 'Fantasy', 1998, 4),
('Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', 'Fantasy', 1999, 3),
('The Casual Vacancy', 'J.K. Rowling', 'Drama', 2012, 2),
('To Kill a Mockingbird', 'Harper Lee', 'Fiction', 1960, 4),
('The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937, 5),
('Dune', 'Frank Herbert', 'Sci-Fi', 1965, 3),
('Murder on the Orient Express', 'Agatha Christie', 'Mystery', 1934, 2),
('The Shining', 'Stephen King', 'Horror', 1977, 4),
('The Art of War', 'Sun Tzu', 'History', -500, 6),
('Steve Jobs', 'Walter Isaacson', 'Biography', 2011, 3),
('Pride and Prejudice', 'Jane Austen', 'Romance', 1813, 2),
('Leaves of Grass', 'Walt Whitman', 'Poetry', 1855, 2),
('The Alchemist', 'Paulo Coelho', 'Philosophy', 1988, 5),
('Fantastic Beasts and Where to Find Them', 'J.K. Rowling', 'Fantasy', 2001, 3),
('1984', 'George Orwell', 'Dystopian', 1949, 6),
('Animal Farm', 'George Orwell', 'Political Satire', 1945, 5),
('Go Set a Watchman', 'Harper Lee', 'Fiction', 2015, 2),
('The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937, 5);
;

-- Insert 10 sample members with contact info and membership dates
INSERT INTO Members (NAME, EMAIL, PHONE_NO, ADDRESS, MEMBERSHIP_DATE) VALUES
('Alice Johnson', 'alice@example.com', '1234567890', '123 Maple Street', '2022-01-15'),
('Bob Smith', 'bob@example.com', '0987654321', '456 Oak Avenue', '2022-03-10'),
('Carol Davis', 'carol@example.com', '5556667777', '789 Pine Road', '2022-06-20'),
('David Brown', 'david@example.com', '4445556666', '101 Birch Lane', '2022-07-12'),
('Eve Miller', 'eve@example.com', '3334445555', '202 Cedar Court', '2022-08-01'),
('Frank Wilson', 'frank@example.com', '2223334444', '303 Elm Street', '2022-09-15'),
('Grace Lee', 'grace@example.com', '1112223333', '404 Spruce Drive', '2022-10-05'),
('Henry Taylor', 'henry@example.com', '7778889999', '505 Pine Grove', '2022-11-20'),
('Isla Martin', 'isla@example.com', '6667778888', '606 Willow Way', '2023-01-10'),
('Jack White', 'jack@example.com', '5554443333', '707 Aspen Court', '2023-02-14'),
('Laura Green', 'laura@example.com', '4443332222', '808 Cedar Street', '2023-03-10'),
('Michael Scott', 'michael@example.com', '3332221111', '909 Oak Boulevard', '2023-04-01'),
('Nina Brown', 'nina@example.com', '2221110000', '1010 Pine Circle', '2023-04-15'),
('Oscar Wilde', 'oscar@example.com', '1110009999', '1111 Maple Lane', '2023-05-05'),
('Pam Beesly', 'pam@example.com', '0009998888', '1212 Elm Court', '2023-06-20');

-- Insert 10 borrowing records demonstrating various scenarios
-- overdue, returned, multiple borrows, multiple genres, no return yet, etc.
INSERT INTO BorrowingRecords (MEMBER_ID, BOOK_ID, BORROW_DATE, RETURN_DATE) VALUES
-- Book 2 (Fantasy) borrowed 4 times, most borrowed book
(1, 2, '2023-01-10', '2023-01-20'),  
(3, 2, '2023-02-15', '2023-02-28'),  
(7, 2, '2023-03-10', NULL),           -- Not returned
(8, 2, '2023-04-01', '2023-04-15'),

-- Book 1 (Fiction) borrowed 3 times
(2, 1, '2023-05-05', '2023-05-20'),  
(5, 1, '2023-06-01', NULL),           -- Overdue
(6, 1, '2023-07-10', '2023-07-20'),

-- Book 3 (Sci-Fi) borrowed 3 times
(1, 3, '2023-08-01', NULL),           -- Not returned
(4, 3, '2023-08-15', '2023-08-25'),
(3, 3, '2023-09-01', '2023-09-15'),

-- Book 4 (Mystery) borrowed 2 times
(3, 4, '2023-03-20', '2023-04-01'),
(7, 4, '2023-05-01', NULL),           -- Not returned

-- Book 5 (Horror) borrowed 2 times
(3, 5, '2023-03-05', NULL),           -- Not returned
(5, 5, '2023-06-20', '2023-07-01'),

-- Member 1 borrowed 4 books, 3 different genres (Fantasy, Sci-Fi, History)
(1, 6, '2023-01-25', '2023-02-05'),  -- History

-- Member 3 borrowed 5 books, 4 different genres (Fantasy, Mystery, Sci-Fi, Horror)
(3, 7, '2023-07-10', '2023-07-20'),  -- Biography
(3, 8, '2023-08-10', NULL),           -- Romance

-- Member 4 borrowed 3 books, 3 different genres (Sci-Fi, Mystery, Philosophy)
(4, 10, '2023-04-10', '2023-04-20'),
(4, 3, '2023-06-01', '2023-06-15'),
(4, 9, '2023-06-20', NULL),           -- Poetry

-- Member 5 borrowed 3 books, 3 different genres (Fiction, Biography, Horror)
(5, 7, '2023-07-10', '2023-07-20'),
(5, 1, '2023-08-01', NULL),
(5, 5, '2023-08-15', NULL),
-- Harry Potter 1
(1, 1, '2023-01-05', '2023-01-15'),
(2, 1, '2023-02-01', '2023-02-10'),
(3, 1, '2023-03-05', '2023-03-15'),
-- Harry Potter 2
(1, 2, '2023-01-20', '2023-01-30'),
(2, 2, '2023-02-15', '2023-02-25'),
-- Harry Potter 3
(3, 3, '2023-03-10', '2023-03-20'),
(4, 3, '2023-04-01', '2023-04-10'),
-- The Casual Vacancy (Drama)
(1, 4, '2023-05-05', '2023-05-15'),
(2, 4, '2023-06-01', NULL),  -- not returned yet
-- Fantastic Beasts
(5, 5, '2023-06-10', '2023-06-20'),
(1, 5, '2023-07-01', '2023-07-10'),

-- Other authors for diversity
(3, 6, '2023-01-10', '2023-01-20'),
(4, 7, '2023-02-05', '2023-02-15'),
(5, 8, '2023-03-10', '2023-03-20'),
(1, 9, '2023-04-15', '2023-04-25'),
(2, 10, '2023-05-01', '2023-05-10');


-- ============================= information retrieval =============================
--  a) Retrieve a list of books currently borrowed by a specific member
SELECT distinct bk.TITLE, mm.NAME
FROM librarydb.borrowingrecords as br
left join librarydb.books bk on br.BOOK_ID = bk.BOOK_ID
left join librarydb.members mm on br.MEMBER_ID = mm.MEMBER_ID
where mm.MEMBER_ID = 4
;

-- b) Find members who have overdue books (borrowed more than 30 days ago, not returned)
SELECT distinct(mm.name) 
FROM librarydb.borrowingrecords br
left join librarydb.members mm on br.MEMBER_ID = mm.MEMBER_ID
where br.RETURN_DATE is null and (curdate() - br.BORROW_DATE>30)
;

-- c) Retrieve books by genre along with the count of available copies
SELECT bk.GENRE, sum(bk.AVAILABLE_COPIES) as copies_count
FROM librarydb.books bk
group by bk.GENRE
;

-- d) Find the most borrowed book(s) overall
SELECT bk.TITLE, count(bk.TITLE) as book_count
FROM librarydb.borrowingrecords br
left join librarydb.books bk on br.BOOK_ID = bk.BOOK_ID
group by bk.TITLE
order by book_count desc
limit 1
;

-- e) Retrieve members who have borrowed books from at least three different genres
SELECT mm.NAME, count(distinct bk.GENRE) as genre_count
FROM librarydb.borrowingrecords br
left join librarydb.books bk on br.BOOK_ID = bk.BOOK_ID
left join librarydb.members mm on br.MEMBER_ID = mm.MEMBER_ID
group by mm.NAME
having count(distinct bk.GENRE) >= 3
;

-- ============================= reporting and anlytics =============================
-- a) Calculate the total number of books borrowed per month
SELECT concat(year(br.BORROW_DATE), '-',month(br.BORROW_DATE)) as month, count(br.BOOK_ID) as book_count
FROM librarydb.borrowingrecords br
group by concat(year(br.BORROW_DATE), '-',month(br.BORROW_DATE))
;

-- b) Find the top three most active members based on the number of books borrowed
SELECT mm.NAME, count(bd.BOOK_ID) as book_count
FROM librarydb.borrowingrecords bd
left join librarydb.members mm on bd.MEMBER_ID = mm.MEMBER_ID
group by mm.NAME
order by book_count desc
limit 3
;

-- c) Retrieve authors whose books have been borrowed at least 10 times
SELECT bk.AUTHOR, count(bk.BOOK_ID) as book_count
FROM librarydb.borrowingrecords br
left join librarydb.books bk on br.BOOK_ID = bk.BOOK_ID
group by bk.AUTHOR
having count(bk.BOOK_ID) >= 10
;

-- d) Identify members who have never borrowed a book
SELECT mm.NAME
FROM librarydb.members mm
left join librarydb.borrowingrecords br on mm.MEMBER_ID = br.MEMBER_ID
where br.BORROW_ID is null
;
