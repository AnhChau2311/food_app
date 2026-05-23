DROP DATABASE IF EXISTS food_app;
CREATE DATABASE food_app;
USE food_app;

CREATE TABLE food_type (
    type_id   INT          NOT NULL AUTO_INCREMENT,
    type_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (type_id)
);

CREATE TABLE restaurant (
    res_id   INT          NOT NULL AUTO_INCREMENT,
    res_name VARCHAR(150) NOT NULL,
    image    VARCHAR(255),
    `desc`   VARCHAR(500),
    PRIMARY KEY (res_id)
);

CREATE TABLE `user` (
    user_id   INT          NOT NULL AUTO_INCREMENT,
    full_name VARCHAR(150) NOT NULL,
    email     VARCHAR(150) NOT NULL,
    `password` VARCHAR(255) NOT NULL,
    PRIMARY KEY (user_id)
);

CREATE TABLE food (
    food_id   INT          NOT NULL AUTO_INCREMENT,
    food_name VARCHAR(150) NOT NULL,
    image     VARCHAR(255),
    price     FLOAT        NOT NULL DEFAULT 0,
    `desc`    VARCHAR(500),
    type_id   INT          NOT NULL,
    PRIMARY KEY (food_id),
    FOREIGN KEY (type_id) REFERENCES food_type(type_id)
);

CREATE TABLE sub_food (
    sub_id    INT          NOT NULL AUTO_INCREMENT,
    sub_name  VARCHAR(150) NOT NULL,
    sub_price FLOAT        NOT NULL DEFAULT 0,
    food_id   INT          NOT NULL,
    PRIMARY KEY (sub_id),
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);

CREATE TABLE `order` (
    user_id    INT          NOT NULL,
    food_id    INT          NOT NULL,
    amount     INT          NOT NULL DEFAULT 1,
    code       VARCHAR(50),
    arr_sub_id VARCHAR(255),
    FOREIGN KEY (user_id) REFERENCES `user`(user_id),
    FOREIGN KEY (food_id) REFERENCES food(food_id)
);

CREATE TABLE like_res (
    user_id   INT      NOT NULL,
    res_id    INT      NOT NULL,
    date_like DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES `user`(user_id),
    FOREIGN KEY (res_id)  REFERENCES restaurant(res_id)
);

CREATE TABLE rate_res (
    user_id   INT      NOT NULL,
    res_id    INT      NOT NULL,
    amount    INT      NOT NULL DEFAULT 5,
    date_rate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES `user`(user_id),
    FOREIGN KEY (res_id)  REFERENCES restaurant(res_id)
);

INSERT INTO food_type (type_name) VALUES
('Cơm'),
('Bún - Phở'),
('Pizza'),
('Burger'),
('Sushi'),
('Lẩu'),
('Đồ uống');

INSERT INTO restaurant (res_name, image, `desc`) VALUES
('Nhà hàng Phở Hà Nội',    'pho_hanoi.jpg',    'Phở truyền thống Hà Nội'),
('Pizza 4P''s',             'pizza4ps.jpg',     'Pizza Nhật - Ý phong cách fusion'),
('Burger Bros',             'burgerbros.jpg',   'Burger thủ công thượng hạng'),
('Sushi Kimi',              'sushikimi.jpg',    'Sushi Nhật chuẩn vị'),
('Cơm Tấm Thuận Kiều',     'comtam.jpg',       'Cơm tấm sườn bì chả'),
('Lẩu Nướng BBQ King',     'bbqking.jpg',      'Lẩu nướng Hàn Quốc'),
('Bún Bò Huế Mợ Tư',       'bunbohuemotu.jpg', 'Bún bò Huế đặc sản miền Trung'),
('The Coffee House',        'coffeehouse.jpg',  'Cà phê và đồ uống đa dạng');

INSERT INTO `user` (full_name, email, `password`) VALUES
('Nguyễn Văn An', 'an.nguyen@email.com', '123456'),
('Trần Thị Bích', 'bich.tran@email.com', '123456'),
('Lê Hoàng Cường', 'cuong.le@email.com', '123456'),
('Phạm Thị Dung', 'dung.pham@email.com', '123456'),
('Hoàng Văn Em', 'em.hoang@email.com', '123456'),
('Đặng Thị Phương', 'phuong.dang@email.com', '123456'),
('Vũ Minh Quân', 'quan.vu@email.com', '123456'),
('Bùi Thị Hoa', 'hoa.bui@email.com', '123456'),
('Đỗ Văn Kiên', 'kien.do@email.com', '123456'),
('Ngô Thị Lan', 'lan.ngo@email.com', '123456'),
('Trương Văn Mạnh', 'manh.truong@email.com', '123456'),
('Lý Thị Ngọc', 'ngoc.ly@email.com', '123456');

INSERT INTO food (food_name, image, price, `desc`, type_id) VALUES
('Phở Bò Tái',          'pho_bo.jpg',       65000,  'Phở bò tái thơm ngon',        2),
('Phở Gà',              'pho_ga.jpg',       60000,  'Phở gà nước trong',            2),
('Pizza Margherita',    'pizza_mg.jpg',     185000, 'Pizza phô mai cà chua',        3),
('Pizza BBQ Chicken',   'pizza_bbq.jpg',    210000, 'Pizza gà BBQ',                 3),
('Burger Bò Phô Mai',   'burger_bo.jpg',    95000,  'Burger bò double cheese',      4),
('Burger Gà Giòn',      'burger_ga.jpg',    85000,  'Burger gà giòn sốt mayo',      4),
('Sushi Cá Hồi',        'sushi_ca.jpg',     120000, 'Sushi cá hồi tươi ngon',       5),
('Cơm Tấm Sườn Bì',    'comtam_sb.jpg',    55000,  'Cơm tấm sườn bì chả',          1),
('Lẩu Thái Hải Sản',    'lau_thai.jpg',     350000, 'Lẩu Thái chua cay',            6),
('Bún Bò Huế',          'bunbo.jpg',        55000,  'Bún bò Huế đặc sản',           2),
('Cà Phê Sữa Đá',       'caphe.jpg',        35000,  'Cà phê sữa đá truyền thống',   7),
('Trà Sữa Trân Châu',   'trasua.jpg',       45000,  'Trà sữa trân châu đường đen',  7);

INSERT INTO sub_food (sub_name, sub_price, food_id) VALUES
('Thêm trứng',        10000, 1),
('Thêm thịt bò',      20000, 1),
('Không hành',            0, 1),
('Viền bánh phô mai', 25000, 3),
('Thêm xúc xích',     20000, 3),
('Thêm phô mai',      15000, 5),
('Thêm bacon',        18000, 5),
('Thêm cá hồi',       30000, 7),
('Thêm trứng cút',    12000, 8),
('Thêm chả',          15000, 8),
('Đường 50%',              0,11),
('Ít đá',                  0,12),
('Thêm trân châu',    10000, 12);

INSERT INTO like_res (user_id, res_id, date_like) VALUES
(1, 1, '2024-01-10 08:00:00'),
(1, 2, '2024-01-11 09:00:00'),
(1, 3, '2024-02-05 10:00:00'),
(1, 4, '2024-02-20 11:00:00'),
(1, 5, '2024-03-01 12:00:00'),
(2, 1, '2024-01-15 08:30:00'),
(2, 2, '2024-02-10 09:30:00'),
(2, 6, '2024-03-05 10:30:00'),
(2, 7, '2024-03-10 11:30:00'),
(3, 2, '2024-01-20 08:00:00'),
(3, 3, '2024-02-15 09:00:00'),
(3, 4, '2024-03-01 10:00:00'),
(3, 8, '2024-03-15 11:00:00'),
(4, 1, '2024-02-01 08:00:00'),
(4, 5, '2024-02-20 09:00:00'),
(4, 6, '2024-03-10 10:00:00'),
(5, 2, '2024-01-25 08:00:00'),
(5, 3, '2024-02-18 09:00:00'),
(5, 7, '2024-03-20 10:00:00'),
(6, 1, '2024-02-05 08:00:00'),
(6, 4, '2024-03-05 09:00:00'),
(7, 2, '2024-02-10 08:00:00'),
(7, 5, '2024-03-08 09:00:00'),
(8, 3, '2024-03-01 08:00:00'),
(9, 1, '2024-03-10 08:00:00'),
(10,6, '2024-03-15 08:00:00');

INSERT INTO rate_res (user_id, res_id, amount, date_rate) VALUES
(1, 1, 5, '2024-01-15 10:00:00'),
(1, 2, 4, '2024-02-01 11:00:00'),
(2, 1, 4, '2024-01-20 10:00:00'),
(2, 3, 5, '2024-02-15 11:00:00'),
(3, 2, 5, '2024-02-20 10:00:00'),
(3, 4, 3, '2024-03-05 11:00:00'),
(4, 1, 4, '2024-02-10 10:00:00'),
(5, 3, 5, '2024-03-01 10:00:00'),
(6, 2, 4, '2024-03-10 10:00:00'),
(7, 5, 3, '2024-03-15 10:00:00'),
(8, 1, 5, '2024-03-20 10:00:00'),
(9, 4, 4, '2024-03-22 10:00:00'),
(10,2, 5, '2024-03-25 10:00:00');

INSERT INTO `order` (user_id, food_id, amount, code, arr_sub_id) VALUES
(1,  1, 2, 'ORD001', '1,2'),
(1,  3, 1, 'ORD002', '4'),
(1,  5, 1, 'ORD003', '6,7'),
(1,  7, 2, 'ORD004', '8'),
(1,  8, 1, 'ORD005', '9'),
(1, 10, 1, 'ORD006', NULL),
(1, 11, 2, 'ORD007', '11'),
(1, 12, 1, 'ORD008', '12,13'),
(2,  2, 1, 'ORD009', NULL),
(2,  4, 1, 'ORD010', NULL),
(2,  6, 2, 'ORD011', NULL),
(2,  9, 1, 'ORD012', NULL),
(2, 11, 1, 'ORD013', NULL),
(3,  1, 1, 'ORD014', '1'),
(3,  5, 2, 'ORD015', '6'),
(3,  8, 1, 'ORD016', '10'),
(3, 12, 2, 'ORD017', '12'),
(4,  3, 1, 'ORD018', '5'),
(4,  7, 1, 'ORD019', NULL),
(4, 10, 1, 'ORD020', NULL),
(5,  2, 1, 'ORD021', NULL),
(5,  6, 1, 'ORD022', NULL),
(5,  9, 1, 'ORD023', NULL),
(6,  1, 1, 'ORD024', NULL),
(6,  8, 1, 'ORD025', '9'),
(7,  4, 1, 'ORD026', NULL),
(7, 11, 1, 'ORD027', NULL),
(8,  5, 1, 'ORD028', NULL),
(9,  3, 1, 'ORD029', NULL),
(10, 7, 1, 'ORD030', NULL);