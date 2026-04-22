-- Yêu cầu :
-- cần xuất ra 3 cột :
	-- Tên khóa học (title)
	-- Giá của khóa học đó (price)
	-- Mức chênh lệch (Price_Difference)

-- Giải pháp kiến trúc: Giải thích tác dụng của việc đặt một Scalar Subquery (Truy vấn lồng đơn trị) ngay bên trong mệnh đề SELECT. 
-- Tại sao nó giải quyết được bài toán vừa xem chi tiết, vừa xem tổng quan này?
-- tại vì khi đặt ở select nó sẽ tạo ra một cột mới chưa hết đc các bản ghi đã đc tính toán lúc này việc sử dụng ở select đã giải quyết đc 
-- vấn đề hiển thị và về mặt hiệu năng nó cx nhanh hơn tại vì ngầm bên trong nó đã tính toasnn hết rồi sau đó mới chỉ việc hiển thị ra thôi
-- còn dùng Correlated Subquery sẽ gặp phải việc lặp đi lặp lại nhiều lần và ngốn ram rất nhiều 

-- code 
CREATE TABLE Coursess (
    id INT PRIMARY KEY,
    title VARCHAR(255),
    price DECIMAL(10, 2)
);

INSERT INTO Coursess (id, title, price) VALUES 
(1, 'Lập trình C', 400000),
(2, 'Cơ sở dữ liệu', 600000),
(3, 'Mạng máy tính', 300000),
(4, 'Bảo mật hệ thống', 700000);


select title, 
	price,
    (select avg(price) from Coursess ) as Average_Price,
    price - (select avg(price) from Coursess ) as Price_Difference
from Coursess
    
    
    
