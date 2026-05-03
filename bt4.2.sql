create table movies(
	id int primary key auto_increment,
    title varchar(255) not null,
    duration_minutes int not null,
    age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    max_seats INT NOT NULL,
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'maintenance'))
);

CREATE TABLE showtimes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL CHECK (ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
);

CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id) ON DELETE CASCADE
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Aquamen', 150, 13),
('Minions', 94, 0),
('Kingkong & Gorilla', 120, 18),
('Phí Phông', 166, 16);

INSERT INTO rooms (name, max_seats, status) VALUES
('Phòng 1 - IMAX', 200, 'active'),
('Phòng 2 - 3D', 150, 'active'),
('Phòng 3 - Standard', 100, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-01 09:00:00', 120000),
(2, 2, '2026-05-01 10:00:00', 90000),
(3, 1, '2026-05-01 14:00:00', 150000),
(4, 2, '2026-05-01 15:30:00', 130000),
(1, 1, '2026-05-01 19:00:00', 150000);

INSERT INTO bookings (showtime_id, customer_name, phone, booking_date) VALUES
(1, 'Lê Thanh Hải - n25dtcn015', '0901234567', '2026-05-01 07:00:00'),
(1, 'Nguyễn Quốc Thắng', '0912345678', '2026-05-01 08:10:00'),
(2, 'Lâm Nhựt Hải Đăng', '0923456789', '2026-05-01 08:15:00'),
(2, 'Nguyễn Khắc Duy', '0934567890', '2026-05-01 08:20:00'),
(3, 'Hoàng Minh Nghĩa', '0945678901', '2026-05-01 08:30:00'),
(3, 'Lương Hoàng Huy', '0956789012', '2026-05-01 08:40:00'),
(4, 'Phạm Việt Thành', '0967890123', '2026-05-01 09:00:00'),
(4, 'Trần Duy', '0978901234', '2026-05-01 09:20:00'),
(5, 'Bùi Minh Hiếu', '0989012345', '2026-05-01 09:40:00'),
(5, 'Văn Lê Minh Hiếu', '0990123456', '2026-05-01 10:00:00');

update rooms
set status= 'maintenance'
where id = 1;

update showtimes
set room_id = 2
where id=1;

delete from bookings
Where phone ='0987654321';

delete from showtimes
where movies_id = 3;

delete from booking
where showtime_id IN (SELECT id FROM showtimes WHERE movie_id = 3);

select *
from movies
Where duration_minutes between 90 and 120;

select *
from bookings
where movie_id = 2
ORDER BY booking_date DESC;

SELECT * 
FROM movies 
WHERE age_restriction = 18 OR duration_minutes > 150;

SELECT * 
FROM showtimes 
WHERE ticket_price > 100000 
AND MONTH(show_time) = MONTH(CURRENT_DATE())
AND YEAR(show_time) = YEAR(CURRENT_DATE());