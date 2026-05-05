-- Tao database
CREATE DATABASE bt4;
USE bt4;

-- 1.Tao bang
CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

-- 2. So sanh hieu nang
-- 2.1 Index don
-- Nếu dùng 2 Index đơn: Database chỉ có thể chọn 1 trong 2 cái để dùng. 
-- Nó sẽ lọc theo tên, sau đó vẫn phải tốn công sắp xếp (Sort) lại theo ngày.
CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);

-- 2.2 Composite
-- Database tìm được đúng tên thuốc và dữ liệu đã được sắp xếp sẵn theo ngày ngay trong Index đó. 
-- Tốc độ sẽ nhanh hơn rất nhiều.
-- Xóa index cũ trước khi tạo cái mới
    DROP INDEX idx_drug_name ON Pharmacy_Inventory;
    DROP INDEX idx_expiry_date ON Pharmacy_Inventory;
-- Tao Composite
CREATE INDEX idx_name_date ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

-- Su dung explain
EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Paracetamol' AND Expiry_Date < '2026-12-31';

-- 3 Giải thích hiện tượng Index bị "vô hiệu hóa" 
-- Do : Index B-Tree hoạt động dựa trên việc so khớp từ trái qua phải. Khi không biết ký tự bắt đầu, 
-- hệ thống không thể nhảy đến vị trí dữ liệu trong "mục lục" mà phải quét toàn bộ bảng (Full Table Scan).

-- Cach khac phuc
 -- LIKE 'keyword%'. bo % o dau di 
 -- Vd
 SELECT * 
FROM Pharmacy_Inventory 
WHERE Drug_Name LIKE 'Aspirin%';


