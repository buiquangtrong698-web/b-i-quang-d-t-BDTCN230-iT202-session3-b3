/*
- Việc sử dụng SELECT* trong trường hợp này là sai lầm vì sẽ lấy dư dữ liệu không cần thiết có thể gây quá tải.
- Giải pháp: Nên SELECT Name và Email ở bảng CUSTOMERS
		     và đặt ràng buộc WHERE ở Hà Nội, Email not null, số ngày mua hàng và trạng thái active
*/
-- Sửa code

CREATE DATABASE session03_bt3;
USE session03_bt3;


CREATE TABLE CUSTOMERS (
	CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'),
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'),
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'),
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'),
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');

SELECT Fullname , Email
FROM CUSTOMERS
WHERE City = N'Hà Nội'
AND LastPurchaseDate <= '2025-10-01' -- 6 thang ve truoc
AND Email IS NOT NULL
AND Status = 'Active';