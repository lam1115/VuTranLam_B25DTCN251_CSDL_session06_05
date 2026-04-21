create database Dead_Inventory;
use Dead_Inventory;

create table Rooms (
	room_id int primary key
);

create table Bookings (
	booking_id int primary key,
    room_id int,
    total_price decimal(12,2),
    foreign key (room_id) references Rooms(room_id)
);

insert into Rooms values
(1), (2), (3), (4), (5);

insert into Bookings (booking_id, room_id, total_price) values
(101, 1, 2000000),
(102, 2, 1500000),
(103, 3, 3000000),
(104, 1, 1800000),
(105, 5, 2500000),
(106, null, 1000000),  
(107, 3, 2700000),
(108, 2, 1600000);

-- NOT IN + NULL: Gỉa sử WHERE room_id NOT IN (1, 2, 3, NULL, ...).
-- Về toán học: room_id NOT IN (1, 2, 3) => room_id <> 1, room_id <> 2, room_id <> 3 => TRUE.
-- Nhưng room_id NOT IN (NULL) => room_id <> NULL => UNKNOWN.
-- Mà trong SQL TRUE AND TRUE AND UNKNOWN => UNKNOWN. WHERE chỉ giữ lại TRUE => loại bỏ hết dữ liệu.

select r.room_id
from Rooms r
left join Bookings b ON b.room_id = r.room_id
where b.room_id is null;