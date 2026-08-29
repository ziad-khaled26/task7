USE master;
GO

DROP DATABASE IF EXISTS MovieDB;
GO
CREATE DATABASE MovieDB;
GO
USE MovieDB;
GO

CREATE SCHEMA movie_schema;
GO

CREATE TABLE movie_schema.actor(
act_id INT PRIMARY KEY,
act_fname CHAR(20),
act_lname Char(20),
act_gender CHAR(1)
);

CREATE TABLE movie_schema.director(
dir_id INT PRIMARY KEY,
dir_fname CHAR(20),
dir_lname CHAR(20)
);

CREATE TABLE movie_schema.movie(
mov_id INT PRIMARY KEY,
mov_title CHAR(50),
mov_year INT,
mov_time INT,
mov_lang CHAR(50),
mov_dt_rel date,
mov_rel_country CHAR(5)
);

CREATE TABLE movie_schema.reviewer(
rev_id INT PRIMARY KEY,
rev_name CHAR(30)
);

CREATE TABLE movie_schema.genres(
gen_id INT PRIMARY KEY,
gen_title CHAR(20)
);

--bridge tables
CREATE TABLE movie_schema.rating(
mov_id INT,
rev_id INT,
rev_stars INT,
num_o_ratings INT,
FOREIGN KEY (mov_id) REFERENCES movie_schema.movie(mov_id),
FOREIGN KEY (rev_id) REFERENCES movie_schema.reviewer(rev_id)
);

CREATE TABLE movie_schema.movie_cast(
act_id INT,
mov_id INT,
[role] CHAR(30),
FOREIGN KEY (act_id) REFERENCES movie_schema.actor(act_id),
FOREIGN KEY (mov_id) REFERENCES movie_schema.movie(mov_id)
);

CREATE TABLE movie_schema.movie_genres(
mov_id INT,
gen_id INT,
FOREIGN KEY (mov_id) REFERENCES movie_schema.movie(mov_id),
FOREIGN KEY (gen_id) REFERENCES movie_schema.genres(gen_id)
);

CREATE TABLE movie_schema.movie_direction(
dir_id INT,
mov_id INT,
FOREIGN KEY (dir_id) REFERENCES movie_schema.director(dir_id),
FOREIGN KEY(mov_id) REFERENCES movie_schema.movie(mov_id));

