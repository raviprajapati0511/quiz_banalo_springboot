DROP DATABASE IF EXISTS quizapp;
CREATE DATABASE quizapp;
USE quizapp;

-- =========================
-- 1. QUESTION TABLE
-- =========================
-- Matches your Question.java entity
CREATE TABLE question (
    id INT PRIMARY KEY,
    question_title VARCHAR(255),
    option1 VARCHAR(255),
    option2 VARCHAR(255),
    option3 VARCHAR(255),
    option4 VARCHAR(255),
    right_answer VARCHAR(255),
    difficultylevel VARCHAR(255),
    category VARCHAR(255)
);

-- =========================
-- 2. QUIZ TABLE
-- =========================
-- Matches your Quiz.java entity
CREATE TABLE quiz (
    id INT PRIMARY KEY,
    title VARCHAR(255)
);

-- =========================
-- 3. QUIZ_QUESTIONS (Join Table)
-- =========================
-- Matches the @ManyToMany relationship in Quiz.java
CREATE TABLE quiz_questions (
    quiz_id INT NOT NULL,
    questions_id INT NOT NULL,
    FOREIGN KEY (quiz_id) REFERENCES quiz(id),
    FOREIGN KEY (questions_id) REFERENCES question(id)
);

-- =========================
-- 4. HIBERNATE SEQUENCE TABLES
-- =========================
-- Because you used @GeneratedValue(strategy = GenerationType.SEQUENCE) in Java,
-- Hibernate requires these tables to generate IDs in MySQL.
CREATE TABLE question_seq (next_val BIGINT);
INSERT INTO question_seq VALUES (1);

CREATE TABLE quiz_seq (next_val BIGINT);
INSERT INTO quiz_seq VALUES (1);
USE quizapp;
SELECT * FROM quiz;

USE quizapp;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) UNIQUE,
    password VARCHAR(255),
    role VARCHAR(20) 
);

-- Insert a default Admin and Student so you can log in immediately
INSERT INTO users (username, password, role) VALUES ('admin', 'admin123', 'ADMIN');
INSERT INTO users (username, password, role) VALUES ('student', 'student123', 'STUDENT');

CREATE TABLE quiz_attempt (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    quiz_id INT,
    score INT,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (quiz_id) REFERENCES quiz(id)
);

SELECT * FROM users;

USE quizapp;

-- Insert Multiple Questions at Once!
INSERT INTO question (id, question_title, option1, option2, option3, option4, right_answer, difficultylevel, category) VALUES

-- ==================== JAVA ====================
(1, 'Which component is used to compile, debug and execute java programs?', 'JRE', 'JIT', 'JDK', 'JVM', 'JDK', 'Easy', 'Java'),
(2, 'Which of these cannot be used for a variable name in Java?', 'identifier & keyword', 'identifier', 'keyword', 'none of the mentioned', 'keyword', 'Medium', 'Java'),

-- ==================== OOPs ====================
(3, 'Which principle of OOP hides the internal details of an object?', 'Polymorphism', 'Encapsulation', 'Inheritance', 'Abstraction', 'Encapsulation', 'Easy', 'OOPs'),
(4, 'Method overloading is an example of what type of polymorphism?', 'Compile-time', 'Run-time', 'Dynamic', 'Static', 'Compile-time', 'Medium', 'OOPs'),

-- ==================== DSA ====================
(5, 'Which data structure follows the LIFO (Last In First Out) principle?', 'Queue', 'Tree', 'Stack', 'Linked List', 'Stack', 'Easy', 'DSA'),
(6, 'What is the worst-case time complexity of QuickSort?', 'O(n log n)', 'O(n)', 'O(log n)', 'O(n^2)', 'O(n^2)', 'Hard', 'DSA'),

-- ==================== APTITUDE ====================
(7, 'If a train runs at 72 km/hr, how much distance will it cover in 15 seconds?', '150 meters', '200 meters', '300 meters', '450 meters', '300 meters', 'Medium', 'Aptitude'),
(8, 'Look at this series: 2, 6, 18, 54, ... What number should come next?', '108', '148', '162', '216', '162', 'Hard', 'Aptitude'),

-- ==================== SCIENCE ====================
(9, 'What is the powerhouse of the cell?', 'Nucleus', 'Ribosome', 'Mitochondria', 'Endoplasmic Reticulum', 'Mitochondria', 'Easy', 'Science'),
(10, 'According to Newton''s Second Law, Force is equal to mass multiplied by what?', 'Velocity', 'Acceleration', 'Gravity', 'Speed', 'Acceleration', 'Medium', 'Science'),

-- ==================== MATHS ====================
(11, 'What is the derivative of x^2?', 'x', '2x', 'x^2', '2', '2x', 'Easy', 'Maths'),
(12, 'What is the value of Pi to two decimal places?', '3.12', '3.14', '3.16', '3.18', '3.14', 'Easy', 'Maths'),

-- ==================== ENGLISH ====================
(13, 'What is the synonym for "Ubiquitous"?', 'Rare', 'Everywhere', 'Expensive', 'Dangerous', 'Everywhere', 'Hard', 'English'),
(14, 'Identify the correctly spelled word.', 'Accommodate', 'Acommodate', 'Accomodate', 'Acomodate', 'Accommodate', 'Medium', 'English'),

-- ==================== WEB TECHNOLOGY ====================
(15, 'What does HTML stand for?', 'Hyper Text Markup Language', 'Home Tool Markup Language', 'Hyperlinks and Text Markup Language', 'Hyper Tool Markup Language', 'Hyper Text Markup Language', 'Easy', 'Web Technology'),
(16, 'Which CSS property controls the text size?', 'font-style', 'text-size', 'font-size', 'text-style', 'font-size', 'Easy', 'Web Technology'),

-- ==================== SYSTEM DESIGN ====================
(17, 'Which of the following distributes network traffic across multiple servers?', 'Database', 'Cache', 'Load Balancer', 'Firewall', 'Load Balancer', 'Medium', 'System Design'),
(18, 'In the CAP theorem, what does the "P" stand for?', 'Performance', 'Partition Tolerance', 'Processing', 'Persistence', 'Partition Tolerance', 'Hard', 'System Design'),

-- ==================== SYSTEM PROGRAMMING ====================
(19, 'Which program translates assembly language to machine code?', 'Compiler', 'Interpreter', 'Assembler', 'Linker', 'Assembler', 'Medium', 'System Programming'),
(20, 'What is the main function of an Operating System?', 'Manage hardware resources', 'Compile code', 'Browse the internet', 'Edit text', 'Manage hardware resources', 'Easy', 'System Programming'),

-- ==================== MACHINE LEARNING ====================
(21, 'Which algorithm is used for Classification problems?', 'Linear Regression', 'K-Means', 'Logistic Regression', 'Apriori', 'Logistic Regression', 'Medium', 'Machine Learning'),
(22, 'When a model performs well on training data but poorly on unseen data, it is called:', 'Underfitting', 'Overfitting', 'Optimization', 'Regularization', 'Overfitting', 'Hard', 'Machine Learning'),

-- ==================== DATA SCIENCE ====================
(23, 'Which Python library is primarily used for data manipulation and analysis?', 'TensorFlow', 'Keras', 'Pandas', 'PyTorch', 'Pandas', 'Easy', 'Data Science'),
(24, 'What does the term "Outlier" mean in a dataset?', 'A common value', 'An extreme value', 'The average value', 'The median value', 'An extreme value', 'Medium', 'Data Science'),

-- ==================== ARTIFICIAL INTELLIGENCE ====================
(25, 'Who is known as the father of Artificial Intelligence?', 'Alan Turing', 'John McCarthy', 'Elon Musk', 'Geoffrey Hinton', 'John McCarthy', 'Easy', 'Artificial Intelligence'),
(26, 'Which test determines if a computer can think like a human?', 'Turing Test', 'Babbage Test', 'Alpha Test', 'Cognitive Test', 'Turing Test', 'Medium', 'Artificial Intelligence');

-- ==========================================================
-- VERY IMPORTANT: Update the sequence so Java doesn't crash!
-- ==========================================================
UPDATE question_seq SET next_val = 100;

-- 1. Turn off safe updates temporarily
SET SQL_SAFE_UPDATES = 0;

-- 2. Update the sequence (I set it to 200 since we just added 130 questions)
UPDATE question_seq SET next_val = 200;

-- 3. Turn safe updates back on to keep your database protected
SET SQL_SAFE_UPDATES = 1;

-- 1. Temporarily disable the relationship security checks
SET FOREIGN_KEY_CHECKS = 0;

-- 2. Clear out the old quiz mappings (so old quizzes don't look for deleted questions)
TRUNCATE TABLE quiz_questions;

-- 3. Now you can safely clear the question table!
TRUNCATE TABLE question;

-- 4. Turn the security checks back on
SET FOREIGN_KEY_CHECKS = 1;
USE quizapp;

-- 1. Turn off safe updates temporarily so we can reset the table
SET SQL_SAFE_UPDATES = 0;

-- 2. Clear out any old questions to start fresh
TRUNCATE TABLE question;

-- 3. Insert the 130 new questions
INSERT INTO question (id, question_title, option1, option2, option3, option4, right_answer, difficultylevel, category) VALUES

-- ==================== JAVA (1-10) ====================
(1, 'Which component is used to compile, debug and execute java programs?', 'JRE', 'JIT', 'JDK', 'JVM', 'JDK', 'Easy', 'Java'),
(2, 'Which of these cannot be used for a variable name in Java?', 'identifier & keyword', 'identifier', 'keyword', 'none of the mentioned', 'keyword', 'Medium', 'Java'),
(3, 'What is the extension of java code files?', '.js', '.txt', '.class', '.java', '.java', 'Easy', 'Java'),
(4, 'Which environment variable is used to set the java path?', 'MAVEN_PATH', 'JavaPATH', 'JAVA', 'JAVA_HOME', 'JAVA_HOME', 'Easy', 'Java'),
(5, 'Which of the following is not an OOPS concept in Java?', 'Polymorphism', 'Inheritance', 'Compilation', 'Encapsulation', 'Compilation', 'Easy', 'Java'),
(6, 'What is the size of float and double in java?', '32 and 64', '32 and 32', '64 and 64', '64 and 32', '32 and 64', 'Medium', 'Java'),
(7, 'Which exception is thrown when java is out of memory?', 'MemoryError', 'OutOfMemoryError', 'MemoryOutOfBoundsException', 'MemoryFullException', 'OutOfMemoryError', 'Hard', 'Java'),
(8, 'Which of these are selection statements in Java?', 'break', 'continue', 'for()', 'if()', 'if()', 'Easy', 'Java'),
(9, 'Which keyword is used to stop inheritance in Java?', 'static', 'final', 'abstract', 'private', 'final', 'Medium', 'Java'),
(10, 'Which class provides system independent server side implementation?', 'Socket', 'Server', 'ServerSocket', 'ServerReader', 'ServerSocket', 'Hard', 'Java'),

-- ==================== OOPs (11-20) ====================
(11, 'Which principle of OOP hides the internal details of an object?', 'Polymorphism', 'Encapsulation', 'Inheritance', 'Abstraction', 'Encapsulation', 'Easy', 'OOPs'),
(12, 'Method overloading is an example of what type of polymorphism?', 'Compile-time', 'Run-time', 'Dynamic', 'Static', 'Compile-time', 'Medium', 'OOPs'),
(13, 'Which concept allows a class to acquire the properties of another class?', 'Encapsulation', 'Polymorphism', 'Inheritance', 'Abstraction', 'Inheritance', 'Easy', 'OOPs'),
(14, 'What is a template for creating objects?', 'Method', 'Function', 'Variable', 'Class', 'Class', 'Easy', 'OOPs'),
(15, 'Which of the following cannot be instantiated?', 'Abstract Class', 'Concrete Class', 'Final Class', 'Static Class', 'Abstract Class', 'Medium', 'OOPs'),
(16, 'What refers to the ability of an object to take on many forms?', 'Abstraction', 'Encapsulation', 'Inheritance', 'Polymorphism', 'Polymorphism', 'Easy', 'OOPs'),
(17, 'What type of inheritance is not supported in Java?', 'Single', 'Multilevel', 'Multiple', 'Hierarchical', 'Multiple', 'Medium', 'OOPs'),
(18, 'Which function is called automatically when an object is created?', 'Destructor', 'Constructor', 'Main', 'Initializer', 'Constructor', 'Easy', 'OOPs'),
(19, 'What is the superclass of all classes in Java?', 'System', 'Main', 'Object', 'Super', 'Object', 'Easy', 'OOPs'),
(20, 'Binding method calls to their implementations at runtime is called?', 'Static binding', 'Early binding', 'Dynamic binding', 'Late execution', 'Dynamic binding', 'Hard', 'OOPs'),

-- ==================== DSA (21-30) ====================
(21, 'Which data structure follows the LIFO principle?', 'Queue', 'Tree', 'Stack', 'Linked List', 'Stack', 'Easy', 'DSA'),
(22, 'What is the worst-case time complexity of QuickSort?', 'O(n log n)', 'O(n)', 'O(log n)', 'O(n^2)', 'O(n^2)', 'Hard', 'DSA'),
(23, 'Which data structure is used for breadth first traversal of a graph?', 'Stack', 'Queue', 'List', 'Array', 'Queue', 'Medium', 'DSA'),
(24, 'What is the time complexity to insert an element at the front of a linked list?', 'O(1)', 'O(n)', 'O(log n)', 'O(n^2)', 'O(1)', 'Medium', 'DSA'),
(25, 'Which tree property ensures that the left child is smaller and right is greater?', 'AVL Tree', 'Binary Tree', 'Binary Search Tree', 'Heap', 'Binary Search Tree', 'Easy', 'DSA'),
(26, 'What is the maximum number of children a node in a binary tree can have?', '1', '2', '3', 'Infinite', '2', 'Easy', 'DSA'),
(27, 'Which sorting algorithm repeatedly swaps adjacent elements if they are in the wrong order?', 'Selection Sort', 'Insertion Sort', 'Merge Sort', 'Bubble Sort', 'Bubble Sort', 'Easy', 'DSA'),
(28, 'In a Min-Heap, the root node is always?', 'The largest element', 'The smallest element', 'The median element', 'Empty', 'The smallest element', 'Easy', 'DSA'),
(29, 'Which algorithmic paradigm is Dijkstra''s shortest path algorithm based on?', 'Divide and Conquer', 'Dynamic Programming', 'Greedy', 'Backtracking', 'Greedy', 'Hard', 'DSA'),
(30, 'What is the time complexity of binary search?', 'O(n)', 'O(n log n)', 'O(1)', 'O(log n)', 'O(log n)', 'Medium', 'DSA'),

-- ==================== APTITUDE (31-40) ====================
(31, 'If a train runs at 72 km/hr, how much distance will it cover in 15 seconds?', '150 meters', '200 meters', '300 meters', '450 meters', '300 meters', 'Medium', 'Aptitude'),
(32, 'Look at this series: 2, 6, 18, 54, ... What number should come next?', '108', '148', '162', '216', '162', 'Hard', 'Aptitude'),
(33, 'What is 15% of 80?', '10', '12', '14', '15', '12', 'Easy', 'Aptitude'),
(34, 'If A is the brother of B, B is the sister of C, and C is the father of D, how D is related to A?', 'Brother', 'Sister', 'Nephew', 'Cannot be determined', 'Cannot be determined', 'Hard', 'Aptitude'),
(35, 'Find the odd one out: 3, 5, 11, 14, 17, 21', '14', '17', '21', '11', '14', 'Medium', 'Aptitude'),
(36, 'A shopkeeper sells an article for Rs. 200 with a profit of 25%. What is the cost price?', '150', '160', '175', '180', '160', 'Hard', 'Aptitude'),
(37, 'Complete the series: 1, 4, 9, 16, 25, ?', '30', '32', '36', '40', '36', 'Easy', 'Aptitude'),
(38, 'How many days are there in a leap year?', '364', '365', '366', '367', '366', 'Easy', 'Aptitude'),
(39, 'What is the LCM of 4, 8, and 12?', '12', '24', '48', '96', '24', 'Medium', 'Aptitude'),
(40, 'If 5 men can build a wall in 10 days, how long will it take 10 men?', '5 days', '10 days', '20 days', '15 days', '5 days', 'Medium', 'Aptitude'),

-- ==================== SCIENCE (41-50) ====================
(41, 'What is the powerhouse of the cell?', 'Nucleus', 'Ribosome', 'Mitochondria', 'Endoplasmic Reticulum', 'Mitochondria', 'Easy', 'Science'),
(42, 'According to Newton''s Second Law, Force is equal to mass multiplied by what?', 'Velocity', 'Acceleration', 'Gravity', 'Speed', 'Acceleration', 'Medium', 'Science'),
(43, 'What is the chemical symbol for Gold?', 'Au', 'Ag', 'Gd', 'Go', 'Au', 'Easy', 'Science'),
(44, 'What gas do plants primarily absorb from the atmosphere?', 'Oxygen', 'Nitrogen', 'Carbon Dioxide', 'Hydrogen', 'Carbon Dioxide', 'Easy', 'Science'),
(45, 'Which planet is known as the Red Planet?', 'Venus', 'Jupiter', 'Saturn', 'Mars', 'Mars', 'Easy', 'Science'),
(46, 'What is the speed of light in a vacuum?', '300,000 km/s', '150,000 km/s', '1,000,000 km/s', '3,000 km/s', '300,000 km/s', 'Medium', 'Science'),
(47, 'What is the hardest natural substance on Earth?', 'Gold', 'Iron', 'Diamond', 'Platinum', 'Diamond', 'Easy', 'Science'),
(48, 'What is the main organ of the human cardiovascular system?', 'Brain', 'Liver', 'Lungs', 'Heart', 'Heart', 'Easy', 'Science'),
(49, 'What type of bond involves the sharing of electron pairs between atoms?', 'Ionic', 'Covalent', 'Metallic', 'Hydrogen', 'Covalent', 'Hard', 'Science'),
(50, 'Which part of the brain controls balance and coordination?', 'Cerebrum', 'Cerebellum', 'Brainstem', 'Hypothalamus', 'Cerebellum', 'Hard', 'Science'),

-- ==================== MATHS (51-60) ====================
(51, 'What is the derivative of x^2?', 'x', '2x', 'x^2', '2', '2x', 'Easy', 'Maths'),
(52, 'What is the value of Pi to two decimal places?', '3.12', '3.14', '3.16', '3.18', '3.14', 'Easy', 'Maths'),
(53, 'What is the square root of 144?', '10', '11', '12', '14', '12', 'Easy', 'Maths'),
(54, 'What is 7 cubed?', '21', '49', '343', '243', '343', 'Medium', 'Maths'),
(55, 'Solve for x: 2x + 5 = 15', '2', '5', '10', '15', '5', 'Easy', 'Maths'),
(56, 'What is the sum of angles in a triangle?', '90', '180', '360', '270', '180', 'Easy', 'Maths'),
(57, 'What is the factorial of 5 (5!)?', '24', '60', '120', '100', '120', 'Medium', 'Maths'),
(58, 'Which trigonometric ratio represents Opposite/Hypotenuse?', 'Sin', 'Cos', 'Tan', 'Sec', 'Sin', 'Easy', 'Maths'),
(59, 'What is the formula for the area of a circle?', '2*Pi*r', 'Pi*d', 'Pi*r^2', '4*Pi*r^2', 'Pi*r^2', 'Easy', 'Maths'),
(60, 'If a triangle has sides 3, 4, and 5, what type of triangle is it?', 'Isosceles', 'Right-angled', 'Equilateral', 'Obtuse', 'Right-angled', 'Medium', 'Maths'),

-- ==================== ENGLISH (61-70) ====================
(61, 'What is the synonym for "Ubiquitous"?', 'Rare', 'Everywhere', 'Expensive', 'Dangerous', 'Everywhere', 'Hard', 'English'),
(62, 'Identify the correctly spelled word.', 'Accommodate', 'Acommodate', 'Accomodate', 'Acomodate', 'Accommodate', 'Medium', 'English'),
(63, 'What is the antonym of "Generous"?', 'Kind', 'Stingy', 'Happy', 'Brave', 'Stingy', 'Easy', 'English'),
(64, 'Choose the correct sentence:', 'He do not like apples.', 'He does not likes apples.', 'He does not like apples.', 'He do not likes apples.', 'He does not like apples.', 'Medium', 'English'),
(65, 'What part of speech is the word "quickly"?', 'Noun', 'Verb', 'Adjective', 'Adverb', 'Adverb', 'Easy', 'English'),
(66, 'What does the idiom "Break a leg" mean?', 'Get hurt', 'Good luck', 'Stop walking', 'Dance well', 'Good luck', 'Easy', 'English'),
(67, 'Select the plural form of "child".', 'Childs', 'Children', 'Childrens', 'Childes', 'Children', 'Easy', 'English'),
(68, 'What is a word that sounds the same as another but has a different meaning?', 'Synonym', 'Antonym', 'Homophone', 'Acronym', 'Homophone', 'Medium', 'English'),
(69, 'Fill in the blank: She has been living here ____ 2010.', 'for', 'since', 'from', 'in', 'since', 'Medium', 'English'),
(70, 'Which word is a preposition?', 'And', 'Beautiful', 'Under', 'Run', 'Under', 'Easy', 'English'),

-- ==================== WEB TECHNOLOGY (71-80) ====================
(71, 'What does HTML stand for?', 'Hyper Text Markup Language', 'Home Tool Markup Language', 'Hyperlinks and Text Markup Language', 'Hyper Tool Markup Language', 'Hyper Text Markup Language', 'Easy', 'Web Technology'),
(72, 'Which CSS property controls the text size?', 'font-style', 'text-size', 'font-size', 'text-style', 'font-size', 'Easy', 'Web Technology'),
(73, 'What does CSS stand for?', 'Colorful Style Sheets', 'Creative Style Sheets', 'Cascading Style Sheets', 'Computer Style Sheets', 'Cascading Style Sheets', 'Easy', 'Web Technology'),
(74, 'Which HTML tag is used to define an internal style sheet?', '<style>', '<css>', '<script>', '<design>', '<style>', 'Easy', 'Web Technology'),
(75, 'In JavaScript, how do you create a function?', 'function:myFunction()', 'function = myFunction()', 'function myFunction()', 'create myFunction()', 'function myFunction()', 'Medium', 'Web Technology'),
(76, 'Which protocol is used for secure communication over the internet?', 'HTTP', 'FTP', 'SMTP', 'HTTPS', 'HTTPS', 'Easy', 'Web Technology'),
(77, 'What is the correct HTML tag for inserting a line break?', '<break>', '<lb>', '<br>', '<newline>', '<br>', 'Easy', 'Web Technology'),
(78, 'Which status code indicates "Not Found"?', '200', '403', '404', '500', '404', 'Easy', 'Web Technology'),
(79, 'What does JSON stand for?', 'JavaScript Object Notation', 'Java Standard Output Network', 'JavaScript Oriented Node', 'Java Scripted Object Native', 'JavaScript Object Notation', 'Medium', 'Web Technology'),
(80, 'Which HTTP method is typically used to update data?', 'GET', 'POST', 'PUT', 'DELETE', 'PUT', 'Medium', 'Web Technology'),

-- ==================== SYSTEM DESIGN (81-90) ====================
(81, 'Which of the following distributes network traffic across multiple servers?', 'Database', 'Cache', 'Load Balancer', 'Firewall', 'Load Balancer', 'Medium', 'System Design'),
(82, 'In the CAP theorem, what does the "P" stand for?', 'Performance', 'Partition Tolerance', 'Processing', 'Persistence', 'Partition Tolerance', 'Hard', 'System Design'),
(83, 'What technique is used to scale a database horizontally?', 'Partitioning', 'Sharding', 'Replication', 'Indexing', 'Sharding', 'Hard', 'System Design'),
(84, 'Which cache eviction policy removes the oldest item first?', 'LRU', 'LFU', 'FIFO', 'LIFO', 'FIFO', 'Medium', 'System Design'),
(85, 'What is a common architectural pattern for building microservices?', 'Monolithic', 'MVC', 'API Gateway', 'Singleton', 'API Gateway', 'Medium', 'System Design'),
(86, 'Which mechanism ensures data durability in messaging systems like Kafka?', 'Caching', 'Replication', 'Sharding', 'Hashing', 'Replication', 'Hard', 'System Design'),
(87, 'What type of database is Redis?', 'Relational', 'Document', 'Graph', 'Key-Value', 'Key-Value', 'Medium', 'System Design'),
(88, 'Which term describes a system''s ability to handle increasing load by adding resources?', 'Reliability', 'Availability', 'Scalability', 'Maintainability', 'Scalability', 'Easy', 'System Design'),
(89, 'What is the process of hiding internal network structures behind a single IP address?', 'Load Balancing', 'NAT (Network Address Translation)', 'DNS Resolution', 'CDN Routing', 'NAT (Network Address Translation)', 'Hard', 'System Design'),
(90, 'Which tool is commonly used as a Content Delivery Network (CDN)?', 'PostgreSQL', 'Cloudflare', 'Docker', 'Kubernetes', 'Cloudflare', 'Medium', 'System Design'),

-- ==================== SYSTEM PROGRAMMING (91-100) ====================
(91, 'Which program translates assembly language to machine code?', 'Compiler', 'Interpreter', 'Assembler', 'Linker', 'Assembler', 'Medium', 'System Programming'),
(92, 'What is the main function of an Operating System?', 'Manage hardware resources', 'Compile code', 'Browse the internet', 'Edit text', 'Manage hardware resources', 'Easy', 'System Programming'),
(93, 'Which component binds object files together to create an executable?', 'Compiler', 'Assembler', 'Loader', 'Linker', 'Linker', 'Medium', 'System Programming'),
(94, 'What is the first program loaded into memory when a computer boots?', 'OS Kernel', 'Bootloader', 'Compiler', 'Shell', 'Bootloader', 'Medium', 'System Programming'),
(95, 'Which OS concept allows multiple processes to share a single CPU?', 'Paging', 'Multitasking', 'Virtual Memory', 'Thrashing', 'Multitasking', 'Easy', 'System Programming'),
(96, 'What handles interrupts generated by hardware devices?', 'Interrupt Service Routine', 'Scheduler', 'Compiler', 'Linker', 'Interrupt Service Routine', 'Hard', 'System Programming'),
(97, 'What is the primary purpose of Virtual Memory?', 'To increase RAM speed', 'To execute programs larger than physical RAM', 'To compress files', 'To prevent viruses', 'To execute programs larger than physical RAM', 'Medium', 'System Programming'),
(98, 'Which phase of a compiler deals with syntax analysis?', 'Lexical Analysis', 'Parsing', 'Code Generation', 'Optimization', 'Parsing', 'Hard', 'System Programming'),
(99, 'What translates high-level language into machine code line-by-line?', 'Compiler', 'Linker', 'Interpreter', 'Assembler', 'Interpreter', 'Medium', 'System Programming'),
(100, 'A process in an operating system is defined as:', 'A program in execution', 'A block of memory', 'A peripheral device', 'A compiler component', 'A program in execution', 'Easy', 'System Programming'),

-- ==================== MACHINE LEARNING (101-110) ====================
(101, 'Which algorithm is used for Classification problems?', 'Linear Regression', 'K-Means', 'Logistic Regression', 'Apriori', 'Logistic Regression', 'Medium', 'Machine Learning'),
(102, 'When a model performs well on training data but poorly on unseen data, it is called:', 'Underfitting', 'Overfitting', 'Optimization', 'Regularization', 'Overfitting', 'Hard', 'Machine Learning'),
(103, 'Which learning paradigm relies on labeled training data?', 'Unsupervised Learning', 'Supervised Learning', 'Reinforcement Learning', 'Deep Learning', 'Supervised Learning', 'Easy', 'Machine Learning'),
(104, 'What is K in the K-Means algorithm?', 'Number of features', 'Number of clusters', 'Learning rate', 'Number of iterations', 'Number of clusters', 'Medium', 'Machine Learning'),
(105, 'Which metric is best for evaluating an imbalanced classification model?', 'Accuracy', 'Precision and Recall', 'Mean Squared Error', 'R-squared', 'Precision and Recall', 'Hard', 'Machine Learning'),
(106, 'What technique prevents overfitting by adding a penalty to the loss function?', 'Normalization', 'Regularization', 'Gradient Descent', 'Backpropagation', 'Regularization', 'Hard', 'Machine Learning'),
(107, 'Which of the following is an ensemble learning method?', 'Decision Tree', 'Random Forest', 'Linear Regression', 'SVM', 'Random Forest', 'Medium', 'Machine Learning'),
(108, 'What is the goal of linear regression?', 'Classify data into groups', 'Find associations', 'Predict a continuous value', 'Cluster data', 'Predict a continuous value', 'Easy', 'Machine Learning'),
(109, 'Which activation function outputs a value between 0 and 1?', 'ReLU', 'Tanh', 'Sigmoid', 'Linear', 'Sigmoid', 'Medium', 'Machine Learning'),
(110, 'In a neural network, what updates the weights based on the error?', 'Forward propagation', 'Activation function', 'Backpropagation', 'Pooling', 'Backpropagation', 'Hard', 'Machine Learning'),

-- ==================== DATA SCIENCE (111-120) ====================
(111, 'Which Python library is primarily used for data manipulation and analysis?', 'TensorFlow', 'Keras', 'Pandas', 'PyTorch', 'Pandas', 'Easy', 'Data Science'),
(112, 'What does the term "Outlier" mean in a dataset?', 'A common value', 'An extreme value', 'The average value', 'The median value', 'An extreme value', 'Medium', 'Data Science'),
(113, 'Which visualization tool is commonly used in Python?', 'Matplotlib', 'Numpy', 'Scipy', 'Scikit-learn', 'Matplotlib', 'Easy', 'Data Science'),
(114, 'What process involves filling in missing values in a dataset?', 'Normalization', 'Imputation', 'Feature Scaling', 'Encoding', 'Imputation', 'Medium', 'Data Science'),
(115, 'What is the middle value of a sorted dataset called?', 'Mean', 'Mode', 'Variance', 'Median', 'Median', 'Easy', 'Data Science'),
(116, 'Which technique reduces the number of features while retaining variance?', 'PCA (Principal Component Analysis)', 'Linear Regression', 'K-Means', 'Decision Trees', 'PCA (Principal Component Analysis)', 'Hard', 'Data Science'),
(117, 'What is the standard deviation a measure of?', 'Central tendency', 'Data distribution spread', 'Correlation', 'Accuracy', 'Data distribution spread', 'Medium', 'Data Science'),
(118, 'Which SQL command is used to combine rows from two or more tables?', 'MERGE', 'APPEND', 'JOIN', 'CONCAT', 'JOIN', 'Easy', 'Data Science'),
(119, 'What is data normalization?', 'Removing all numeric values', 'Scaling features to a standard range', 'Deleting missing rows', 'Converting text to images', 'Scaling features to a standard range', 'Medium', 'Data Science'),
(120, 'Which phase of the data science lifecycle involves cleaning raw data?', 'Deployment', 'Data Preprocessing', 'Model Building', 'Evaluation', 'Data Preprocessing', 'Easy', 'Data Science'),

-- ==================== ARTIFICIAL INTELLIGENCE (121-130) ====================
(121, 'Who is known as the father of Artificial Intelligence?', 'Alan Turing', 'John McCarthy', 'Elon Musk', 'Geoffrey Hinton', 'John McCarthy', 'Easy', 'Artificial Intelligence'),
(122, 'Which test determines if a computer can think like a human?', 'Turing Test', 'Babbage Test', 'Alpha Test', 'Cognitive Test', 'Turing Test', 'Medium', 'Artificial Intelligence'),
(123, 'Which AI subfield deals with computers understanding human language?', 'Computer Vision', 'Robotics', 'NLP (Natural Language Processing)', 'Expert Systems', 'NLP (Natural Language Processing)', 'Easy', 'Artificial Intelligence'),
(124, 'What type of AI is focused on performing a single, specific task?', 'Strong AI', 'General AI', 'Super AI', 'Narrow AI', 'Narrow AI', 'Medium', 'Artificial Intelligence'),
(125, 'Which algorithm is widely used for chess and board games in AI?', 'Linear Regression', 'Minimax', 'K-Means', 'Apriori', 'Minimax', 'Hard', 'Artificial Intelligence'),
(126, 'What does AGI stand for?', 'Automated Global Intelligence', 'Artificial General Intelligence', 'Applied Game Intelligence', 'Artificial Generative Interface', 'Artificial General Intelligence', 'Easy', 'Artificial Intelligence'),
(127, 'Which concept refers to AI programs generating new images, text, or music?', 'Predictive AI', 'Generative AI', 'Expert Systems', 'Robotics', 'Generative AI', 'Easy', 'Artificial Intelligence'),
(128, 'What is an Expert System?', 'A hardware device', 'A program mimicking human expert decision-making', 'A cloud server', 'A database', 'A program mimicking human expert decision-making', 'Medium', 'Artificial Intelligence'),
(129, 'Which search algorithm uses a heuristic to find the shortest path?', 'Depth-First Search', 'A* Search', 'Breadth-First Search', 'Binary Search', 'A* Search', 'Hard', 'Artificial Intelligence'),
(130, 'In reinforcement learning, what is given to the agent for a good action?', 'Penalty', 'Weight', 'Reward', 'Bias', 'Reward', 'Medium', 'Artificial Intelligence');

-- 4. VERY IMPORTANT: Tell Java to start at ID 200 for any new questions added through the website
UPDATE question_seq SET next_val = 200;

-- 5. Turn safe updates back on to keep your database protected
SET SQL_SAFE_UPDATES = 1;


