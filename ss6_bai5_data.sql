create database if not exists b5ss6;
use b5ss6;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT,
    status VARCHAR(20)
);

INSERT INTO Rooms VALUES
(1,'Standard'),
(2,'Deluxe'),
(3,'Suite'),
(4,'VIP'),
(5,'Presidential');

INSERT INTO Bookings (room_id, status) VALUES
(1,'COMPLETED'),
(1,'COMPLETED'),
(2,'CANCELLED'),
(3,'COMPLETED'),
(NULL,'COMPLETED');  

SELECT r.room_id
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;