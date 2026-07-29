-- Khởi tạo cấu trúc bảng và dữ liệu ban đầu
CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    owner_name VARCHAR(100),
    balance NUMERIC(10,2)
);

-- Khi chèn dữ liệu này, A sẽ có account_id = 1 và B có account_id = 2
INSERT INTO accounts (owner_name, balance)
VALUES ('A', 500.00), ('B', 300.00);

-- a. Bắt đầu transaction
BEGIN;

-- b. Cập nhật giảm số dư của A (account_id = 1) và tăng số dư của B (account_id = 2)
UPDATE accounts 
SET balance = balance - 100.00 
WHERE account_id = 1;

UPDATE accounts 
SET balance = balance + 100.00 
WHERE account_id = 2;

-- c. Hoàn tất giao dịch bằng COMMIT
COMMIT;

-- d. Kiểm tra số dư mới của cả hai tài khoản
SELECT * FROM accounts;
-- Kết quả mong đợi: Tài khoản A còn 400.00, tài khoản B tăng lên 400.00.

-- a. Bắt đầu transaction mới
BEGIN;

-- Giảm số dư của A đi 100.00
UPDATE accounts 
SET balance = balance - 100.00 
WHERE account_id = 1;

-- Cố ý nhập sai account_id của người nhận B (ví dụ nhập ID = 999 không tồn tại)
-- (Lệnh này sẽ chạy thành công nhưng thực tế cập nhật 0 dòng)
UPDATE accounts 
SET balance = balance + 100.00 
WHERE account_id = 999;

-- b. Giả lập việc logic hệ thống phát hiện lỗi (0 dòng được cập nhật), gọi ROLLBACK
ROLLBACK;

-- c. Kiểm tra lại số dư, đảm bảo không có thay đổi
SELECT * FROM accounts;
-- Kết quả: Số dư được hoàn tác lại y như cũ (A: 400.00, B: 400.00), A không bị mất oan 100.00.