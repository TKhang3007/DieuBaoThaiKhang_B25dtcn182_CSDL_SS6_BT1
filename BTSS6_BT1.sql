create database ss6_bt1;
use ss6_bt1;

create table bookings (
    booking_id int auto_increment primary key,
    city varchar(100),
    total_price decimal(15,2),
    status varchar(50)
);

insert into bookings (city, total_price, status)
values
('da nang', 2000000, 'completed'),
('da nang', 3000000, 'completed'),
('nha trang', 1500000, 'completed'),
('nha trang', 1500000, 'pending'),
('ha noi', 0, 'completed'),
('ha noi', 500000, 'completed');


-- cau lenh bi loi:
SELECT city, SUM(total_price) AS revenue
FROM bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;
/* Loi xay ra vi su dung ham tong hop SUM(total_price) trong menh de WHERE, trong khi theo thu tu thuc thi, WHERE duoc xu ly truoc GROUP BY.
Tai thoi diem nay, gia tri tong chua duoc tinh nen Database Engine khong the hieu va thuc thi, dan den loi.
Dieu kien lien quan den ham tong hop phai duoc dat trong menh de HAVING*/

-- Sua lai
select 
    city,
    sum(total_price) as revenue
from bookings
where status = 'completed'
group by city
having sum(total_price) > 0;