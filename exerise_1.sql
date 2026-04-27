
CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY, 
    full_name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);


CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,

    price DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,

    FOREIGN KEY (author_id) REFERENCES authors(id)
);


CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,

    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
   
    registration_date DATETIME DEFAULT CURRENT_TIMESTAMP
);
-- Ngày 26/04/2026
-- 1. Thêm 3 Tác giả
INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Conan Doyle', 1859, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

-- 2. Thêm 8 Cuốn sách 
INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 85000, 2008),
('Mắt biếc', 'Văn học', 1, 110000, 1990),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 125000, 2010),
('Chiếc nhẫn tình cờ', 'Trinh thám', 2, 95000, 1887),
('Cuộc phiêu lưu của Sherlock Holmes', 'Trinh thám', 2, 150000, 1892),
('Đắc Nhân Tâm', 'Kỹ năng', 3, 76000, 1936),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 3, 82000, 1948),
('Luyện nói tiếng Anh tự tin', 'Kỹ năng', NULL, 50000, 2024);

-- 3. Thêm 5 Khách hàng
INSERT INTO customers (full_name, email, phone) VALUES
('Trần Văn A', 'vana@gmail.com', '0901234567'),
('Lê Thị B', 'lethib@gmail.com', '0912345678'),
('Phạm Văn C', 'phamvanc@gmail.com', '0923456789'),
('Nguyễn Thị D', 'nguyenthid@gmail.com', '0934567890'),
('Hoàng Văn E', 'hoangvane@gmail.com', '0945678901');
-- 27/04/2026 
SELECT * FROM books
WHERE category ='Trinh thám ' AND price<100000;
SELECT * FROM customers
WHERE email LIKE '%@gmail.com';
SELECT * FROM books 
ORDER BY price DESC;
LIMIT 3;
UPDATE books
set price=price*0.9
WHERE publish_year<2020;

SELECT * FROM books WHERE publish_year<2020;