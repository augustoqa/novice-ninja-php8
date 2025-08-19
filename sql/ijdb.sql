CREATE DATABASE `ijdb`;

CREATE USER 'ijdbuser'@'%' IDENTIFIED BY 'admin';
GRANT ALL PRIVILEGES ON `ijdb`.* TO 'ijdbuser'@'%';


USE `ijdb`;

CREATE TABLE `joke` (
    `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `joketext` TEXT,
    `jokedate` DATE NOT NULL
) DEFAULT CHARACTER SET utf8 ENGINE=InnoDB;


INSERT INTO  `joke`
SET `joketext` = 'A programmer was found dead in the shower. The instructions read: lather, rinse, repeat.',
    `jokedate` = '2021-10-29';


# Add column to the joke table
ALTER TABLE `joke` ADD COLUMN `authorid` INT;

# Create 'author' table
CREATE TABLE `author` (
    `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(255),
    `email` VARCHAR(255)
) DEFAULT CHARACTER SET utf8 ENGINE=InnoDB;

# Drop all rows from the 'joke' table
TRUNCATE TABLE `joke`;

# Adding authors to the database
# We specify the IDs so they're known when we add the jokes below.

INSERT INTO `author` SET
  `id` = 1,
  `name` = 'Kevin Yank',
  `email` = 'thatguy@kevinyank.com';

INSERT INTO `author` (`id`, `name`, `email`)
VALUES (2, 'Tom Butler', 'tom@r.je');

# Adding jokes to the database

INSERT INTO `joke` SET
  `joketext` = 'How many programmers does it take to screw in a lightbulb? None, it\'s a hardware problem.',
  `jokedate` = '2021-04-01',
  `authorid` = 1;

INSERT INTO `joke` (`joketext`, `jokedate`, `authorid`)
VALUES (
  'Why did the programmer quit his job? He didn\'t get arrays',
  '2021-04-01',
  1
);

INSERT INTO `joke` (`joketext`, `jokedate`, `authorid`)
VALUES (
  'Why was the empty array stuck outside? It didn\'t have any keys',
  '2021-04-01',
  2
);

DROP TABLE author;

CREATE TABLE author (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50),
  email VARCHAR(100),
  password VARCHAR(255)
) DEFAULT CHARACTER SET utf8mb4 ENGINE=InnoDB;

# password value: admin
INSERT INTO `author` (`name`, `email`, `password`)
VALUES 
  ('Kevin Yank', 'thatguy@kevinyank.com', '$2a$10$KYwItQF57di5y5xRb64/JerKorNwfdOUrTEH3bk5OWXv.PJb.nM/G'),
  ('Tom Butler', 'tom@r.je', '$2a$10$NlmyUUg8.pTGfQP1a9vS5OuNqrN97pE7N7nQFkYallAyGsZZ2qmue');

CREATE TABLE `ijdb`.`category` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(255) NULL,
    PRIMARY KEY (`id`)
);

INSERT INTO `category` (`name`) 
  VALUES ('programming jokes'), ('knock-knock jokes'), ('one-liners'), ('puns');

CREATE TABLE `ijdb`.`joke_category` (
  `jokeId` INT NOT NULL,
  `categoryId` INT NOT NULL,
  PRIMARY KEY (`jokeId`, `categoryId`)
);

ALTER TABLE author ADD COLUMN `permissions` INT(64) DEFAULT 0;

DROP TABLE author;
DROP TABLE category;
DROP TABLE joke_category;
DROP TABLE joke;

CREATE TABLE author (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50),
  email VARCHAR(100),
  password VARCHAR(255),
  permissions INT(64) DEFAULT 0
) DEFAULT CHARACTER SET utf8mb4 ENGINE=InnoDB;

CREATE TABLE `joke` (
    `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `joketext` TEXT,
    `jokedate` DATE NOT NULL,
    `authorid` INT
) DEFAULT CHARACTER SET utf8 ENGINE=InnoDB;

CREATE TABLE `ijdb`.`category` (
    `id` INT NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(255) NULL,
    PRIMARY KEY (`id`)
);

CREATE TABLE `ijdb`.`joke_category` (
  `jokeId` INT NOT NULL,
  `categoryId` INT NOT NULL,
  PRIMARY KEY (`jokeId`, `categoryId`)
);

# password value = admin
INSERT INTO author (name, email, password) VALUES ('Alice Johnson', 'alice@example.com', '$2y$10$9russnDaHccHfLu.f.IPqOt/2JXp7Dm.FSnOMyBYY9F3Rol9mOKtu');
INSERT INTO author (name, email, password) VALUES ('Bob Smith', 'bobsmith@example.com', '$2y$10$9russnDaHccHfLu.f.IPqOt/2JXp7Dm.FSnOMyBYY9F3Rol9mOKtu');
INSERT INTO author (name, email, password) VALUES ('Charlie Kim', 'charliek@example.com', '$2y$10$9russnDaHccHfLu.f.IPqOt/2JXp7Dm.FSnOMyBYY9F3Rol9mOKtu');
INSERT INTO author (name, email, password) VALUES ('Dana Lee', 'danalee@example.com', '$2y$10$9russnDaHccHfLu.f.IPqOt/2JXp7Dm.FSnOMyBYY9F3Rol9mOKtu');
INSERT INTO author (name, email, password) VALUES ('Evan Rogers', 'evanr@example.com', '$2y$10$9russnDaHccHfLu.f.IPqOt/2JXp7Dm.FSnOMyBYY9F3Rol9mOKtu');

INSERT INTO category (name) VALUES ('Science');
INSERT INTO category (name) VALUES ('Wordplay');
INSERT INTO category (name) VALUES ('Relationships');
INSERT INTO category (name) VALUES ('Dark Humor');
INSERT INTO category (name) VALUES ('Puns');
INSERT INTO category (name) VALUES ('Tech');

INSERT INTO joke (joketext, jokedate, authorid) VALUES ('Why don’t scientists trust atoms? Because they make up everything!', '2025-08-01', 1);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('Parallel lines have so much in common… it’s a shame they’ll never meet.', '2025-08-02', 2);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('I told my wife she was drawing her eyebrows too high. She looked surprised.', '2025-08-03', 1);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('I threw a boomerang a few years ago. I now live in constant fear.', '2025-08-03', 3);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('I’m reading a book on anti-gravity. It’s impossible to put down!', '2025-08-01', 4);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('I''m on a seafood diet. I see food and I eat it.', '2025-08-02', 5);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('Why don’t skeletons fight each other? They don’t have the guts.', '2025-08-03', 3);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('Did you hear about the mathematician who’s afraid of negative numbers? He’ll stop at nothing to avoid them.', '2025-08-04', 2);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('How do you organize a space party? You planet.', '2025-08-01', 1);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('Want to hear a construction joke? Oh… never mind, I’m still working on it.', '2025-08-01', 5);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('I told my computer I needed a break, and now it won’t stop sending me vacation ads.', '2025-08-04', 4);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('Never trust stairs — they’re always up to something.', '2025-08-02', 3);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('Why did the scarecrow win an award? He was outstanding in his field.', '2025-08-03', 2);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('What do you call fake spaghetti? An impasta.', '2025-08-01', 5);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('I used to play piano by ear, but now I use my hands.', '2025-08-02', 1);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('If a child refuses to sleep during nap time, are they guilty of resisting a rest?', '2025-08-03', 4);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('I couldn’t figure out why the baseball kept getting bigger. Then it hit me.', '2025-08-04', 5);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('What do you get when you cross a snowman and a vampire? Frostbite.', '2025-08-04', 1);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('What did the zero say to the eight? Nice belt!', '2025-08-02', 2);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('Time flies like an arrow. Fruit flies like a banana.', '2025-08-01', 3);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('My boss told me to have a good day... so I went home.', '2025-08-04', 2);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('The rotation of Earth really makes my day.', '2025-08-01', 1);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('Why did the computer get cold? It left its Windows open.', '2025-08-04', 4);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('I renamed my iPod The Titanic. It’s syncing now.', '2025-08-04', 4);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('I bought some shoes from a drug dealer. I don’t know what he laced them with, but I was tripping all day.', '2025-08-02', 5);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('Did you hear about the claustrophobic astronaut? He needed a little space.', '2025-08-03', 1);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('My wife accused me of being immature. I told her to get out of my fort.', '2025-08-02', 3);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('Light travels faster than sound, which is why some people appear bright until you hear them speak.', '2025-08-03', 2);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('What do you call a belt made out of watches? A waist of time.', '2025-08-01', 4);
INSERT INTO joke (joketext, jokedate, authorid) VALUES ('I would tell you a UDP joke, but you might not get it.', '2025-08-04', 5);

INSERT INTO joke_category (jokeId, categoryId) VALUES (1, 1);
INSERT INTO joke_category (jokeId, categoryId) VALUES (1, 2);
INSERT INTO joke_category (jokeId, categoryId) VALUES (2, 2);
INSERT INTO joke_category (jokeId, categoryId) VALUES (3, 3);
INSERT INTO joke_category (jokeId, categoryId) VALUES (4, 4);
INSERT INTO joke_category (jokeId, categoryId) VALUES (5, 1);
INSERT INTO joke_category (jokeId, categoryId) VALUES (6, 5);
INSERT INTO joke_category (jokeId, categoryId) VALUES (7, 4);
INSERT INTO joke_category (jokeId, categoryId) VALUES (8, 1);
INSERT INTO joke_category (jokeId, categoryId) VALUES (9, 1);
INSERT INTO joke_category (jokeId, categoryId) VALUES (10, 5);
INSERT INTO joke_category (jokeId, categoryId) VALUES (11, 6);
INSERT INTO joke_category (jokeId, categoryId) VALUES (12, 2);
INSERT INTO joke_category (jokeId, categoryId) VALUES (13, 5);
INSERT INTO joke_category (jokeId, categoryId) VALUES (14, 5);
INSERT INTO joke_category (jokeId, categoryId) VALUES (15, 2);
INSERT INTO joke_category (jokeId, categoryId) VALUES (16, 3);
INSERT INTO joke_category (jokeId, categoryId) VALUES (17, 2);
INSERT INTO joke_category (jokeId, categoryId) VALUES (18, 4);
INSERT INTO joke_category (jokeId, categoryId) VALUES (19, 2);
INSERT INTO joke_category (jokeId, categoryId) VALUES (20, 2);
INSERT INTO joke_category (jokeId, categoryId) VALUES (21, 3);
INSERT INTO joke_category (jokeId, categoryId) VALUES (22, 1);
INSERT INTO joke_category (jokeId, categoryId) VALUES (23, 6);
INSERT INTO joke_category (jokeId, categoryId) VALUES (24, 6);
INSERT INTO joke_category (jokeId, categoryId) VALUES (25, 4);
INSERT INTO joke_category (jokeId, categoryId) VALUES (26, 1);
INSERT INTO joke_category (jokeId, categoryId) VALUES (27, 3);
INSERT INTO joke_category (jokeId, categoryId) VALUES (28, 1);
INSERT INTO joke_category (jokeId, categoryId) VALUES (29, 2);
INSERT INTO joke_category (jokeId, categoryId) VALUES (30, 6);
