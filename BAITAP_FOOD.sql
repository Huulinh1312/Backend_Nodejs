SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS `rate_res`;
DROP TABLE IF EXISTS `like_res`;
DROP TABLE IF EXISTS `order`;
DROP TABLE IF EXISTS `sub_food`;
DROP TABLE IF EXISTS `food`;
DROP TABLE IF EXISTS `food_type`;
DROP TABLE IF EXISTS `restaurant`;
DROP TABLE IF EXISTS `user`;

SET FOREIGN_KEY_CHECKS = 1;

-- bảng user
CREATE TABLE IF NOT EXISTS `user` (
	`user_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	`full_name` VARCHAR(255) NOT NULL,
	`email` VARCHAR(255) NOT NULL UNIQUE,
	`password` VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- bảng restaurant
CREATE TABLE IF NOT EXISTS `restaurant` (
	`res_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	`res_name` VARCHAR(255) NOT NULL,
	`image` VARCHAR(255),
	`desc` VARCHAR(255)
) ENGINE=InnoDB;

-- bảng food_type
CREATE TABLE IF NOT EXISTS `food_type` (
	`type_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	`type_name` VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- bảng food
CREATE TABLE IF NOT EXISTS `food` (
	`food_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	`food_name` VARCHAR(255) NOT NULL,
	`image` VARCHAR(255),
	`price` FLOAT NOT NULL,
	`desc` VARCHAR(255),
	`type_id` INT
) ENGINE=InnoDB;

-- bảng sub_food
CREATE TABLE IF NOT EXISTS `sub_food` (
	`sub_id` INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	`sub_name` VARCHAR(255) NOT NULL,
	`sub_price` FLOAT NOT NULL,
	`food_id` INT
) ENGINE=InnoDB;

-- bảng order
CREATE TABLE IF NOT EXISTS `order` (
	`user_id` INT,
	`food_id` INT,
	`amount` INT NOT NULL,
	`code` VARCHAR(255) NOT NULL,
	`arr_sub_id` VARCHAR(255),
	PRIMARY KEY (`user_id`, `food_id`, `code`)
) ENGINE=InnoDB;

-- bảng like_res
CREATE TABLE IF NOT EXISTS `like_res` (
	`user_id` INT,
	`res_id` INT,
	`date_like` DATETIME NOT NULL,
	PRIMARY KEY (`user_id`, `res_id`, `date_like`)
) ENGINE=InnoDB;

-- bảng rate_res
CREATE TABLE IF NOT EXISTS `rate_res` (
	`user_id` INT,
	`res_id` INT,
	`amount` INT NOT NULL,
	`date_rate` DATETIME NOT NULL,
	PRIMARY KEY (`user_id`, `res_id`, `date_rate`)
) ENGINE=InnoDB;

ALTER TABLE `food`
	ADD CONSTRAINT `fk_food_food_type`
	FOREIGN KEY (`type_id`) REFERENCES `food_type`(`type_id`);

ALTER TABLE `sub_food`
	ADD CONSTRAINT `fk_sub_food_food`
	FOREIGN KEY (`food_id`) REFERENCES `food`(`food_id`);

ALTER TABLE `order`
	ADD CONSTRAINT `fk_order_user`
	FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
	ADD CONSTRAINT `fk_order_food`
	FOREIGN KEY (`food_id`) REFERENCES `food`(`food_id`);

ALTER TABLE `like_res`
	ADD CONSTRAINT `fk_like_res_user`
	FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
	ADD CONSTRAINT `fk_like_res_restaurant`
	FOREIGN KEY (`res_id`) REFERENCES `restaurant`(`res_id`);

ALTER TABLE `rate_res`
	ADD CONSTRAINT `fk_rate_res_user`
	FOREIGN KEY (`user_id`) REFERENCES `user`(`user_id`),
	ADD CONSTRAINT `fk_rate_res_restaurant`
	FOREIGN KEY (`res_id`) REFERENCES `restaurant`(`res_id`);

INSERT INTO `user`
(`full_name`, `email`, `password`)
VALUES
('Nguyen Van An', 'an@gmail.com', '123456'),
('Tran Thi Bich', 'bich@gmail.com', '123456'),
('Le Quang Huy', 'huy@gmail.com', '123456'),
('Pham Minh Chau', 'chau@gmail.com', '123456'),
('Vo Thanh Nam', 'nam@gmail.com', '123456'),
('Doan Thu Ha', 'ha@gmail.com', '123456'),
('Dang Minh Khoa', 'khoa@gmail.com', '123456'),
('Ngoc Anh', 'anh@gmail.com', '123456');

INSERT INTO `restaurant`
(`res_name`, `image`, `desc`)
VALUES
('Pho Ha Noi', 'pho.jpg', 'Quan pho truyen thong'),
('Com Tam Sai Gon', 'comtam.jpg', 'Mon an mien Nam'),
('Bun Bo Hue', 'bunbo.jpg', 'Huong vi cay dam da'),
('Banh Mi 24H', 'banhmi.jpg', 'Banh mi nong gion'),
('Goi Cuon Xanh', 'goicuon.jpg', 'Mon cuon thanh mat');

INSERT INTO `food_type`
(`type_name`)
VALUES
('Mon nuoc'),
('Mon kho');

INSERT INTO `food`
(`food_name`, `image`, `price`, `desc`, `type_id`)
VALUES
('Pho bo', 'pho-bo.jpg', 50000, 'Pho bo truyen thong', 1),
('Pho ga', 'pho-ga.jpg', 45000, 'Pho ga dam da', 1),
('Com tam suon', 'com-tam.jpg', 60000, 'Com tam suon bi cha', 2),
('Banh mi thit', 'banh-mi.jpg', 25000, 'Banh mi giòn với thit nguoi', 2),
('Bun cha', 'bun-cha.jpg', 70000, 'Dac san Ha Noi', 1),
('Goi cuon', 'goi-cuon.jpg', 40000, 'Cuon tom thit', 2),
('Banh xeo', 'banh-xeo.jpg', 65000, 'Banh xeo mien Tay', 2),
('Hu tieu Nam Vang', 'hu-tieu.jpg', 58000, 'Hu tieu nuoc', 1),
('Mi Quang', 'mi-quang.jpg', 62000, 'Dac san Quang Nam', 1),
('Che ba mau', 'che-ba-mau.jpg', 30000, 'Mon trang mieng', 2);

INSERT INTO `sub_food`
(`sub_name`, `sub_price`, `food_id`)
VALUES
('Them trung', 5000, 1),
('Them quay', 7000, 1),
('Them cha', 8000, 3),
('Them tiet', 6000, 2),
('Them nem', 10000, 5),
('Them bo vien', 12000, 8);

INSERT INTO `order`
(`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`)
VALUES
(1, 1, 2, 'ORD001', '1,2'),
(1, 3, 1, 'ORD002', '3'),
(2, 1, 1, 'ORD003', '1'),
(2, 4, 2, 'ORD004', '4'),
(3, 2, 3, 'ORD005', NULL),
(3, 3, 1, 'ORD006', '3'),
(3, 4, 1, 'ORD007', '4'),
(4, 1, 1, 'ORD008', '2'),
(5, 2, 2, 'ORD009', NULL),
(5, 3, 1, 'ORD010', '3'),
(6, 4, 2, 'ORD011', '4'),
(7, 5, 1, 'ORD012', '5'),
(8, 6, 2, 'ORD013', '6');

INSERT INTO `like_res`
(`user_id`, `res_id`, `date_like`)
VALUES
(1, 1, '2026-01-01 08:00:00'),
(1, 2, '2026-01-02 08:00:00'),
(2, 1, '2026-01-03 08:00:00'),
(2, 2, '2026-01-04 08:00:00'),
(2, 3, '2026-01-05 08:00:00'),
(3, 1, '2026-01-06 08:00:00'),
(3, 3, '2026-01-07 08:00:00'),
(4, 1, '2026-01-08 08:00:00'),
(5, 2, '2026-01-09 08:00:00'),
(6, 2, '2026-01-10 08:00:00'),
(7, 2, '2026-01-11 08:00:00'),
(8, 4, '2026-01-12 08:00:00');

INSERT INTO `rate_res`
(`user_id`, `res_id`, `amount`, `date_rate`)
VALUES
(1, 1, 5, '2026-02-01 09:00:00'),
(1, 2, 4, '2026-02-02 09:00:00'),
(2, 1, 5, '2026-02-03 09:00:00'),
(2, 3, 4, '2026-02-04 09:00:00'),
(3, 2, 3, '2026-02-05 09:00:00'),
(4, 1, 4, '2026-02-06 09:00:00'),
(5, 2, 5, '2026-02-07 09:00:00');

-- 1. Tìm 5 người đã like nhà hàng nhiều nhất.
SELECT
	u.user_id,
	u.full_name,
	COUNT(lr.res_id) AS total_like
FROM `user` u
JOIN `like_res` lr ON u.user_id = lr.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_like DESC, u.user_id ASC
LIMIT 5;

-- 2. Tìm 2 nhà hàng có lượt like nhiều nhất.
SELECT
	r.res_id,
	r.res_name,
	COUNT(lr.user_id) AS total_like
FROM `restaurant` r
JOIN `like_res` lr ON r.res_id = lr.res_id
GROUP BY r.res_id, r.res_name
ORDER BY total_like DESC, r.res_id ASC
LIMIT 2;

-- 3. Tìm người đã đặt hàng nhiều nhất.
SELECT
	u.user_id,
	u.full_name,
	COUNT(o.code) AS total_order
FROM `user` u
JOIN `order` o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_order DESC, u.user_id ASC
LIMIT 1;

-- 4. Tìm người dùng không hoạt động trong hệ thống
--    (không đặt hàng, không like, không đánh giá nhà hàng).
SELECT
	u.user_id,
	u.full_name,
	u.email
FROM `user` u
WHERE NOT EXISTS (
	SELECT 1
	FROM `order` o
	WHERE o.user_id = u.user_id
)
AND NOT EXISTS (
	SELECT 1
	FROM `like_res` lr
	WHERE lr.user_id = u.user_id
)
AND NOT EXISTS (
	SELECT 1
	FROM `rate_res` rr
	WHERE rr.user_id = u.user_id
);