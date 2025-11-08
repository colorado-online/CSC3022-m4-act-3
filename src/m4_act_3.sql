-- Filename: m4_act_3.sql
-- Author: Colorado Online
-- Student Name: [Enter your full name here]

CREATE DATABASE m4act3db;

USE m4act3db

DROP TABLE IF EXISTS reservations;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id VARCHAR(25) NOT NULL PRIMARY KEY,
    name VARCHAR(50),
    about VARCHAR(250),
    passwd LONGBLOB
);

-- password is 'easy123'
INSERT INTO users (id, name, about, passwd)
VALUES 
('user001', 'Alice Johnson', 'Foodie and travel blogger based in Denver.', '$2b$12$zk5HLjXV2RuFLlaTmtxrnOIoLI1SrADSh7./XFZvfX37mlT8I28Ea');

-- password is 'easy456'
INSERT INTO users (id, name, about, passwd)
VALUES 
('user002', 'Bob Martinez', 'Chef and restaurant critic from Austin.', '$2b$12$l.ub8Qldx.mLTKPB7V.GFehOj27DLBtrOM3zIIQEHJg6hTxSgr3Ta');

-- password is 'easy789'
INSERT INTO users (id, name, about, passwd)
VALUES 
('user003', 'Charlie Kim', 'Tech enthusiast who loves exploring new cuisines.', '$2b$12$zk3kDc8u8k9v2Vf7RERgTesWBl9z5hzqtS0YlbaZqS3GUQOu9pnN.');

CREATE TABLE reservations (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(2) NOT NULL,
    reservation_date DATETIME NOT NULL,
    user_id VARCHAR(25) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO reservations (restaurant_name, city, state, reservation_date, user_id)
VALUES ('The Rustic Spoon', 'Denver', 'CO', '2025-11-15 19:00:00', 'user001');

INSERT INTO reservations (restaurant_name, city, state, reservation_date, user_id)
VALUES ('Ocean Breeze Grill', 'Miami', 'FL', '2025-12-02 18:30:00', 'user001');

INSERT INTO reservations (restaurant_name, city, state, reservation_date, user_id)
VALUES ('Mountain View Diner', 'Boise', 'ID', '2026-01-10 20:00:00', 'user001');

INSERT INTO reservations (restaurant_name, city, state, reservation_date, user_id)
VALUES ('Sunset Tapas Bar', 'San Diego', 'CA', '2025-11-20 18:45:00', 'user002');

INSERT INTO reservations (restaurant_name, city, state, reservation_date, user_id)
VALUES ('Maple Street Bistro', 'Portland', 'OR', '2025-12-05 19:30:00', 'user002');

INSERT INTO reservations (restaurant_name, city, state, reservation_date, user_id)
VALUES ('Sunset Tapas Bar', 'San Diego', 'CA', '2025-11-20 18:45:00', 'user002');

INSERT INTO reservations (restaurant_name, city, state, reservation_date, user_id)
VALUES ('Maple Street Bistro', 'Portland', 'OR', '2025-12-05 19:30:00', 'user002');
