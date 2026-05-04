-- Tạo database
CREATE DATABASE Movie;
USE Movie;
SET SQL_SAFE_UPDATES=0; 
-- 1. Bảng Members
CREATE TABLE Movies (
   movie_id VARCHAR(5) PRIMARY KEY NOT NULL,
   title VARCHAR(150) NOT NULL UNIQUE,
   genre VARCHAR(50) NOT NULL,
   duration INT NOT NULL CHECK (duration > 0), 
   ticket_price DECIMAL(10,2) NOT NULL,
   status VARCHAR(20) NOT NULL DEFAULT 'Coming Soon',
   release_year INT
);
-- 2. Bang Customer
CREATE TABLE Customers (
   customer_id VARCHAR(5) PRIMARY KEY NOT NULL,
   full_name VARCHAR(100) NOT NULL,
   email VARCHAR(100) NOT NULL UNIQUE,
   phone VARCHAR(15) NOT NULL,
   customer_type VARCHAR(50) NOT NULL
);
 -- 3. Bang Bookings ( dat ve )
 CREATE TABLE Bookings (
   booking_id INT PRIMARY KEY AUTO_INCREMENT,
   movie_id VARCHAR(5) NOT NULL,
   customer_id VARCHAR(5) NOT NULL,
   booking_date DATE NOT NULL,
   seat_number VARCHAR(10),
   FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
   FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
-- 3. Bảng Payments
CREATE TABLE Payments (
   payment_id INT PRIMARY KEY AUTO_INCREMENT,
   booking_id INT NOT NULL,
   amount DECIMAL(10,2) NOT NULL,
   payment_method VARCHAR(50) NOT NULL,
   FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);
-- Insert Movies
INSERT INTO Movies VALUES
('V01', 'Lật Mặt 7', 'Gia đình', 138, 100000.00, 'Showing', 2024),
('V02', 'Dune 2', 'Hành động', 166, 120000.00, 'Ended', 2024),
('V03', 'Conan 27', 'Hoạt hình', 110, 90000.00, 'Showing', 2024),
('V04', 'Mai', 'Tâm lý', 131, 100000.00, 'Ended', 2024),
('V05', 'Joker 2', 'Tâm lý', 138, 150000.00, 'Showing', 2024);

-- Insert Customers
INSERT INTO Customers VALUES
('C01', 'Phạm Minh Tuấn', 'tuan.pm@gmail.com', '0912223344', 'VIP'),
('C02', 'Nguyễn Thu Thủy', 'thuy.nt@gmail.com', '0987778899', 'Standard'),
('C03', 'Trần Trung Kiên', 'kien.tt@gmail.com', '0944556677', 'Student'),
('C04', 'Hoàng Bảo Yến', 'yen.hb@gmail.com', '0966112233', 'Standard'),
('C05', 'Ngô Quang Huy', 'huy.nq@gmail.com', '0977889900', 'VIP');
-- Insert Bookings (có ID)
INSERT INTO Bookings (booking_id, movie_id, customer_id, booking_date, seat_number) VALUES
(1, 'V01', 'C01', '2025-11-10', 'A12'),
(2, 'V03', 'C03', '2025-11-12', 'B05'),
(3, 'V05', 'C05', '2025-11-15', 'F01'),
(4, 'V01', 'C02', '2025-12-01', 'A13'),
(5, 'V03', 'C01', '2025-12-05', 'C10'),
(6, 'V05', 'C04', '2025-12-10', 'G08');

-- Insert Payments
INSERT INTO Payments (payment_id, booking_id, amount, payment_method) VALUES
(1, 1, 100000.00, 'Ví điện tử'),
(2, 2, 90000.00, 'Tiền mặt'),
(3, 3, 150000.00, 'Thẻ');

-- UPDATE / DELETE
-- 1. Cập nhật loại khách C02 thành VIP
UPDATE Customers
SET customer_type = 'VIP'
WHERE customer_id = 'C02';

-- 2. Giảm 5% giá vé thể loại Tâm lý
UPDATE Movies
SET ticket_price = ticket_price * 0.95
WHERE genre = 'Tâm lý';

-- 3. Xóa thanh toán < 100000
DELETE FROM Payments
WHERE amount < 100000;

-- 4. Cập nhật phim trước 2024 -> Ended
UPDATE Movies
SET status = 'Ended'
WHERE release_year < 2024;

-- 5. Cập nhật seat_number = 'S00' (nếu NULL)
UPDATE Bookings
SET seat_number = 'S00'
WHERE customer_id = 'C01'
AND MONTH(booking_date) = 11
AND YEAR(booking_date) = 2025
AND seat_number IS NULL;

-- 1. Phim giá từ 80k đến 120k
SELECT * FROM Movies
WHERE ticket_price BETWEEN 80000 AND 120000;

-- 2. Khách họ Nguyễn
SELECT full_name, email
FROM Customers
WHERE full_name LIKE 'Nguyễn%';

-- 3. title, genre sắp xếp duration giảm
SELECT title, genre
FROM Movies
ORDER BY duration DESC;

-- 4. 3 phim mới nhất
SELECT *
FROM Movies
ORDER BY release_year DESC
LIMIT 3;

-- 5. Đặt vé tháng 11/2025
SELECT *
FROM Bookings
WHERE MONTH(booking_date) = 11 AND YEAR(booking_date) = 2025;

-- 6. Tên bắt đầu L hoặc kết thúc i
SELECT *
FROM Movies
WHERE title LIKE 'L%' OR title LIKE '%i';

-- 7. Đặt vé từ 01/11 đến 15/12
SELECT *
FROM Bookings
WHERE booking_date BETWEEN '2025-11-01' AND '2025-12-15';

-- 8. Khách hàng A-Z
SELECT *
FROM Customers
ORDER BY full_name ASC;

-- Nâng cao 
-- Hiển thị thông tin đặt vé của khách hàng loại VIP 
-- 1. Booking của khách VIP
SELECT b . *, c.full_name
FROM Bookings b
JOIN Customers c ON b.customer_id = c.customer_id
WHERE c.customer_type = 'VIP';
-- Liệt kê khách hàng và tổng số ần đặt vé (hiển thị người chưa đặt)
-- Tìm các bộ phim chưa từng được đặt vé 
-- Tính tổng số tiền mỗi khách hàng đã thanh toán 
-- Hiển thị tên khách hàng đã đặt trên 2 bộ phim khác nhau
-- Tìm khách đã đặt phim có giá vé cao nhất 
-- Liệt kê phim "Hành động" đã đặt được ít nhất 1 vé 