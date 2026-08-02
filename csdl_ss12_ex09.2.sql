-- -- Tạo bảng
-- CREATE TABLE customers
-- (
--     customer_id SERIAL PRIMARY KEY,
--     name        VARCHAR(50) NOT NULL,
--     email       VARCHAR(50)
-- );
-- CREATE TABLE products
-- (
--     product_id SERIAL PRIMARY KEY,
--     name       VARCHAR(50)    NOT NULL,
--     price      NUMERIC(10, 2) NOT NULL,
--     stock      INT            NOT NULL
-- );
-- CREATE TABLE orders
-- (
--     order_id     SERIAL PRIMARY KEY,
--     customer_id  INT REFERENCES customers (customer_id),
--     product_id   INT REFERENCES products (product_id),
--     quantity     INT NOT NULL,
--     total_amount NUMERIC(12, 2),
--     order_date   TIMESTAMP DEFAULT NOW()
-- );
--
-- -- tạo dữ liệu
-- INSERT INTO customers (name, email)
-- VALUES
--     ('Nguyen Van A', 'a@gmail.com'),
--     ('Tran Thi B', 'b@gmail.com'),
--     ('Le Van C', 'c@gmail.com'),
--     ('Pham Thi D', 'd@gmail.com'),
--     ('Hoang Van E', 'e@gmail.com');
--
-- INSERT INTO products (name, price, stock)
-- VALUES
--     ('Táo', 60.00, 100),
--     ('Lê', 50.00, 80),
--     ('Cam', 40.00, 120),
--     ('Xoài', 80.00, 50),
--     ('Chuối', 30.00, 150),
--     ('Nho', 120.00, 60),
--     ('Dưa Hấu', 90.00, 40),
--     ('Dâu Tây', 150.00, 35);
--
-- INSERT INTO orders
--     (customer_id, product_id, quantity, total_amount, order_date)
-- VALUES (1, 1, 5, 300.00, '2026-01-10 09:30:00'),
--        (2, 2, 3, 150.00, '2026-01-15 14:20:00'),
--        (3, 4, 2, 160.00, '2026-02-05 10:00:00'),
--        (1, 6, 1, 120.00, '2026-02-18 16:45:00'),
--        (4, 5, 10, 300.00, '2026-03-02 08:15:00'),
--        (5, 8, 2, 300.00, '2026-03-12 13:10:00'),
--        (2, 7, 1, 90.00, '2026-04-08 11:40:00'),
--        (3, 3, 6, 240.00, '2026-04-20 15:30:00'),
--        (4, 1, 4, 240.00, '2026-05-06 09:00:00'),
--        (5, 4, 3, 240.00, '2026-05-18 17:20:00');

-- 1. session B
begin;
insert into orders (customer_id, product_id, quantity, total_amount)
values (1, 1, 10, 300.00),
       (2, 2, 10, 150.00);

commit;

-- 2. session B isolation level repeatable read
begin transaction isolation level repeatable read;
insert into orders (customer_id, product_id, quantity, total_amount)
values (1, 1, 10, 300.00),
       (2, 2, 10, 150.00);
commit;

