CREATE DATABASE session03_btvn05;
USE session03_btvn05;
/*
1. Người dùng nhập âm - em cho điều kiện Quantity > 0 dùng check.
cách làm: cho thẳng vô thuộc tính trong bảng.
2. Add to cart mà giống thì sẽ tăng số lượng thay vì thêm vào tiếp
Cách làm hiển thị bảng xem có chưa, có rồi UPDATE số lượng lên 1, chưa có thêm sản phẩm mới.
*/
CREATE TABLE CART_ITEMS (
	CartItemID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT CHECK (Quantity > 0) NOT NULL,
    AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT checkProduct UNIQUE (UserID, ProductID)
);
-- Check trùng mặt hàng tăng so lg
SELECT * FROM CART_ITEMS WHERE UserID = 1 AND ProductID = 100;
-- Có
UPDATE CART_ITEMS 
SET Quantity = Quantity + 1
Where UserID = 1 AND ProductID = 100;
-- chưa
-- thêm
INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
VALUES 
(1, 100, 1);
-- hiển thị mật hàng
SELECT ProductID FROM CART_ITEMS WHERE UserID = 1;
-- đổi số lượng
UPDATE CART_ITEMS
SET Quantity = 5
WHERE ProductID = 100 AND CartItemID = 1 AND UserID = 1;
-- Xóa 
DELETE FROM CART_ITEMS WHERE CartItemID = 1 AND UserID = 1;
