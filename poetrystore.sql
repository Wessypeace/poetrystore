-- 1. Create the database
CREATE DATABASE IF NOT EXISTS PoetryStoreDB;
USE PoetryStoreDB;

-- 2. Users table
-- Each user can upload poems and place orders
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    join_date DATE NOT NULL
);

-- 3. Poems table
-- One user (author) can have many poems (1-to-Many: Users → Poems)
CREATE TABLE Poems (
    poem_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    content TEXT NOT NULL,
    price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    author_id INT NOT NULL,
    upload_date DATE NOT NULL,
    FOREIGN KEY (author_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

-- 4. Categories table
-- A category groups poems (e.g., Love, Nature, etc.)
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL
);

-- 5. PoemCategories table
-- Many-to-Many: Poems ↔ Categories
CREATE TABLE PoemCategories (
    poem_id INT NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (poem_id, category_id),
    FOREIGN KEY (poem_id) REFERENCES Poems(poem_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id) ON DELETE CASCADE
);

-- 6. Orders table
-- One user can place many orders (1-to-Many: Users → Orders)
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    status ENUM('Pending', 'Completed', 'Cancelled') NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

-- 7. OrderItems table
-- One order can contain many poems (1-to-Many: Orders → OrderItems)
-- One poem can appear in many order items (1-to-Many: Poems → OrderItems)
CREATE TABLE OrderItems (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    poem_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (poem_id) REFERENCES Poems(poem_id) ON DELETE CASCADE
);
