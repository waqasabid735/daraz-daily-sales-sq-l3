
CREATE TABLE IF NOT EXISTS Orders (
    OrderID INTEGER PRIMARY KEY AUTOI_NCREMENT,
    OrderDate TEXT NOT NULL,
    City TEXT NOT NULL,
    TotalAmount REAL NOT NULL
);

INSERT INTO Orders (OrderDate, City, TotalAmount) VALUES
('2026-01-01', 'Lahore', 1200.50),
('2026-01-02', 'Karachi', 900.00),
('2026-01-03', 'Lahore', 500.00),
('2026-01-04', 'Islamabad', 1500.75),
('2026-01-05', 'Karachi', 700.25),
('2026-01-06', 'Lahore', 250.00);

SELECT City, SUM(TotalAmount) AS TotalRevenue
FROM Orders
GROUP BY City
ORDER BY TotalRevenue DESC;