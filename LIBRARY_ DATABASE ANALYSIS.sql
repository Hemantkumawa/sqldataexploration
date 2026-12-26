DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE library_db;

-- create table for staff who issue books
CREATE TABLE librarians (
    librarian_id INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    email        VARCHAR(120) NOT NULL UNIQUE
);

-- table for people who borrow books
CREATE TABLE members (
    member_id  INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(120) NOT NULL UNIQUE,
    phone      VARCHAR(15),
    join_date  DATE NOT NULL
);
-- total_copies = how many we have in library, copies_available = how many are on the shelf now
CREATE TABLE books (
    book_id          INT AUTO_INCREMENT PRIMARY KEY,
    title            VARCHAR(200) NOT NULL,
    author           VARCHAR(100) NOT NULL,
    category         VARCHAR(50),
    total_copies     INT NOT NULL DEFAULT 1,
    copies_available INT NOT NULL DEFAULT 1,
    CONSTRAINT chk_copies CHECK (copies_available >= 0 AND copies_available <= total_copies)
);

-- One row per borrowing. return_date is NULL until the book comes back
CREATE TABLE loans (
    loan_id      INT AUTO_INCREMENT PRIMARY KEY,
    book_id      INT NOT NULL,
    member_id    INT NOT NULL,
    librarian_id INT,
    issue_date   DATE NOT NULL,
    due_date     DATE NOT NULL,
    return_date  DATE NULL,
    CONSTRAINT fk_loan_book   FOREIGN KEY (book_id)      REFERENCES books(book_id),
    CONSTRAINT fk_loan_member FOREIGN KEY (member_id)    REFERENCES members(member_id),
    CONSTRAINT fk_loan_lib    FOREIGN KEY (librarian_id) REFERENCES librarians(librarian_id),
    CONSTRAINT chk_dates CHECK (due_date >= issue_date)
);

-- Indexes make searching loans by member / book / return date faster
CREATE INDEX idx_loans_member ON loans(member_id);
CREATE INDEX idx_loans_book   ON loans(book_id);
CREATE INDEX idx_loans_return ON loans(return_date);

-- DATA--

INSERT INTO librarians (name, email) VALUES
('Sunita Rao', 'sunita.rao@citylibrary.in'),
('Venkat Reddy', 'venkat.reddy@citylibrary.in'),
('Farhana Sheikh', 'farhana.s@citylibrary.in'),
('Anil Kulkarni', 'anil.k@citylibrary.in'),
('Deepa Nair', 'deepa.nair@citylibrary.in');

INSERT INTO members (name, email, phone, join_date) VALUES
('Sowmya Yadav', 'sowmya.yadav3@outlook.com', '9978216656', '2023-07-21'),
('Prakash Pillai', 'prakash.pillai84@hotmail.com', '9308157460', '2023-07-23'),
('Deepak Gowda', 'deepak.gowda@gmail.com', '9916421443', '2023-07-29'),
('Manish Banerjee', 'manish.banerjee@hotmail.com', '9641283257', '2023-08-24'),
('Varun Ahmed', 'varun.ahmed@yahoo.com', '9427471414', '2023-09-14'),
('Shruti Gupta', 'shruti.gupta@hotmail.com', '9379425205', '2023-09-28'),
('Divya Pillai', 'divya.pillai@yahoo.com', '9790788912', '2023-10-05'),
('Madhavi Shaikh', 'madhavi.shaikh@gmail.com', '9813093277', '2023-10-08'),
('Vikram Mishra', 'vikram.mishra@gmail.com', '9355030615', '2023-10-11'),
('Keerthi Shaikh', 'keerthi.shaikh30@gmail.com', '9577057263', '2023-10-15'),
('Harish Khan', 'harish.khan48@gmail.com', '9849940034', '2023-10-18'),
('Aditya Ahmed', 'aditya.ahmed94@outlook.com', '9699655139', '2023-11-07'),
('Sunita Basha', 'sunita.basha@gmail.com', '9688522715', '2023-11-11'),
('Sanjay Pillai', 'sanjay.pillai@hotmail.com', '9101950108', '2023-11-20'),
('Prakash Sharma', 'prakash.sharma56@gmail.com', NULL, '2023-11-24'),
('Sanjay Kumar', 'sanjay.kumar@gmail.com', NULL, '2024-01-06'),
('Ramesh Iyer', 'ramesh.iyer68@outlook.com', NULL, '2024-01-08'),
('Rohan Das', 'rohan.das@outlook.com', '9146895257', '2024-01-16'),
('Harish Joshi', 'harish.joshi@gmail.com', '9540989154', '2024-02-04'),
('Harish Reddy', 'harish.reddy94@gmail.com', '9859522293', '2024-02-27'),
('Prakash Khan', 'prakash.khan@gmail.com', '9523147304', '2024-03-08'),
('Harini Desai', 'harini.desai71@yahoo.com', NULL, '2024-03-09'),
('Tanvi Mishra', 'tanvi.mishra83@gmail.com', '9352862671', '2024-03-16'),
('Swathi Hegde', 'swathi.hegde@gmail.com', NULL, '2024-03-28'),
('Manish Pillai', 'manish.pillai@gmail.com', '9332404403', '2024-04-03'),
('Nikhil Nair', 'nikhil.nair86@gmail.com', NULL, '2024-04-07'),
('Yash Das', 'yash.das91@hotmail.com', '9830585587', '2024-04-29'),
('Fatima Banerjee', 'fatima.banerjee@yahoo.com', '9103179130', '2024-06-08'),
('Rohan Reddy', 'rohan.reddy35@gmail.com', '9557178827', '2024-06-09'),
('Sanjay Das', 'sanjay.das@yahoo.com', NULL, '2024-07-11'),
('Karthik Yadav', 'karthik.yadav16@hotmail.com', '9054298378', '2024-07-28'),
('Meena Singh', 'meena.singh@yahoo.com', '9838836463', '2024-08-06'),
('Yash Shaikh', 'yash.shaikh@gmail.com', '9349430689', '2024-08-17'),
('Fatima Patel', 'fatima.patel72@gmail.com', '9483452975', '2024-08-19'),
('Neha Pillai', 'neha.pillai41@gmail.com', NULL, '2024-09-12'),
('Sowmya Das', 'sowmya.das@yahoo.com', '9830843800', '2024-09-14'),
('Lakshmi Desai', 'lakshmi.desai88@gmail.com', '9552639721', '2024-11-04'),
('Ganesh Yadav', 'ganesh.yadav88@gmail.com', '9729660208', '2024-12-10'),
('Dinesh Patel', 'dinesh.patel@gmail.com', NULL, '2024-12-24'),
('Bhavana Verma', 'bhavana.verma7@gmail.com', '9821153525', '2025-01-12'),
('Arjun Rao', 'arjun.rao19@yahoo.com', '9811245900', '2025-01-19'),
('Keerthi Ahmed', 'keerthi.ahmed51@gmail.com', NULL, '2025-01-19'),
('Nikhil Verma', 'nikhil.verma@outlook.com', '9584391172', '2025-01-22'),
('Manish Kumar', 'manish.kumar@hotmail.com', NULL, '2025-01-28'),
('Aditya Shetty', 'aditya.shetty@gmail.com', '9452078193', '2025-02-02'),
('Rahul Hegde', 'rahul.hegde51@gmail.com', '9801287652', '2025-02-08'),
('Tarun Chowdary', 'tarun.chowdary42@yahoo.com', '9152195190', '2025-03-21'),
('Pooja Singh', 'pooja.singh@gmail.com', NULL, '2025-03-24'),
('Suresh Rao', 'suresh.rao1@gmail.com', '9221369415', '2025-03-31'),
('Tanvi Kulkarni', 'tanvi.kulkarni86@gmail.com', '9078070719', '2025-04-07'),
('Tarun Shetty', 'tarun.shetty30@outlook.com', '9424545182', '2025-04-13'),
('Rekha Hegde', 'rekha.hegde@gmail.com', '9867851415', '2025-06-04'),
('Swathi Reddy', 'swathi.reddy@hotmail.com', '9662752937', '2025-06-06'),
('Aditya Hegde', 'aditya.hegde@gmail.com', '9395262001', '2025-06-06'),
('Sunita Khan', 'sunita.khan@gmail.com', '9060242116', '2025-07-08'),
('Siddharth Mishra', 'siddharth.mishra17@outlook.com', '9415441709', '2025-07-12'),
('Pooja Sharma', 'pooja.sharma19@gmail.com', '9021202327', '2025-07-19'),
('Vikram Menon', 'vikram.menon@outlook.com', '9603333279', '2025-07-22'),
('Harish Gupta', 'harish.gupta31@yahoo.com', '9579151752', '2025-07-22'),
('Karthik Das', 'karthik.das@gmail.com', '9604988922', '2025-08-15'),
('Aarav Khan', 'aarav.khan@hotmail.com', '9892711304', '2025-08-31'),
('Suresh Rao', 'suresh.rao75@gmail.com', '9384574948', '2025-09-01'),
('Aisha Nair', 'aisha.nair@gmail.com', '9989889286', '2025-09-23'),
('Vivaan Kumar', 'vivaan.kumar@outlook.com', NULL, '2025-10-11');

INSERT INTO books (title, author, category, total_copies, copies_available) VALUES
('The Alchemist', 'Paulo Coelho', 'Fiction', 3, 3),
('Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 1, 1),
('The God of Small Things', 'Arundhati Roy', 'Fiction', 4, 3),
('Godan', 'Munshi Premchand', 'Fiction', 5, 5),
('Malgudi Days', 'R.K. Narayan', 'Fiction', 3, 3),
('The White Tiger', 'Aravind Adiga', 'Fiction', 2, 2),
('Midnight''s Children', 'Salman Rushdie', 'Fiction', 3, 2),
('The Guide', 'R.K. Narayan', 'Fiction', 1, 0),
('A Suitable Boy', 'Vikram Seth', 'Fiction', 2, 2),
('The Namesake', 'Jhumpa Lahiri', 'Fiction', 3, 3),
('Train to Pakistan', 'Khushwant Singh', 'Fiction', 3, 3),
('Gitanjali', 'Rabindranath Tagore', 'Poetry', 2, 2),
('Discovery of India', 'Jawaharlal Nehru', 'History', 1, 1),
('India After Gandhi', 'Ramachandra Guha', 'History', 3, 3),
('An Era of Darkness', 'Shashi Tharoor', 'History', 3, 3),
('Sapiens', 'Yuval Noah Harari', 'History', 1, 1),
('Guns, Germs, and Steel', 'Jared Diamond', 'History', 1, 0),
('The Argumentative Indian', 'Amartya Sen', 'History', 1, 1),
('Clean Code', 'Robert C. Martin', 'Technology', 2, 0),
('The Pragmatic Programmer', 'Andrew Hunt', 'Technology', 3, 2),
('Introduction to Algorithms', 'Thomas H. Cormen', 'Technology', 1, 1),
('Database System Concepts', 'Abraham Silberschatz', 'Technology', 3, 3),
('Fundamentals of Database Systems', 'Ramez Elmasri', 'Technology', 1, 1),
('Let Us C', 'Yashavant Kanetkar', 'Technology', 3, 2),
('Head First Java', 'Kathy Sierra', 'Technology', 2, 1),
('Python Crash Course', 'Eric Matthes', 'Technology', 3, 3),
('Designing Data-Intensive Applications', 'Martin Kleppmann', 'Technology', 3, 3),
('Computer Networks', 'Andrew S. Tanenbaum', 'Technology', 2, 2),
('Operating System Concepts', 'Abraham Silberschatz', 'Technology', 5, 5),
('Learning SQL', 'Alan Beaulieu', 'Technology', 2, 2),
('SQL in 10 Minutes', 'Ben Forta', 'Technology', 2, 2),
('Atomic Habits', 'James Clear', 'Self-Help', 1, 1),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 'Self-Help', 4, 4),
('The Power of Now', 'Eckhart Tolle', 'Self-Help', 2, 2),
('Ikigai', 'Hector Garcia', 'Self-Help', 5, 4),
('You Can Win', 'Shiv Khera', 'Self-Help', 5, 4),
('The Monk Who Sold His Ferrari', 'Robin Sharma', 'Self-Help', 4, 2),
('Think and Grow Rich', 'Napoleon Hill', 'Self-Help', 3, 3),
('How to Win Friends and Influence People', 'Dale Carnegie', 'Self-Help', 3, 3),
('Deep Work', 'Cal Newport', 'Self-Help', 2, 2),
('The Psychology of Money', 'Morgan Housel', 'Finance', 3, 2),
('The Intelligent Investor', 'Benjamin Graham', 'Finance', 1, 1),
('Zero to One', 'Peter Thiel', 'Business', 3, 2),
('The Lean Startup', 'Eric Ries', 'Business', 1, 0),
('Good to Great', 'Jim Collins', 'Business', 3, 3),
('Shoe Dog', 'Phil Knight', 'Biography', 2, 0),
('Steve Jobs', 'Walter Isaacson', 'Biography', 2, 2),
('My Experiments with Truth', 'M.K. Gandhi', 'Biography', 1, 1),
('Long Walk to Freedom', 'Nelson Mandela', 'Biography', 2, 2),
('The Story of My Life', 'Helen Keller', 'Biography', 3, 3),
('A Brief History of Time', 'Stephen Hawking', 'Science', 1, 0),
('Cosmos', 'Carl Sagan', 'Science', 1, 1),
('The Selfish Gene', 'Richard Dawkins', 'Science', 5, 4),
('Surely You''re Joking, Mr. Feynman', 'Richard Feynman', 'Science', 2, 2),
('Physics for Scientists and Engineers', 'Raymond Serway', 'Science', 3, 3),
('Concepts of Physics', 'H.C. Verma', 'Science', 2, 2),
('Higher Engineering Mathematics', 'B.S. Grewal', 'Mathematics', 1, 1),
('Quantitative Aptitude', 'R.S. Aggarwal', 'Competitive Exams', 3, 3),
('Indian Polity', 'M. Laxmikanth', 'Competitive Exams', 3, 3),
('Objective General English', 'S.P. Bakshi', 'Competitive Exams', 5, 4),
('Harry Potter and the Philosopher''s Stone', 'J.K. Rowling', 'Fantasy', 2, 2),
('The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 3, 3),
('A Game of Thrones', 'George R.R. Martin', 'Fantasy', 5, 5),
('The Immortals of Meluha', 'Amish Tripathi', 'Fantasy', 3, 2),
('Ponniyin Selvan', 'Kalki Krishnamurthy', 'Historical Fiction', 2, 2),
('The Da Vinci Code', 'Dan Brown', 'Thriller', 5, 5),
('Angels and Demons', 'Dan Brown', 'Thriller', 4, 4),
('The Girl with the Dragon Tattoo', 'Stieg Larsson', 'Thriller', 2, 1),
('Gone Girl', 'Gillian Flynn', 'Thriller', 3, 1),
('Sherlock Holmes: Complete Novels', 'Arthur Conan Doyle', 'Mystery', 3, 2),
('And Then There Were None', 'Agatha Christie', 'Mystery', 3, 3),
('Murder on the Orient Express', 'Agatha Christie', 'Mystery', 5, 3),
('Pride and Prejudice', 'Jane Austen', 'Classics', 5, 5),
('1984', 'George Orwell', 'Classics', 3, 3),
('Animal Farm', 'George Orwell', 'Classics', 3, 1),
('To Kill a Mockingbird', 'Harper Lee', 'Classics', 4, 3),
('The Great Gatsby', 'F. Scott Fitzgerald', 'Classics', 1, 1),
('The Little Prince', 'Antoine de Saint-Exupery', 'Classics', 5, 5),
('Panchatantra Tales', 'Vishnu Sharma', 'Children', 4, 4),
('Tenali Rama Stories', 'Traditional', 'Children', 3, 2),
('Amar Chitra Katha: Hanuman', 'Anant Pai', 'Children', 3, 3),
('Chanakya''s Chant', 'Ashwin Sanghi', 'Historical Fiction', 4, 3),
('Half Girlfriend', 'Chetan Bhagat', 'Fiction', 3, 3),
('Five Point Someone', 'Chetan Bhagat', 'Fiction', 1, 1),
('2 States', 'Chetan Bhagat', 'Fiction', 5, 5);

INSERT INTO loans (book_id, member_id, librarian_id, issue_date, due_date, return_date) VALUES
(69, 2, 4, '2023-08-25', '2023-09-08', '2023-09-09'),
(11, 2, 5, '2023-09-01', '2023-09-15', '2023-09-13'),
(39, 3, 2, '2023-09-04', '2023-09-18', '2023-09-15'),
(25, 2, 1, '2023-09-13', '2023-09-27', '2023-09-30'),
(31, 2, 3, '2023-11-11', '2023-11-26', '2023-11-26'),
(85, 5, 4, '2023-12-18', '2024-01-01', '2023-12-29'),
(70, 6, 2, '2024-01-18', '2024-02-02', '2024-01-30'),
(11, 13, 1, '2024-01-21', '2024-02-11', '2024-02-12'),
(68, 5, 1, '2024-02-01', '2024-02-22', '2024-02-24'),
(66, 2, 3, '2024-02-12', '2024-02-26', '2024-02-28'),
(64, 15, 3, '2024-02-12', '2024-02-26', '2024-02-28'),
(16, 19, 1, '2024-03-08', '2024-03-22', '2024-03-21'),
(49, 6, 5, '2024-03-12', '2024-04-02', '2024-04-04'),
(78, 6, 2, '2024-03-15', '2024-03-29', '2024-03-25'),
(67, 2, 1, '2024-03-16', '2024-04-06', '2024-04-06'),
(8, 18, 1, '2024-03-20', '2024-04-03', NULL),
(31, 22, 2, '2024-03-21', '2024-04-04', '2024-04-16'),
(75, 20, 5, '2024-04-08', '2024-04-23', '2024-04-22'),
(52, 22, 3, '2024-04-14', '2024-04-28', '2024-04-29'),
(19, 5, 5, '2024-04-18', '2024-05-09', '2024-05-09'),
(34, 17, 2, '2024-04-24', '2024-05-08', '2024-05-07'),
(44, 19, 5, '2024-04-27', '2024-05-11', '2024-05-09'),
(11, 6, 3, '2024-04-30', '2024-05-14', '2024-05-12'),
(78, 11, 1, '2024-05-04', '2024-05-19', '2024-05-18'),
(67, 20, 2, '2024-05-09', '2024-05-23', '2024-06-27'),
(46, 6, 1, '2024-05-09', '2024-05-30', '2024-06-04'),
(84, 27, 5, '2024-05-12', '2024-05-26', '2024-05-28'),
(69, 26, 4, '2024-05-18', '2024-06-01', '2024-05-29'),
(49, 25, 2, '2024-05-18', '2024-06-01', '2024-06-03'),
(75, 5, 2, '2024-05-23', '2024-06-06', '2024-06-09'),
(24, 16, 1, '2024-05-23', '2024-06-06', '2024-06-06'),
(5, 11, 5, '2024-06-08', '2024-06-22', '2024-06-27'),
(68, 7, 2, '2024-06-10', '2024-06-24', NULL),
(76, 6, 5, '2024-06-15', '2024-06-29', '2024-06-27'),
(60, 5, 2, '2024-06-17', '2024-07-01', '2024-06-25'),
(7, 5, 1, '2024-06-19', '2024-07-03', '2024-06-29'),
(44, 22, 2, '2024-06-19', '2024-07-03', '2024-06-30'),
(39, 12, 1, '2024-06-21', '2024-07-06', '2024-07-05'),
(73, 16, 5, '2024-06-23', '2024-07-14', '2024-07-10'),
(4, 6, 1, '2024-06-24', '2024-07-08', '2024-07-20'),
(12, 16, 4, '2024-06-29', '2024-07-13', '2024-07-11'),
(53, 26, 1, '2024-06-30', '2024-07-14', '2024-07-13'),
(37, 8, 1, '2024-07-01', '2024-07-15', '2024-07-15'),
(59, 26, 5, '2024-07-06', '2024-07-27', '2024-07-28'),
(66, 25, 4, '2024-07-07', '2024-07-21', '2024-08-25'),
(47, 13, 4, '2024-07-07', '2024-07-21', '2024-07-19'),
(69, 27, 4, '2024-07-13', '2024-07-27', '2024-07-24'),
(39, 27, 4, '2024-07-14', '2024-07-28', '2024-07-30'),
(38, 19, 2, '2024-07-16', '2024-07-31', '2024-07-25'),
(2, 20, 2, '2024-07-19', '2024-08-02', '2024-08-10'),
(5, 27, 3, '2024-07-22', '2024-08-06', '2024-08-05'),
(61, 26, 3, '2024-07-23', '2024-08-13', '2024-08-25'),
(44, 5, 3, '2024-07-24', '2024-08-08', '2024-08-20'),
(65, 26, 1, '2024-07-29', '2024-08-12', '2024-08-06'),
(5, 19, 4, '2024-07-30', '2024-08-13', '2024-08-16'),
(80, 16, 1, '2024-08-03', '2024-08-17', '2024-08-15'),
(21, 1, 1, '2024-08-04', '2024-08-18', '2024-08-15'),
(3, 5, 1, '2024-08-04', '2024-08-18', '2024-08-15'),
(46, 5, 4, '2024-08-14', '2024-08-28', '2024-08-25'),
(21, 31, 3, '2024-08-19', '2024-09-02', '2024-08-31'),
(46, 16, 5, '2024-08-26', '2024-09-09', '2024-09-09'),
(46, 16, 4, '2024-09-08', '2024-09-22', '2024-09-20'),
(11, 5, 1, '2024-09-08', '2024-09-23', '2024-09-24'),
(58, 20, 3, '2024-09-13', '2024-09-28', '2024-09-28'),
(8, 26, 4, '2024-09-13', '2024-09-27', '2024-09-27'),
(80, 27, 4, '2024-09-19', '2024-10-04', '2024-10-02'),
(65, 6, 2, '2024-09-19', '2024-10-03', '2024-09-29'),
(69, 13, 5, '2024-09-20', '2024-10-04', '2024-11-08'),
(45, 26, 5, '2024-09-23', '2024-10-07', '2024-10-04'),
(40, 36, 5, '2024-09-25', '2024-10-09', '2024-10-03'),
(42, 19, 3, '2024-10-03', '2024-10-17', '2024-10-16'),
(30, 19, 3, '2024-10-06', '2024-10-20', '2024-10-25'),
(59, 22, 3, '2024-10-15', '2024-10-29', '2024-10-28'),
(80, 27, 4, '2024-10-18', '2024-11-01', '2024-11-02'),
(11, 30, 5, '2024-10-20', '2024-11-10', '2024-11-12'),
(24, 31, 2, '2024-10-24', '2024-11-08', '2024-11-20'),
(20, 28, 4, '2024-10-25', '2024-11-08', NULL),
(82, 27, 3, '2024-10-28', '2024-11-11', '2024-11-16'),
(77, 19, 3, '2024-10-28', '2024-11-18', '2024-11-17'),
(76, 27, 2, '2024-11-03', '2024-11-18', '2024-11-21'),
(85, 20, 2, '2024-11-04', '2024-11-18', '2024-11-16'),
(76, 36, 1, '2024-11-27', '2024-12-11', '2024-12-08'),
(82, 24, 1, '2024-11-28', '2024-12-12', '2024-12-11'),
(47, 2, 4, '2024-12-01', '2024-12-22', '2024-12-21'),
(60, 6, 5, '2024-12-03', '2024-12-17', '2024-12-17'),
(66, 13, 1, '2024-12-07', '2024-12-21', '2025-01-02'),
(57, 30, 1, '2024-12-12', '2024-12-26', '2024-12-28'),
(60, 19, 3, '2024-12-13', '2024-12-27', '2024-12-29'),
(83, 35, 3, '2024-12-14', '2024-12-28', '2025-01-05'),
(61, 34, 3, '2024-12-15', '2024-12-29', '2024-12-27'),
(41, 2, 5, '2024-12-17', '2025-01-01', '2025-01-09'),
(3, 35, 3, '2024-12-17', '2025-01-01', '2024-12-31'),
(45, 28, 4, '2024-12-17', '2024-12-31', '2025-01-05'),
(36, 17, 4, '2024-12-20', '2025-01-03', '2025-01-06'),
(75, 12, 1, '2024-12-21', '2025-01-04', '2024-12-31'),
(46, 27, 3, '2024-12-21', '2025-01-04', '2025-01-05'),
(19, 34, 2, '2024-12-24', '2025-01-08', '2025-01-05'),
(50, 18, 5, '2024-12-26', '2025-01-16', '2025-01-15'),
(78, 16, 1, '2024-12-29', '2025-01-19', '2025-01-31'),
(48, 31, 1, '2025-01-02', '2025-01-16', '2025-01-13'),
(46, 28, 2, '2025-01-03', '2025-01-17', '2025-01-14'),
(75, 24, 5, '2025-01-06', '2025-01-21', NULL),
(7, 26, 3, '2025-01-09', '2025-01-23', '2025-01-25'),
(56, 26, 5, '2025-01-12', '2025-01-26', '2025-02-03'),
(19, 13, 1, '2025-01-17', '2025-01-31', '2025-02-01'),
(10, 22, 2, '2025-01-19', '2025-02-09', '2025-02-21'),
(47, 26, 5, '2025-01-22', '2025-02-12', '2025-02-13'),
(73, 6, 5, '2025-02-04', '2025-02-19', '2025-02-15'),
(57, 34, 2, '2025-02-05', '2025-02-26', '2025-02-27'),
(37, 22, 5, '2025-02-07', '2025-02-21', '2025-02-23'),
(65, 44, 4, '2025-02-09', '2025-02-24', '2025-02-22'),
(36, 19, 4, '2025-02-11', '2025-02-25', '2025-02-25'),
(72, 34, 3, '2025-02-11', '2025-02-25', '2025-02-23'),
(37, 22, 2, '2025-02-13', '2025-02-28', '2025-02-27'),
(15, 2, 3, '2025-02-16', '2025-03-02', '2025-04-06'),
(39, 5, 5, '2025-02-16', '2025-03-02', '2025-03-22'),
(10, 28, 4, '2025-02-17', '2025-03-10', '2025-03-12'),
(34, 36, 2, '2025-02-18', '2025-03-04', '2025-02-28'),
(79, 18, 4, '2025-02-18', '2025-03-05', '2025-03-17'),
(17, 44, 1, '2025-02-24', '2025-03-10', '2025-03-11'),
(69, 5, 5, '2025-02-25', '2025-03-18', '2025-03-23'),
(22, 35, 5, '2025-03-01', '2025-03-16', '2025-03-12'),
(76, 42, 1, '2025-03-02', '2025-03-17', '2025-03-19'),
(62, 40, 3, '2025-03-04', '2025-03-18', '2025-03-19'),
(13, 44, 5, '2025-03-06', '2025-03-20', '2025-03-14'),
(3, 36, 4, '2025-03-06', '2025-03-21', '2025-03-24'),
(33, 40, 1, '2025-03-07', '2025-03-21', '2025-03-19'),
(39, 38, 5, '2025-03-08', '2025-03-22', '2025-03-21'),
(41, 26, 4, '2025-03-09', '2025-03-23', '2025-03-17'),
(32, 24, 2, '2025-03-17', '2025-03-31', '2025-03-30'),
(80, 35, 3, '2025-03-19', '2025-04-09', '2025-04-05'),
(72, 40, 4, '2025-03-20', '2025-04-03', '2025-03-31'),
(43, 42, 5, '2025-03-25', '2025-04-08', '2025-04-09'),
(46, 22, 5, '2025-03-31', '2025-04-21', '2025-04-29'),
(4, 28, 2, '2025-04-03', '2025-04-17', '2025-04-17'),
(84, 16, 4, '2025-04-03', '2025-04-17', '2025-04-15'),
(36, 40, 1, '2025-04-04', '2025-04-18', '2025-04-15'),
(49, 43, 3, '2025-04-07', '2025-04-21', '2025-04-23'),
(82, 5, 5, '2025-04-08', '2025-04-23', '2025-05-01'),
(29, 22, 1, '2025-04-11', '2025-04-26', '2025-04-26'),
(75, 27, 4, '2025-04-13', '2025-04-27', '2025-04-25'),
(47, 17, 2, '2025-04-14', '2025-05-05', '2025-05-08'),
(44, 36, 1, '2025-04-15', '2025-04-29', '2025-04-29'),
(43, 28, 1, '2025-04-15', '2025-04-29', '2025-04-26'),
(45, 40, 5, '2025-04-21', '2025-05-05', '2025-05-07'),
(48, 3, 1, '2025-04-25', '2025-05-09', '2025-05-11'),
(73, 49, 4, '2025-04-26', '2025-05-10', '2025-05-12'),
(59, 30, 5, '2025-04-26', '2025-05-11', '2025-05-09'),
(46, 49, 1, '2025-05-02', '2025-05-16', '2025-05-15'),
(35, 28, 2, '2025-05-05', '2025-05-20', NULL),
(34, 25, 5, '2025-05-06', '2025-05-20', '2025-05-18'),
(19, 45, 1, '2025-05-08', '2025-05-29', '2025-06-03'),
(67, 20, 5, '2025-05-08', '2025-05-29', '2025-05-26'),
(50, 40, 1, '2025-05-10', '2025-05-24', '2025-05-27'),
(60, 36, 4, '2025-05-13', '2025-06-03', '2025-06-03'),
(19, 40, 1, '2025-05-17', '2025-05-31', '2025-06-05'),
(43, 51, 1, '2025-05-17', '2025-05-31', '2025-06-20'),
(35, 18, 4, '2025-05-19', '2025-06-09', '2025-06-08'),
(43, 43, 5, '2025-05-25', '2025-06-09', '2025-06-29'),
(11, 35, 1, '2025-05-27', '2025-06-17', '2025-06-18'),
(77, 5, 3, '2025-05-28', '2025-06-12', '2025-06-12'),
(55, 39, 5, '2025-05-29', '2025-06-12', '2025-06-17'),
(21, 47, 5, '2025-05-29', '2025-06-19', '2025-06-17'),
(77, 51, 4, '2025-06-01', '2025-06-22', '2025-06-24'),
(59, 51, 1, '2025-06-04', '2025-06-18', '2025-06-21'),
(31, 6, 5, '2025-06-05', '2025-06-19', '2025-06-19'),
(71, 24, 1, '2025-06-06', '2025-06-21', '2025-06-23'),
(67, 5, 4, '2025-06-08', '2025-06-23', '2025-06-23'),
(41, 14, 4, '2025-06-10', '2025-06-24', '2025-06-20'),
(39, 16, 5, '2025-06-11', '2025-07-02', '2025-07-04'),
(69, 39, 4, '2025-06-12', '2025-06-26', '2025-06-20'),
(58, 51, 5, '2025-06-13', '2025-07-04', '2025-08-08'),
(82, 54, 1, '2025-06-14', '2025-06-28', '2025-06-26'),
(36, 35, 2, '2025-06-15', '2025-07-06', '2025-07-06'),
(82, 7, 1, '2025-06-16', '2025-06-30', '2025-08-04'),
(22, 35, 5, '2025-06-17', '2025-07-01', '2025-06-30'),
(80, 40, 4, '2025-06-18', '2025-07-03', '2025-07-03'),
(11, 40, 1, '2025-06-19', '2025-07-04', '2025-07-09'),
(4, 48, 2, '2025-06-21', '2025-07-05', '2025-07-04'),
(75, 17, 4, '2025-06-22', '2025-07-13', '2025-07-16'),
(47, 51, 2, '2025-06-23', '2025-07-07', '2025-07-05'),
(50, 24, 2, '2025-06-25', '2025-07-09', '2025-07-10'),
(40, 51, 3, '2025-06-26', '2025-07-10', '2025-08-14'),
(41, 51, 2, '2025-06-26', '2025-07-10', '2025-07-09'),
(47, 22, 3, '2025-06-27', '2025-07-11', '2025-07-19'),
(67, 31, 5, '2025-06-28', '2025-07-12', '2025-08-01'),
(72, 31, 2, '2025-06-28', '2025-07-19', '2025-07-15'),
(46, 35, 1, '2025-07-01', '2025-07-15', '2025-07-14'),
(81, 49, 4, '2025-07-01', '2025-07-16', '2025-07-15'),
(44, 51, 4, '2025-07-02', '2025-07-23', '2025-07-23'),
(67, 22, 1, '2025-07-06', '2025-07-20', '2025-07-16'),
(81, 48, 3, '2025-07-06', '2025-07-20', '2025-07-19'),
(37, 39, 1, '2025-07-06', '2025-07-20', '2025-07-17'),
(70, 40, 5, '2025-07-08', '2025-07-22', '2025-07-30'),
(62, 36, 3, '2025-07-08', '2025-07-22', '2025-07-23'),
(50, 50, 4, '2025-07-09', '2025-07-23', '2025-07-21'),
(55, 27, 5, '2025-07-12', '2025-07-26', '2025-07-27'),
(85, 53, 4, '2025-07-13', '2025-08-03', '2025-08-01'),
(5, 48, 4, '2025-07-15', '2025-08-05', '2025-08-17'),
(3, 5, 1, '2025-07-15', '2025-07-29', '2025-08-18'),
(15, 19, 1, '2025-07-15', '2025-08-05', '2025-08-05'),
(39, 19, 5, '2025-07-15', '2025-07-30', '2025-09-03'),
(68, 54, 4, '2025-07-16', '2025-07-30', '2025-07-24'),
(22, 28, 3, '2025-07-18', '2025-08-08', '2025-08-08'),
(81, 42, 4, '2025-07-22', '2025-08-05', '2025-08-03'),
(26, 30, 3, '2025-07-23', '2025-08-06', '2025-08-03'),
(43, 24, 5, '2025-07-24', '2025-08-07', '2025-08-09'),
(65, 57, 2, '2025-07-24', '2025-08-14', '2025-08-15'),
(52, 54, 3, '2025-07-26', '2025-08-16', '2025-08-16'),
(51, 53, 3, '2025-07-27', '2025-08-10', '2025-08-08'),
(78, 46, 3, '2025-07-28', '2025-08-11', '2025-08-14'),
(44, 52, 1, '2025-07-29', '2025-08-12', '2025-08-09'),
(14, 26, 5, '2025-07-30', '2025-08-14', '2025-08-17'),
(37, 50, 1, '2025-07-31', '2025-08-14', '2025-08-15'),
(56, 51, 5, '2025-08-02', '2025-08-16', '2025-08-13'),
(10, 54, 4, '2025-08-02', '2025-08-16', '2025-08-19'),
(69, 55, 2, '2025-08-04', '2025-08-19', '2025-08-20'),
(42, 19, 4, '2025-08-06', '2025-08-20', '2025-08-20'),
(44, 43, 4, '2025-08-08', '2025-08-22', '2025-08-16'),
(85, 3, 4, '2025-08-12', '2025-09-02', '2025-08-29'),
(9, 54, 2, '2025-08-14', '2025-09-04', '2025-09-02'),
(61, 19, 4, '2025-08-15', '2025-09-05', '2025-09-10'),
(15, 26, 5, '2025-08-16', '2025-09-06', '2025-09-06'),
(42, 54, 5, '2025-08-17', '2025-08-31', '2025-09-05'),
(11, 45, 2, '2025-08-22', '2025-09-06', '2025-09-05'),
(66, 52, 4, '2025-08-23', '2025-09-06', '2025-09-09'),
(39, 57, 5, '2025-08-23', '2025-09-06', '2025-09-07'),
(44, 59, 4, '2025-08-23', '2025-09-06', '2025-09-05'),
(46, 51, 2, '2025-08-24', '2025-09-14', '2025-09-14'),
(54, 35, 5, '2025-08-25', '2025-09-08', '2025-09-07'),
(41, 41, 1, '2025-08-26', '2025-09-09', '2025-09-17'),
(58, 59, 4, '2025-08-28', '2025-09-11', '2025-09-05'),
(46, 22, 4, '2025-08-31', '2025-09-14', '2025-09-12'),
(41, 59, 4, '2025-09-01', '2025-09-16', '2025-09-15'),
(53, 26, 3, '2025-09-01', '2025-09-15', '2025-09-18'),
(55, 43, 5, '2025-09-02', '2025-09-23', '2025-09-19'),
(82, 8, 4, '2025-09-02', '2025-09-16', '2025-09-14'),
(36, 7, 4, '2025-09-03', '2025-09-24', '2025-10-29'),
(67, 43, 1, '2025-09-04', '2025-09-18', '2025-09-18'),
(65, 48, 5, '2025-09-04', '2025-09-25', '2025-10-07'),
(61, 11, 1, '2025-09-05', '2025-09-19', '2025-09-16'),
(19, 41, 2, '2025-09-06', '2025-09-20', '2025-09-18'),
(18, 38, 2, '2025-09-08', '2025-09-29', '2025-09-29'),
(41, 31, 5, '2025-09-09', '2025-09-24', '2025-09-23'),
(72, 27, 3, '2025-09-09', '2025-09-30', '2025-09-27'),
(33, 50, 3, '2025-09-11', '2025-10-02', '2025-10-02'),
(39, 42, 3, '2025-09-12', '2025-10-03', '2025-10-06'),
(5, 17, 1, '2025-09-12', '2025-09-26', '2025-09-27'),
(44, 57, 5, '2025-09-12', '2025-09-26', '2025-09-26'),
(5, 35, 3, '2025-09-13', '2025-10-04', '2025-10-04'),
(7, 61, 1, '2025-09-14', '2025-10-05', '2025-10-10'),
(72, 40, 5, '2025-09-14', '2025-09-28', '2025-09-27'),
(19, 56, 1, '2025-09-16', '2025-09-30', '2025-11-04'),
(5, 42, 5, '2025-09-16', '2025-09-30', '2025-09-30'),
(29, 54, 2, '2025-09-17', '2025-10-01', '2025-09-25'),
(14, 56, 5, '2025-09-18', '2025-10-02', '2025-10-22'),
(70, 56, 2, '2025-09-20', '2025-10-04', '2025-09-30'),
(55, 39, 1, '2025-09-21', '2025-10-06', '2025-10-05'),
(22, 54, 4, '2025-09-21', '2025-10-05', '2025-10-07'),
(74, 34, 2, '2025-09-22', '2025-10-13', '2025-10-18'),
(2, 59, 5, '2025-09-24', '2025-10-08', '2025-10-13'),
(44, 30, 2, '2025-09-24', '2025-10-15', '2025-10-15'),
(2, 11, 3, '2025-09-25', '2025-10-09', '2025-10-11'),
(47, 51, 5, '2025-09-26', '2025-10-11', '2025-10-13'),
(44, 56, 3, '2025-09-26', '2025-10-10', '2025-10-09'),
(32, 51, 4, '2025-09-27', '2025-10-18', '2025-10-18'),
(44, 62, 3, '2025-09-28', '2025-10-12', '2025-10-17'),
(67, 56, 4, '2025-10-02', '2025-10-17', '2025-10-11'),
(24, 55, 4, '2025-10-03', '2025-10-18', '2025-10-20'),
(68, 59, 4, '2025-10-04', '2025-10-18', '2025-10-30'),
(77, 56, 5, '2025-10-05', '2025-10-19', '2025-10-16'),
(43, 31, 4, '2025-10-07', '2025-10-21', '2025-10-20'),
(77, 31, 1, '2025-10-07', '2025-10-21', '2025-10-20'),
(72, 62, 5, '2025-10-07', '2025-10-21', '2025-10-15'),
(79, 55, 3, '2025-10-08', '2025-10-23', '2025-10-22'),
(41, 62, 3, '2025-10-08', '2025-10-22', '2025-10-18'),
(11, 52, 4, '2025-10-09', '2025-10-24', '2025-10-26'),
(17, 59, 2, '2025-10-09', '2025-10-30', '2025-11-04'),
(80, 22, 5, '2025-10-09', '2025-10-23', '2025-10-19'),
(82, 54, 1, '2025-10-10', '2025-10-31', '2025-10-29'),
(85, 43, 3, '2025-10-11', '2025-11-01', '2025-11-01'),
(24, 62, 1, '2025-10-11', '2025-10-25', '2025-11-02'),
(67, 59, 1, '2025-10-12', '2025-10-27', '2025-10-24'),
(68, 59, 2, '2025-10-12', '2025-10-26', '2025-11-25'),
(41, 62, 1, '2025-10-13', '2025-11-03', NULL),
(54, 62, 2, '2025-10-14', '2025-10-28', '2025-11-09'),
(5, 60, 1, '2025-10-15', '2025-10-29', '2025-10-31'),
(47, 51, 4, '2025-10-15', '2025-11-05', '2025-11-04'),
(24, 53, 1, '2025-10-15', '2025-10-30', NULL),
(46, 51, 2, '2025-10-15', '2025-10-30', NULL),
(43, 60, 1, '2025-10-16', '2025-10-30', NULL),
(3, 34, 2, '2025-10-17', '2025-10-31', NULL),
(53, 54, 4, '2025-10-18', '2025-11-02', NULL),
(7, 54, 3, '2025-10-21', '2025-11-04', NULL),
(64, 26, 1, '2025-10-22', '2025-11-05', NULL),
(53, 57, 4, '2025-10-25', '2025-11-08', '2025-11-11'),
(82, 62, 2, '2025-10-25', '2025-11-09', NULL),
(80, 50, 3, '2025-10-25', '2025-11-08', NULL),
(60, 52, 5, '2025-10-25', '2025-11-08', NULL),
(76, 34, 3, '2025-10-26', '2025-11-09', NULL),
(47, 44, 2, '2025-10-26', '2025-11-09', '2025-11-14'),
(69, 59, 2, '2025-10-27', '2025-11-10', NULL),
(51, 62, 1, '2025-10-28', '2025-11-18', '2025-11-19'),
(25, 35, 2, '2025-10-28', '2025-11-12', NULL),
(20, 36, 1, '2025-10-29', '2025-11-12', '2025-11-08'),
(69, 57, 2, '2025-10-29', '2025-11-19', '2025-11-18'),
(47, 64, 1, '2025-10-29', '2025-11-13', '2025-11-14'),
(69, 3, 3, '2025-10-30', '2025-11-13', '2025-11-13'),
(72, 18, 4, '2025-10-31', '2025-11-14', NULL),
(46, 27, 3, '2025-11-01', '2025-11-15', NULL),
(70, 62, 5, '2025-11-03', '2025-11-17', NULL),
(70, 15, 4, '2025-11-03', '2025-11-17', '2025-11-13'),
(37, 61, 5, '2025-11-03', '2025-11-17', NULL),
(19, 62, 5, '2025-11-05', '2025-11-20', '2025-11-20'),
(69, 53, 1, '2025-11-07', '2025-11-22', NULL),
(12, 60, 2, '2025-11-07', '2025-11-21', '2025-11-25'),
(51, 63, 1, '2025-11-10', '2025-11-25', NULL),
(36, 64, 3, '2025-11-10', '2025-11-24', NULL),
(45, 34, 1, '2025-11-12', '2025-12-03', '2025-11-25'),
(42, 62, 2, '2025-11-14', '2025-11-28', '2025-11-25'),
(13, 62, 1, '2025-11-15', '2025-11-30', '2025-11-25'),
(53, 22, 4, '2025-11-15', '2025-11-29', '2025-11-25'),
(19, 36, 3, '2025-11-15', '2025-12-06', NULL),
(37, 44, 1, '2025-11-18', '2025-12-02', NULL),
(44, 63, 3, '2025-11-19', '2025-12-10', NULL),
(75, 56, 3, '2025-11-19', '2025-12-03', NULL),
(17, 60, 3, '2025-11-21', '2025-12-05', NULL),
(70, 36, 3, '2025-11-22', '2025-12-06', '2025-11-25'),
(19, 60, 5, '2025-11-22', '2025-12-06', NULL),
(72, 63, 1, '2025-11-24', '2025-12-08', NULL);


-- ---------------- VIEWS ----------------
-- A view is a saved SELECT query. You can use it like a table.

CREATE VIEW v_active_loans AS
SELECT l.loan_id, b.title, m.name AS member_name, m.phone,
       l.issue_date, l.due_date,
       GREATEST(DATEDIFF(CURDATE(), l.due_date), 0) AS days_overdue
FROM loans l
JOIN books b   ON b.book_id = l.book_id
JOIN members m ON m.member_id = l.member_id
WHERE l.return_date IS NULL;

CREATE VIEW v_member_summary AS
SELECT m.member_id, m.name,
       COUNT(l.loan_id) AS total_loans,
       SUM(l.return_date IS NULL) AS currently_holding
FROM members m
LEFT JOIN loans l ON l.member_id = m.member_id
GROUP BY m.member_id, m.name;

-- ---------------- STORED PROCEDURES ----------------
-- A procedure is a saved block of steps that you run with CALL.
-- DELIMITER $$ lets us use ; inside the block without ending it early.


DELIMITER $$

CREATE PROCEDURE issue_book(IN p_book INT, IN p_member INT, IN p_librarian INT)
BEGIN
    DECLARE v_copies INT;
    -- if anything fails, undo all changes made so far
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- a transaction = all steps succeed together or none of them do
    START TRANSACTION;
    SELECT copies_available INTO v_copies FROM books WHERE book_id = p_book FOR UPDATE;

    IF v_copies IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Book not found';
    ELSEIF v_copies < 1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'No copies available right now';
    END IF;

    -- step 1: record the loan (due in 14 days)
    INSERT INTO loans (book_id, member_id, librarian_id, issue_date, due_date)
    VALUES (p_book, p_member, p_librarian, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 14 DAY));

    -- step 2: one less copy on the shelf
    UPDATE books SET copies_available = copies_available - 1 WHERE book_id = p_book;
    COMMIT;
END$$

CREATE PROCEDURE return_book(IN p_loan INT)
BEGIN
    DECLARE v_book INT;
    -- if anything fails, undo all changes made so far
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    SELECT book_id INTO v_book FROM loans
    WHERE loan_id = p_loan AND return_date IS NULL FOR UPDATE;

    IF v_book IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Loan not found or already returned';
    END IF;

    UPDATE loans SET return_date = CURDATE() WHERE loan_id = p_loan;
    UPDATE books SET copies_available = copies_available + 1 WHERE book_id = v_book;
    COMMIT;
END$$

-- ---------------- TRIGGER ----------------
-- A trigger runs automatically when something happens on a table.
-- This one runs before a new loan is inserted and stops it if the member already has 3 books.
CREATE TRIGGER trg_loan_limit
BEFORE INSERT ON loans
FOR EACH ROW
BEGIN
    IF NEW.return_date IS NULL AND
       (SELECT COUNT(*) FROM loans
        WHERE member_id = NEW.member_id AND return_date IS NULL) >= 3 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Member already has 3 books issued';
    END IF;
END$$

DELIMITER ;

-- ---------------- QUESTIONS TO BE ANSWERED ----------------

-- Books currently issued
SELECT * FROM v_active_loans ORDER BY days_overdue DESC;

-- Overdue books with fine (Rs. 2 per day)
SELECT member_name, title, days_overdue, days_overdue * 2 AS fine_rs
FROM v_active_loans WHERE days_overdue > 0
ORDER BY fine_rs DESC;

-- Top 10 most borrowed books
SELECT b.title, b.author, COUNT(*) AS times_borrowed
FROM loans l JOIN books b ON b.book_id = l.book_id
GROUP BY b.book_id, b.title, b.author
ORDER BY times_borrowed DESC LIMIT 10;

-- Category-wise loan count
SELECT b.category, COUNT(*) AS loans
FROM loans l JOIN books b ON b.book_id = l.book_id
GROUP BY b.category ORDER BY loans DESC;

-- Members who never borrowed
SELECT m.member_id, m.name, m.join_date
FROM members m LEFT JOIN loans l ON l.member_id = m.member_id
WHERE l.loan_id IS NULL;

-- Monthly loan trend
SELECT DATE_FORMAT(issue_date, '%Y-%m') AS month, COUNT(*) AS loans_issued
FROM loans GROUP BY month ORDER BY month;

-- Librarian workload
SELECT lb.name, COUNT(*) AS loans_handled
FROM loans l JOIN librarians lb ON lb.librarian_id = l.librarian_id
GROUP BY lb.librarian_id, lb.name ORDER BY loans_handled DESC;

-- Average days a book is kept, of each category
SELECT b.category, ROUND(AVG(DATEDIFF(l.return_date, l.issue_date)), 1) AS avg_days_kept
FROM loans l JOIN books b ON b.book_id = l.book_id
WHERE l.return_date IS NOT NULL
GROUP BY b.category;

-- Late returns per member (returned after due date)
SELECT m.name, COUNT(*) AS late_returns
FROM loans l JOIN members m ON m.member_id = l.member_id
WHERE l.return_date > l.due_date
GROUP BY m.member_id, m.name
HAVING late_returns >= 3
ORDER BY late_returns DESC;

-- Rank members by number of loans
SELECT name, total_loans,
       RANK() OVER (ORDER BY total_loans DESC) AS borrower_rank
FROM v_member_summary;

-- Books with no copies left
SELECT title, total_copies, copies_available FROM books WHERE copies_available = 0;



