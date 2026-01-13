-- =========================
-- LAB07 - CHỦ ĐỀ A: QUẢN LÝ THƯ VIỆN (qltv_db)
-- DDL + DML + DQL + UPDATE/DELETE an toàn (có WHERE, SELECT trước)
-- Charset/Collation: utf8mb4_unicode_ci
-- =========================

/* ===== BÀI 1: DDL - TẠO CSDL + 3 BẢNG ===== */
CREATE DATABASE IF NOT EXISTS qltv_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE qltv_db;

CREATE TABLE books (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  author VARCHAR(100) NOT NULL,
  price DECIMAL(10,2) NOT NULL,
  published_year INT NOT NULL
);

CREATE TABLE readers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(120) NOT NULL,
  phone VARCHAR(20)
);

CREATE TABLE borrows (
  id INT AUTO_INCREMENT PRIMARY KEY,
  reader_id INT NOT NULL,
  book_id INT NOT NULL,
  borrow_date DATE NOT NULL,
  return_date DATE,
  CONSTRAINT fk_borrows_reader FOREIGN KEY (reader_id) REFERENCES readers(id),
  CONSTRAINT fk_borrows_book FOREIGN KEY (book_id) REFERENCES books(id)
);

/* ===== BÀI 2: DML - INSERT DỮ LIỆU MẪU ===== */
INSERT INTO books(title, author, price, published_year) VALUES
('Clean Code', 'Robert C. Martin', 12.50, 2008),
('Design Patterns', 'GoF', 15.00, 1994),
('PHP & MySQL', 'Murach', 18.99, 2014),
('Refactoring', 'Martin Fowler', 20.00, 1999),
('You Don''t Know JS', 'Kyle Simpson', 17.25, 2015);

INSERT INTO readers(full_name, phone) VALUES
('Nguyễn Văn A', '0900000001'),
('Trần Thị B', '0900000002'),
('Lê Văn C', '0900000003');

-- 5 bản ghi bảng phát sinh (borrows)
INSERT INTO borrows(reader_id, book_id, borrow_date, return_date) VALUES
(1, 1, '2025-01-10', NULL),
(1, 3, '2025-01-12', '2025-01-20'),
(2, 2, '2025-02-01', NULL),
(2, 5, '2025-02-05', '2025-02-12'),
(3, 4, '2025-03-01', NULL);

/* ===== BÀI 3: DQL - SELECT (Q1 -> Q10) ===== */

-- Q1: Lấy toàn bộ dữ liệu bảng books
SELECT * FROM books;

-- Q2: Lọc sách có giá > 15
SELECT * FROM books WHERE price > 15.00;

-- Q3: Tìm theo tên có chứa 'PHP'
SELECT * FROM books WHERE title LIKE '%PHP%';

-- Q4: Sắp xếp giảm dần theo giá
SELECT * FROM books ORDER BY price DESC;

-- Q5: Top 3 sách đắt nhất
SELECT * FROM books ORDER BY price DESC LIMIT 3;

-- Q6: Đếm số sách
SELECT COUNT(*) AS total_books FROM books;

-- Q7: Lọc theo khoảng năm xuất bản
SELECT * FROM books WHERE published_year BETWEEN 2000 AND 2015;

-- Q8: Lọc theo năm xuất bản / năm mượn
SELECT * FROM books WHERE published_year = 2008;
SELECT * FROM borrows WHERE YEAR(borrow_date) = 2025;

-- Q9 (JOIN): Phiếu mượn kèm tên độc giả + tên sách
SELECT b.id, r.full_name, bk.title, b.borrow_date, b.return_date
FROM borrows b
JOIN readers r ON b.reader_id = r.id
JOIN books bk ON b.book_id = bk.id
ORDER BY b.borrow_date DESC;

-- Q10 (GROUP BY): Thống kê số lượt mượn theo độc giả
SELECT r.id AS reader_id, r.full_name, COUNT(*) AS so_luot_muon
FROM borrows b
JOIN readers r ON b.reader_id = r.id
GROUP BY r.id, r.full_name
ORDER BY so_luot_muon DESC;

/* ===== BÀI 4: UPDATE/DELETE an toàn (SELECT trước + WHERE) ===== */

-- UPDATE #1: cập nhật giá 1 cuốn sách
SELECT * FROM books WHERE id = 2;
UPDATE books SET price = 16.50 WHERE id = 2;

-- UPDATE #2: cập nhật ngày trả cho 1 phiếu mượn
SELECT * FROM borrows WHERE id = 1;
UPDATE borrows SET return_date = '2025-01-25' WHERE id = 1;

-- DELETE: xóa 1 phiếu mượn theo id
SELECT * FROM borrows WHERE id = 5;
DELETE FROM borrows WHERE id = 5;
