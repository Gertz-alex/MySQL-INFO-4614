Drop DATABASE IF EXISTS `project_db`;

CREATE DATABASE `project_db`;

USE `project_db`;

DROP TABLE IF EXISTS `rides`;
DROP TABLE IF EXISTS `riders`;
DROP TABLE IF EXISTS `drivers`;


CREATE TABLE `drivers` ( 
    `driver_id` INT NOT NULL,
    `name` VARCHAR(64) NOT NULL,
    `car_capacity` INT NOT NULL,
    `vehicle` VARCHAR(64) NOT NULL,
    PRIMARY KEY (`driver_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1016 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


INSERT INTO `drivers` (driver_id, name, car_capacity, vehicle) VALUES 
(1, 'Alex', 4, 'Subaru Outback'),
(2, 'Maya', 3, 'Toyota RAV4'), 
(3, 'Jordan', 5, 'Honda Pilot'), 
(4, 'Chris', 2, 'Jeep Wrangler'), 
(5, 'Taylor', 4, 'Ford Escape');





CREATE TABLE `riders` (
    `rider_id` INT NOT NULL,
    `name` VARCHAR(64) NOT NULL,
    `skill_level` VARCHAR(32) NOT NULL,
    `gear` VARCHAR(32) NOT NULL,
    PRIMARY KEY (`rider_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1016 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


INSERT INTO `riders` (rider_id, name, skill_level, gear) VALUES 
(101, 'Sam',     'Beginner',     'Ski'),
(102, 'Emma',    'Intermediate', 'Snowboard'),
(103, 'Noah',    'Advanced',     'Ski'),
(104, 'Olivia',  'Beginner',     'Ski'),
(105, 'Lucas',   'Intermediate', 'Snowboard'),
(106, 'Ava',     'Advanced',     'Ski'),
(107, 'Ethan',   'Beginner',     'Snowboard'),
(108, 'Sophia',  'Intermediate', 'Ski'),
(109, 'Mason',   'Advanced',     'Ski'),
(110, 'Isabella','Beginner',     'Snowboard');


CREATE TABLE `rides` (
    `ride_id` INT NOT NULL,
    `driver_id` INT NOT NULL,
    `rider_id` INT NOT NULL,
    `resort` VARCHAR(32), 
    `ride_date` date NOT NULL,
    `price` DECIMAL(6,2) NOT NULL, 
    PRIMARY KEY (`ride_id`),
    KEY `fk_driver` (`driver_id`),
    KEY `fk_rider` (`rider_id`),
    CONSTRAINT `fk_driver` FOREIGN KEY (`driver_id`) REFERENCES `drivers` (`driver_id`),
    CONSTRAINT `fk_rider` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`rider_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1016 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


INSERT INTO `rides` (ride_id, driver_id, rider_id, resort, ride_date, price) VALUES
(1,  1, 101, 'Eldora',        '2026-02-01', 15.00),
(2,  1, 102, 'Eldora',        '2026-02-01', 15.00),
(3,  2, 103, 'Keystone',      '2026-02-02', 18.00),
(4,  2, 104, 'Keystone',      '2026-02-02', 18.00),
(5,  3, 105, 'Breckenridge',  '2026-02-03', 20.00),
(6,  3, 106, 'Breckenridge',  '2026-02-03', 20.00),
(7,  3, 107, 'Breckenridge',  '2026-02-03', 20.00),
(8,  4, 108, 'Eldora',        '2026-02-04', 12.00),
(9,  4, 109, 'Eldora',        '2026-02-04', 12.00),
(10, 5, 110, 'Winter Park',   '2026-02-05', 17.00);

