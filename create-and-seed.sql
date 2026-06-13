-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================

CREATE DATABASE restaurant_db;

-- ============================================================
-- Step 2: Create the table
-- ============================================================

CREATE TABLE IF NOT EXISTS menu_items (
    item_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    cuisine VARCHAR(100),
    price DECIMAL(5, 2) NOT NULL,
    vegetarian BOOLEAN DEFAULT FALSE,
    calories INT,
    available BOOLEAN DEFAULT TRUE,
    UNIQUE (name)
);

-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================

INSERT INTO menu_items (name, cuisine, price, vegetarian, calories) VALUES
('Margherita Pizza', 'Italian', 12.99, TRUE, 800),
('Spaghetti Carbonara', 'Italian', 14.99, FALSE, 950),
('Vegetable Stir Fry', 'Chinese', 10.99, TRUE, 600),
('Kung Pao Chicken', 'Chinese', 13.99, FALSE, 850),
('Tacos al Pastor', 'Mexican', 9.99, FALSE, 700),
('Veggie Burrito', 'Mexican', 11.99, TRUE, 650),
('Caesar Salad', 'American', 8.99, TRUE, 400),
('Grilled Salmon', 'American', 16.99, FALSE, 900);