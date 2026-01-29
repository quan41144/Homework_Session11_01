create database Homework_session11_01;
create table flights(
	flight_id serial primary key,
	flight_name varchar(100),
	available_seats int
);
create table bookings(
	booking_id serial primary key,
	flight_id int references flights(flight_id),
	customer_name varchar(100)
);
insert into flights(flight_name, available_seats) values
('VN123', 3),
('VN456', 2);
-- Tạo Transaction đặt vé thành công
begin;
update flights set available_seats = available_seats - 1 where flight_name = 'VN123';
insert into bookings(flight_id, customer_name) values
(1, 'Nguyen Duc Hong Quan');
commit;
select * from flights;
select * from bookings;
-- Mô phỏng lỗi và Rollback
begin;
update flights set available_seats = available_seats - 1 where flight_name = 'VN123';
-- Thực hiện lại các bước trên nhưng nhập sai flight_id trong bảng bookings
insert into bookings(flight_id, customer_name) values
(10, 'Nguyen Duc Hong Quan');
-- Gọi ROLLBACK;
rollback;
select * from flights;
select * from bookings;