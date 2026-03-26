-- 1. Lấy ra danh sách người dùng theo thứ tự tên theo Alphabet (A->Z)
SELECT * FROM users 
ORDER BY user_name ASC;

-- 2. Lấy ra 07 người dùng theo thứ tự tên theo Alphabet (A->Z)
SELECT TOP 7 * FROM users 
ORDER BY user_name ASC;

-- 3. Lấy ra danh sách người dùng theo thứ tự tên theo Alphabet (A->Z), trong đó tên người dùng có chữ a
SELECT * FROM users 
WHERE user_name LIKE '%a%' 
ORDER BY user_name ASC;

-- 4. Lấy ra danh sách người dùng trong đó tên người dùng bắt đầu bằng chữ m
SELECT * FROM users 
WHERE user_name LIKE 'm%';

-- 5. Lấy ra danh sách người dùng trong đó tên người dùng kết thúc bằng chữ i
SELECT * FROM users 
WHERE user_name LIKE '%i';

-- 6. Lấy ra danh sách người dùng trong đó email người dùng là Gmail
SELECT * FROM users 
WHERE user_email LIKE '%@gmail.com';

-- 7. Lấy ra danh sách người dùng trong đó email người dùng là Gmail, tên bắt đầu bằng chữ m
SELECT * FROM users 
WHERE user_email LIKE '%@gmail.com' 
  AND user_name LIKE 'm%';

-- 8. Lấy ra danh sách người dùng trong đó email là Gmail, tên có chữ i và tên có chiều dài > 5
SELECT * FROM users 
WHERE user_email LIKE '%@gmail.com' 
  AND user_name LIKE '%i%' 
  AND LEN(user_name) > 5;

-- 9. Lấy ra user tên có chữ a, chiều dài từ 5 đến 9, email Gmail, trong TÊN email có chữ i
SELECT * FROM users 
WHERE user_name LIKE '%a%' 
  AND LEN(user_name) BETWEEN 5 AND 9
  AND user_email LIKE '%@gmail.com'
  -- Lấy chuỗi từ đầu đến trước ký tự '@' để kiểm tra xem có chữ 'i' không
  AND SUBSTRING(user_email, 1, CHARINDEX('@', user_email + '@') - 1) LIKE '%i%';

-- 10. Lấy ra user thỏa mãn 1 trong 3 điều kiện ngoặc kép
SELECT * FROM users 
WHERE 
    (user_name LIKE '%a%' AND LEN(user_name) BETWEEN 5 AND 9)
    OR (user_name LIKE '%i%' AND LEN(user_name) < 9)
    OR (user_email LIKE '%@gmail.com' AND SUBSTRING(user_email, 1, CHARINDEX('@', user_email + '@') - 1) LIKE '%i%');