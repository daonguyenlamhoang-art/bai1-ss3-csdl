-- Ta thấy trong lệnh Update trong ảnh đang không có Where vậy nên khi dùng SET originalprice = originalprice * 0.9 sẽ bị hiện tượng toàn bộ originalprice đều nhân với 0.9
-- Ta sẽ thêm where trong lệnh update = where category = 'electronics'
Create database marketing;
use marketing;
CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CategSory VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);
INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUES
(1, 'iPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filtered Fresh Milk 4L', 'Food', 28000);

SET SQL_SAFE_UPDATES = 0;
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';
DROP TABLE PRODUCTS;

CREATE TABLE PRODUCTS (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);