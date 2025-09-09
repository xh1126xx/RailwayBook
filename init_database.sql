
-- 创建数据库
CREATE DATABASE IF NOT EXISTS railway_book CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE railway_book;

-- 创建角色表
CREATE TABLE IF NOT EXISTS roles (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 创建用户表
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(50) NOT NULL,
    id_card VARCHAR(20) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 创建用户角色关联表
CREATE TABLE IF NOT EXISTS user_roles (
    user_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES roles(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 创建车站表
CREATE TABLE IF NOT EXISTS stations (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    station_code VARCHAR(10) NOT NULL UNIQUE,
    station_name VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    province VARCHAR(50) NOT NULL,
    address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 创建火车表
CREATE TABLE IF NOT EXISTS trains (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    train_number VARCHAR(20) NOT NULL UNIQUE,
    train_type VARCHAR(20) NOT NULL,
    departure_station_id BIGINT NOT NULL,
    arrival_station_id BIGINT NOT NULL,
    departure_time TIME NOT NULL,
    arrival_time TIME NOT NULL,
    journey_time_minutes INT NOT NULL,
    total_seats INT NOT NULL,
    available_seats INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    departure_date DATE NOT NULL,
    FOREIGN KEY (departure_station_id) REFERENCES stations(id),
    FOREIGN KEY (arrival_station_id) REFERENCES stations(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 创建车票表
CREATE TABLE IF NOT EXISTS tickets (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    train_id BIGINT NOT NULL,
    departure_station_id BIGINT NOT NULL,
    arrival_station_id BIGINT NOT NULL,
    seat_type VARCHAR(20) NOT NULL,
    seat_number VARCHAR(20) NOT NULL,
    price DOUBLE NOT NULL,
    ticket_status VARCHAR(20) NOT NULL,
    purchase_time DATETIME NOT NULL,
    departure_date DATETIME NOT NULL,
    passenger_name VARCHAR(50) NOT NULL,
    passenger_id_card VARCHAR(20) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (train_id) REFERENCES trains(id),
    FOREIGN KEY (departure_station_id) REFERENCES stations(id),
    FOREIGN KEY (arrival_station_id) REFERENCES stations(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 插入初始角色数据
INSERT INTO roles (name, description) VALUES
('ROLE_ADMIN', '系统管理员，拥有所有权限'),
('ROLE_TICKET_ADMIN', '票务管理员，可以管理票务相关功能'),
('ROLE_USER', '普通用户，可以查询和预订车票');

-- 插入初始用户数据（密码为明文，实际应使用加密后的密码）
INSERT INTO users (username, password, email, name, id_card, phone, address) VALUES
('admin', 'admin123', 'admin@railway.com', '系统管理员', '111111111111111111', '13800138000', '北京市海淀区'),
('ticketadmin', 'ticket123', 'ticket@railway.com', '票务管理员', '222222222222222222', '13900139000', '上海市浦东新区'),
('user1', 'user123', 'user1@railway.com', '张三', '333333333333333333', '13700137000', '广州市天河区'),
('user2', 'user123', 'user2@railway.com', '李四', '444444444444444444', '13600136000', '深圳市南山区'),
('user3', 'user123', 'user3@railway.com', '王五', '555555555555555555', '13500135000', '杭州市西湖区'),
('user4', 'user123', 'user4@railway.com', '赵六', '666666666666666666', '13400134000', '南京市玄武区'),
('user5', 'user123', 'user5@railway.com', '钱七', '777777777777777777', '13300133000', '成都市锦江区');

-- 分配用户角色
INSERT INTO user_roles (user_id, role_id) VALUES
(1, 1), -- admin 分配 ROLE_ADMIN 角色
(2, 2), -- ticketadmin 分配 ROLE_TICKET_ADMIN 角色
(3, 3), -- user1 分配 ROLE_USER 角色
(4, 3), -- user2 分配 ROLE_USER 角色
(5, 3), -- user3 分配 ROLE_USER 角色
(6, 3), -- user4 分配 ROLE_USER 角色
(7, 3); -- user5 分配 ROLE_USER 角色

-- 插入初始车站数据 - 增加更多城市的车站
INSERT INTO stations (station_code, station_name, city, province, address) VALUES
('BJ', '北京西站', '北京', '北京', '北京市丰台区'),
('SH', '上海虹桥站', '上海', '上海', '上海市闵行区'),
('GZ', '广州南站', '广州', '广东', '广州市番禺区'),
('SZ', '深圳北站', '深圳', '广东', '深圳市龙华区'),
('HZ', '杭州东站', '杭州', '浙江', '杭州市上城区'),
('NJ', '南京南站', '南京', '江苏', '南京市雨花台区'),
('CD', '成都东站', '成都', '四川', '成都市成华区'),
('WH', '武汉站', '武汉', '湖北', '武汉市洪山区'),
('XA', '西安北站', '西安', '陕西', '西安市未央区'),
('CS', '长沙南站', '长沙', '湖南', '长沙市雨花区'),
('QD', '青岛北站', '青岛', '山东', '青岛市城阳区'),
('DL', '大连站', '大连', '辽宁', '大连市中山区'),
('SY', '沈阳北站', '沈阳', '辽宁', '沈阳市沈河区'),
('ZZ', '郑州东站', '郑州', '河南', '郑州市金水区'),
('TY', '太原南站', '太原', '山西', '太原市小店区');

-- 插入初始火车数据 - 增加更多车次和路线
INSERT INTO trains (train_number, train_type, departure_station_id, arrival_station_id, departure_time, arrival_time, journey_time_minutes, total_seats, available_seats, status, departure_date) VALUES
('G1', '高铁', 1, 2, '08:00:00', '12:30:00', 270, 500, 450, 'ACTIVE', '2023-12-01'),
('G2', '高铁', 2, 1, '13:00:00', '17:30:00', 270, 500, 500, 'ACTIVE', '2023-12-01'),
('G3', '高铁', 1, 3, '09:00:00', '15:00:00', 360, 500, 480, 'ACTIVE', '2023-12-01'),
('G4', '高铁', 3, 1, '16:00:00', '22:00:00', 360, 500, 490, 'ACTIVE', '2023-12-01'),
('G5', '高铁', 2, 5, '08:30:00', '10:30:00', 120, 500, 500, 'ACTIVE', '2023-12-01'),
('G6', '高铁', 5, 2, '11:00:00', '13:00:00', 120, 500, 470, 'ACTIVE', '2023-12-01'),
('G7', '高铁', 3, 4, '10:00:00', '11:30:00', 90, 600, 600, 'ACTIVE', '2023-12-01'),
('G8', '高铁', 4, 3, '14:00:00', '15:30:00', 90, 600, 550, 'ACTIVE', '2023-12-01'),
('G9', '高铁', 1, 6, '07:30:00', '10:30:00', 180, 500, 460, 'ACTIVE', '2023-12-01'),
('G10', '高铁', 6, 1, '11:30:00', '14:30:00', 180, 500, 490, 'ACTIVE', '2023-12-01'),
('G11', '高铁', 5, 7, '09:30:00', '15:30:00', 360, 500, 475, 'ACTIVE', '2023-12-01'),
('G12', '高铁', 7, 5, '07:00:00', '13:00:00', 360, 500, 485, 'ACTIVE', '2023-12-01'),
('G13', '高铁', 8, 9, '10:30:00', '14:30:00', 240, 500, 495, 'ACTIVE', '2023-12-01'),
('G14', '高铁', 9, 8, '15:30:00', '19:30:00', 240, 500, 500, 'ACTIVE', '2023-12-01'),
('G15', '高铁', 2, 10, '10:15:00', '14:45:00', 270, 500, 470, 'ACTIVE', '2023-12-01'),
('G16', '高铁', 10, 2, '15:30:00', '20:00:00', 270, 500, 480, 'ACTIVE', '2023-12-01'),
('D1', '动车', 3, 4, '08:30:00', '10:00:00', 90, 600, 580, 'ACTIVE', '2023-12-01'),
('D2', '动车', 4, 3, '11:00:00', '12:30:00', 90, 600, 590, 'ACTIVE', '2023-12-01'),
('D3', '动车', 5, 6, '09:15:00', '10:45:00', 90, 600, 600, 'ACTIVE', '2023-12-01'),
('D4', '动车', 6, 5, '13:00:00', '14:30:00', 90, 600, 570, 'ACTIVE', '2023-12-01'),
('T1', '特快', 1, 10, '07:00:00', '19:00:00', 720, 800, 750, 'ACTIVE', '2023-12-01'),
('T2', '特快', 10, 1, '08:00:00', '20:00:00', 720, 800, 780, 'ACTIVE', '2023-12-01'),
('K1', '快速', 11, 12, '20:00:00', '06:00:00', 600, 1000, 950, 'ACTIVE', '2023-12-01'),
('K2', '快速', 12, 11, '21:00:00', '07:00:00', 600, 1000, 980, 'ACTIVE', '2023-12-01'),
('Z1', '直达', 1, 13, '19:00:00', '07:00:00', 720, 600, 550, 'ACTIVE', '2023-12-01'),
('Z2', '直达', 13, 1, '20:00:00', '08:00:00', 720, 600, 590, 'ACTIVE', '2023-12-01');

-- 插入一些预订记录，使系统看起来更真实
INSERT INTO tickets (user_id, train_id, departure_station_id, arrival_station_id, seat_type, seat_number, price, ticket_status, purchase_time, departure_date, passenger_name, passenger_id_card) VALUES
(3, 1, 1, 2, '商务座', '1A', 1800.50, 'CONFIRMED', '2023-11-30 10:00:00', '2023-12-01 08:00:00', '张三', '333333333333333333'),
(4, 3, 1, 3, '一等座', '3C', 980.00, 'CONFIRMED', '2023-11-30 11:30:00', '2023-12-01 09:00:00', '李四', '444444444444444444'),
(5, 7, 3, 4, '二等座', '12B', 250.50, 'CONFIRMED', '2023-11-30 14:15:00', '2023-12-01 10:00:00', '王五', '555555555555555555'),
(6, 9, 1, 6, '二等座', '8D', 450.00, 'CONFIRMED', '2023-11-30 09:45:00', '2023-12-01 07:30:00', '赵六', '666666666666666666'),
(7, 15, 2, 10, '一等座', '5A', 760.80, 'CONFIRMED', '2023-11-30 16:20:00', '2023-12-01 10:15:00', '钱七', '777777777777777777'),
(3, 5, 2, 5, '商务座', '2A', 580.00, 'CONFIRMED', '2023-11-30 13:00:00', '2023-12-01 08:30:00', '张三', '333333333333333333');