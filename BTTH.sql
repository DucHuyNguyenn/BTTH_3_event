use BOOK_WORM;

create table authors(
	id int primary key auto_increment,
	full_name_author varchar(255) not null,
	birth_year date not null,
    nationality varchar(50) not null 
);

create table books(
	book_id int primary key auto_increment,
    book_name varchar(255) not null unique,
	id_author int,
    price decimal(18,2) not null check(price > 0) default 0,
    publish_year year default (year(curdate())),
    foreign key (id_author) references authors(id)
);
create table customers(
	id int primary key auto_increment,
    full_name varchar(255) not null,
    email varchar(255) not null unique,
	phone varchar(12) not null unique,
    registration_date timestamp default current_timestamp
);
INSERT INTO authors (full_name_author, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', '1955-05-07', 'Việt Nam'),
('Agatha Christie', '1890-09-15', 'Anh'),
('Dale Carnegie', '1888-11-24', 'Mỹ');

INSERT INTO books (book_name, id_author, price, publish_year) VALUES
('Mắt Biếc', 1, 85000, 1990),
('Cho Tôi Xin Một Vé Đi Tuổi Thơ', 1, 90000, 2008),
('Kính Vạn Hoa', 1, 120000, 1995),

('Án Mạng Trên Chuyến Tàu Tốc Hành Phương Đông', 2, 150000, 1934),
('Vụ Án Bí Ẩn Ở Styles', 2, 130000, 1920),

('Đắc Nhân Tâm', 3, 110000, 1936),
('Quẳng Gánh Lo Đi Và Vui Sống', 3, 100000, 1948),
('Cách Để Ngừng Lo Lắng', 3, 95000, 1944);

INSERT INTO customers (full_name, email, phone) VALUES
('Nguyễn Văn A', 'a@gmail.com', '0900000001'),
('Trần Thị B', 'b@gmail.com', '0900000002'),
('Lê Văn C', 'c@gmail.com', '0900000003'),
('Phạm Thị D', 'd@gmail.com', '0900000004'),
('Hoàng Văn E', 'e@gmail.com', '0900000005');

-- Cố tình insert email đã tồn tại (a@gmail.com)
INSERT INTO customers (full_name, email, phone) VALUES
('Test User', 'a@gmail.com', '0900000099');
--  Lỗi xảy ra:
-- Duplicate entry 'a@gmail.com' for key 'customers.email'

--  Nguyên nhân:
-- Cột email được khai báo UNIQUE:
-- email varchar(255) not null unique
-- => Không cho phép 2 dòng có cùng email

-- ️ Hệ quả:
-- Database từ chối INSERT để đảm bảo tính toàn vẹn dữ liệu
-- (tránh 2 khách hàng dùng chung email)

--  Cách xử lý:
-- 1. Dùng email khác
-- 2. Hoặc kiểm tra trước khi insert:
--    SELECT * FROM customers WHERE email = 'a@gmail.com';
-- 3. Hoặc dùng INSERT IGNORE / ON DUPLICATE KEY UPDATE (nâng cao)
-- Tao CSDL

SELECT * FROM books 
WHERE category = 'Trinh thám' AND price < 100000;

-- Tìm kiếm những khách hàng dùng email của google
SELECT * FROM customers 
WHERE email LIKE '%gmail%';

-- Lấy ra top 5 cuốn sách có giá cao nhất 
SELECT * FROM books
ORDER BY price DESC
LIMIT 5;

-- Cập nhật giá cho những cuốn sách xuất bản trước năm 2020 để giảm 10% cho tất cả các cuốn sách đó
UPDATE books 
SET price = price * 0.9
WHERE publish_year < '2020-01-01 00:00:00' AND id >= 1;