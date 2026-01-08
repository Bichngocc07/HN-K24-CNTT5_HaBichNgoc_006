      -- KIỂM TRA HACKATHON
-- NHẬP MÔN CSDL MYSQL - Đề 006
-- Tạo CSDL và các bảng
DROP DATABASE if exists hackathon;
create database hackathon;
DROP TABLE IF EXISTS creator;
DROP TABLE IF EXISTS studio;
DROP TABLE IF EXISTS LiveSession;
DROP TABLE IF EXISTS Payment;

-- Bảng : Creator
CREATE TABLE creator (
	creator_id VARCHAR(5) Primary Key ,
    creator_name VARCHAR(100) ,
    creator_email VARCHAR(100) NOT NULL UNIQUE ,
    creator_phone VARCHAR(15) NOT NULL UNIQUE ,
    creator_platform VARCHAR(50) NOT NULL
);
CREATE TABLE Studio (
	studio_id VARCHAR(5) Primary Key ,
    studio_name VARCHAR(100) ,
    studio_location VARCHAR(100) ,
    hourly_price DECIMAL (10,2) ,
    studio_status VARCHAR(50)
);
CREATE TABLE LiveSession (
	session_id INT  Primary Key AUTO_INCREMENT ,
    creator_id VARCHAR(5) ,
    studio_id VARCHAR(5) ,
    session_date DATE ,
    duration_hours INT ,
    FOREIGN KEY (creator_id) REFERENCES creator(creator_id) ,
    FOREIGN KEY (Studio_id) REFERENCES studio(studio_id)
);
CREATE TABLE Payment (
	payment_id INT  Primary Key AUTO_INCREMENT ,
    session_id INT ,
    payment_method VARCHAR(50) ,
    payment_amount DECIMAL(10,2) ,
    payment_date DATE ,
    FOREIGN KEY (session_id) REFERENCES session(session_id)
);
INSERT INTO creator (creator_id, creator_name, creator_email, creator_phone, creator_platform) VALUES
('CR01', 'Nguyen Van A', 'a@live.com', '0901111111', 'Tiktok'),
('CR02', 'Tran Thi B', 'b@live.com', '0902222222', 'Youtube'),
('CR03', 'Le Minh C', 'c@live.com', '0903333333', 'Facebook'),
('CR04', 'Pham Thi D', 'd@live.com', '0904444444', 'Tiktok'),
('CR05', 'Vu Hoang E', 'e@live.com', '0905555555', 'Shopee live');
INSERT INTO studio (studio_id, studio_name, studio_location, hourly_price, studio_status) VALUES
('ST01', 'Studio A', 'Ha Noi', '20.00', 'Available'),
('ST02', 'Studio B', 'HCM', '25.00', 'Available'),
('ST03', 'Studio C', 'Danang', '30.00', 'Booked'),
('ST04', 'Studio D', 'Ha Noi', '22.00', 'Available'),
('ST05', 'Studio E', 'Can Tho', '18.00', 'Maintenance');
INSERT INTO LiveSession (session_id, creator_id, studio_id, session_date, duration_hours) VALUES
('1', 'CR01', 'ST01', '2025-05-01', '3'),
('2', 'CR02', 'ST02', '2025-05-02', '4'),
('3', 'CR03', 'ST03', '2025-05-03', '2'),
('4', 'CR04', 'ST04', '2025-05-04', '5'),
('5', 'CRO5', 'ST02', '2025-05-05', '1');
INSERT INTO payment (payment_id, session_id, payment_method,payment_amount, payment_date) VALUES
(1, 1, 'Cash', '60.00', '2025-05-01'),
(2, 2, 'Credit Card', '100.00', '2025-05-02'),
(3, 3, 'Bank Transfer', '60.00', '2025-05-03'),
(4, 4, 'Credit Card', '110.00', '2025-05-04'),
(5, 5, 'Cash', '24.00', '2025-05-05');

-- Cập nhật creator_platform của creator CR03 thành "YouTube"
UPDATE creator_platform
SET creator = 'CR03'
WHERE creator_platform = 'YouTube';
-- Do studio ST05 hoạt động trở lại, cập nhật studio_status = 'Available' và giảm hourly_price 10%.
-- Xóa các payment có payment_method = 'Cash' và payment_date trước ngày 2025-05-03. 

-- PHẦN 2: Truy vấn dữ liệu cơ bản
-- Liệt kê studio có studio_status = 'Available' và hourly_price > 20. 
select studio_status, hourly_price FROM rooms where price_per_day >20;
-- Lấy thông tin creator (creator_name, creator_phone) có nền tảng là TikTok.
select creator (creator_name, creator_phone),
-- Hiển thị danh sách studio gồm studio_id, studio_name, hourly_price sắp xếp theo giá thuê  giảm dần;
select studio_id, studio_name, hourly_price FROM rooms order by price_per_day ASC;
-- Lấy 3 payment đầu tiên có payment_method = 'Credit Card'
-- Hiển thị danh sách creator gồm creator_id, creator_name bỏ qua 2 bản ghi đầu và lấy 2 bản ghi tiếp theo.
select creator_id, creator_name
-- PHẦN 3: Truy vấn dữ liệu nâng cao
-- Hiển thị danh sách livestream gồm: session_id, creator_name, studio_name, duration_hours, payment_amount.
select session_id, creator_name, studio_name, duration_hours, payment_amount
from session_id creator, studio, duration, payment
-- Liệt kê tất cả studio và số lần được sử dụng (kể cả studio chưa từng được thuê).
-- Tính tổng doanh thu theo từng payment_method
-- Thống kê số session của mỗi creator chỉ hiển thị creator có từ 2 session trở lên.
-- Lấy studio có hourly_price cao hơn mức trung bình của tất cả studio.
-- Hiển thị creator_name, creator_email của những creator đã từng livestream tại Studio B.
-- Hiển thị báo cáo tổng hợp gồm: session_id, creator_name, studio_name, payment_method, payment_amount
