CREATE DATABASE qa;
USE qa;
CREATE TABLE countries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  country_name VARCHAR (100),
  country_code VARCHAR (20)
);
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_name VARCHAR (100) NOT NULL,
  user_password VARCHAR (100) NOT NULL,
  user_email VARCHAR (100),
  user_phone VARCHAR (100),
  country_id INT NOT NULL,
  user_datetime DATETIME,
  is_del INT DEFAULT(0),
  user_nickname VARCHAR (100),
  FOREIGN KEY (country_id) REFERENCES countries (id)
);
CREATE TABLE questions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  question_title VARCHAR (100) UNIQUE KEY,
  question_details TEXT,
  question_datetime DATETIME,
  user_id INT NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users (id)
);
CREATE TABLE question_images (
  id INT AUTO_INCREMENT PRIMARY KEY,
  question_id INT,
  question_image LONGTEXT,
  FOREIGN KEY (question_id) REFERENCES questions (id)
);
CREATE TABLE answers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  answer_content TEXT,
  answer_datetime DATETIME,
  question_id INT NOT NULL,
  user_id INT NOT NULL,
  FOREIGN KEY (question_id) REFERENCES questions (id),
  FOREIGN KEY (user_id) REFERENCES users (id)
);
CREATE TABLE answer_images (
  id INT AUTO_INCREMENT PRIMARY KEY,
  answer_id INT,
  answer_image LONGTEXT,
  FOREIGN KEY (answer_id) REFERENCES answers (id)
);
CREATE TABLE follows (
  id INT AUTO_INCREMENT PRIMARY KEY,
  follower_id INT,
  followee_id INT,
  FOREIGN KEY (follower_id) REFERENCES users (id),
  FOREIGN KEY (followee_id) REFERENCES users (id)
);
INSERT INTO countries (country_name, country_code)
VALUES
("China", "86");
