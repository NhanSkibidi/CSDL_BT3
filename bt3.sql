CREATE TABLE IF NOT EXISTS CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Age INT CHECK (Age >= 0 AND Age <= 120)
);

CREATE TABLE ORDERS (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP, -- Tự động lấy ngày hiện tại
    TotalAmount DECIMAL(18, 2) NOT NULL DEFAULT 0,
    CustomerID INT NOT NULL,
    CONSTRAINT CHK_TotalAmount CHECK (TotalAmount >= 0),
    CONSTRAINT FK_CustomerOrder 
    FOREIGN KEY (CustomerID) REFERENCES CUSTOMERS(CustomerID)
    ON DELETE RESTRICT -- Không cho xóa khách hàng nếu họ đã có đơn hàng
);