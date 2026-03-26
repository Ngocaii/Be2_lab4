-- 1. Liệt kê các hóa đơn của khách hàng: mã user, tên user, mã hóa đơn
SELECT u.user_id, u.user_name, o.order_id
FROM users u
JOIN orders o ON u.user_id = o.user_id;

-- 2. Liệt kê số lượng các hóa đơn của khách hàng: mã user, tên user, số đơn hàng
SELECT u.user_id, u.user_name, COUNT(o.order_id) AS so_don_hang
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.user_name;

-- 3. Liệt kê thông tin hóa đơn: mã đơn hàng, số sản phẩm
SELECT order_id, COUNT(product_id) AS so_san_pham
FROM order_details
GROUP BY order_id;

-- 4. Liệt kê thông tin mua hàng, gom nhóm theo đơn hàng để tránh xen kẽ
SELECT u.user_id, u.user_name, o.order_id, p.product_name
FROM users u
JOIN orders o ON u.user_id = o.user_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
ORDER BY o.order_id, u.user_id; -- Sắp xếp theo đơn hàng để các sản phẩm cùng 1 đơn ở cạnh nhau

-- 5. Liệt kê 7 người dùng có số lượng đơn hàng nhiều nhất
SELECT TOP 7 u.user_id, u.user_name, COUNT(o.order_id) AS so_luong_don_hang
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.user_name
ORDER BY so_luong_don_hang DESC;

-- 6. Liệt kê 7 người dùng mua sản phẩm có tên: Samsung hoặc Apple
SELECT TOP 7 u.user_id, u.user_name, o.order_id, p.product_name
FROM users u
JOIN orders o ON u.user_id = o.user_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
WHERE p.product_name LIKE '%Samsung%' OR p.product_name LIKE '%Apple%';

-- 7. Liệt kê danh sách mua hàng bao gồm giá tiền: mã user, tên user, mã đơn hàng, tổng tiền
SELECT u.user_id, u.user_name, o.order_id, SUM(p.product_price) AS tong_tien
FROM users u
JOIN orders o ON u.user_id = o.user_id
JOIN order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.product_id
GROUP BY u.user_id, u.user_name, o.order_id;

-- 8. Danh sách mua hàng: mỗi user chọn 1 đơn có tổng tiền LỚN NHẤT
WITH OrderTotals AS (
    SELECT u.user_id, u.user_name, o.order_id, SUM(p.product_price) AS tong_tien
    FROM users u
    JOIN orders o ON u.user_id = o.user_id
    JOIN order_details od ON o.order_id = od.order_id
    JOIN products p ON od.product_id = p.product_id
    GROUP BY u.user_id, u.user_name, o.order_id
),
RankedOrders AS (
    -- Xếp hạng tổng tiền giảm dần theo từng user_id
    SELECT *, ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY tong_tien DESC) as rn
    FROM OrderTotals
)
SELECT user_id, user_name, order_id, tong_tien
FROM RankedOrders
WHERE rn = 1;

-- 9. Danh sách mua hàng (+số sản phẩm): mỗi user chọn 1 đơn có tổng tiền NHỎ NHẤT
WITH OrderTotals AS (
    SELECT u.user_id, u.user_name, o.order_id, 
           SUM(p.product_price) AS tong_tien,
           COUNT(od.product_id) AS so_san_pham
    FROM users u
    JOIN orders o ON u.user_id = o.user_id
    JOIN order_details od ON o.order_id = od.order_id
    JOIN products p ON od.product_id = p.product_id
    GROUP BY u.user_id, u.user_name, o.order_id
),
RankedOrders AS (
    -- Xếp hạng tổng tiền tăng dần (nhỏ nhất xếp số 1) theo từng user_id
    SELECT *, ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY tong_tien ASC) as rn
    FROM OrderTotals
)
SELECT user_id, user_name, order_id, tong_tien, so_san_pham
FROM RankedOrders
WHERE rn = 1;

-- 10. Danh sách mua hàng (+số sản phẩm): mỗi user chọn 1 đơn có số sản phẩm NHIỀU NHẤT
WITH OrderTotals AS (
    SELECT u.user_id, u.user_name, o.order_id, 
           SUM(p.product_price) AS tong_tien,
           COUNT(od.product_id) AS so_san_pham
    FROM users u
    JOIN orders o ON u.user_id = o.user_id
    JOIN order_details od ON o.order_id = od.order_id
    JOIN products p ON od.product_id = p.product_id
    GROUP BY u.user_id, u.user_name, o.order_id
),
RankedOrders AS (
    -- Xếp hạng số sản phẩm giảm dần (nhiều nhất xếp số 1) theo từng user_id
    SELECT *, ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY so_san_pham DESC) as rn
    FROM OrderTotals
)
SELECT user_id, user_name, order_id, tong_tien, so_san_pham
FROM RankedOrders
WHERE rn = 1;