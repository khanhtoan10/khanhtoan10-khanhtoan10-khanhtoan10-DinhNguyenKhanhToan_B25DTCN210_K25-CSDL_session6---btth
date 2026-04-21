CREATE DATABASE IF NOT EXISTS btth;
USE btth;

CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255)
);

CREATE TABLE Hotels (
    hotel_id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_name VARCHAR(255),
    star_rating INT -- Ví dụ: 3, 4, 5
);
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    total_price DECIMAL(15, 2),
    status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

INSERT INTO Users (full_name) VALUES ('Khánh Toàn'), ('Minh Đức');

INSERT INTO Hotels (hotel_name, star_rating) VALUES 
('Lotte Hanoi', 5), 
('InterContinental', 5), 
('Novotel', 4);

INSERT INTO Bookings (user_id, hotel_id, total_price, status) VALUES
(1, 1, 30000000, 'COMPLETED'),
(1, 2, 25000000, 'COMPLETED'), 
(1, 3, 10000000, 'COMPLETED'),
(1, 1, -2000000, 'COMPLETED'), 
(2, 1, 60000000, 'CANCELLED');

SELECT 
    u.full_name AS 'Tên Khách Hàng',
    h.star_rating AS 'Hạng Khách Sạn',
    SUM(b.total_price) AS 'Tổng Chi Tiêu'
FROM 
    Users u
JOIN 
    Bookings b ON u.user_id = b.user_id
JOIN 
    Hotels h ON b.hotel_id = h.hotel_id
WHERE 
    b.status = 'COMPLETED'
    AND b.total_price > 0
GROUP BY 
    u.user_id,
    u.full_name, 
    h.star_rating
HAVING 
    SUM(b.total_price) > 50000000
ORDER BY 
    h.star_rating DESC,
    SUM(b.total_price) DESC;