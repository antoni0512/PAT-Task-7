
---

# What your `imdb.sql` should include
Use one clean SQL file like this:

```sql
CREATE DATABASE imdb;
USE imdb;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    release_year INT,
    description TEXT
);

CREATE TABLE media (
    media_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    media_type ENUM('image', 'video') NOT NULL,
    media_url VARCHAR(255) NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE movie_genres (
    movie_id INT NOT NULL,
    genre_id INT NOT NULL,
    PRIMARY KEY (movie_id, genre_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    user_id INT NOT NULL,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    review_text TEXT,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE artists (
    artist_id INT AUTO_INCREMENT PRIMARY KEY,
    artist_name VARCHAR(200) NOT NULL
);

CREATE TABLE skills (
    skill_id INT AUTO_INCREMENT PRIMARY KEY,
    skill_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE artist_skills (
    artist_id INT NOT NULL,
    skill_id INT NOT NULL,
    PRIMARY KEY (artist_id, skill_id),
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id),
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id)
);

CREATE TABLE artist_movie_roles (
    artist_id INT NOT NULL,
    movie_id INT NOT NULL,
    role_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (artist_id, movie_id, role_name),
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

INSERT INTO users (username, email) VALUES
('dharshini', 'dharshini@gmail.com'),
('surekha', 'surekha@gmail.com');

INSERT INTO movies (title, release_year, description) VALUES
('Inception', 2010, 'Sci-fi thriller'),
('Avengers', 2012, 'Superhero movie');

INSERT INTO media (movie_id, media_type, media_url) VALUES
(1, 'image', 'inception_poster.jpg'),
(1, 'video', 'inception_trailer.mp4'),
(2, 'image', 'avengers_poster.jpg');

INSERT INTO genres (genre_name) VALUES
('Action'),
('Sci-Fi'),
('Drama');

INSERT INTO movie_genres (movie_id, genre_id) VALUES
(1, 2),
(1, 1),
(2, 1);

INSERT INTO reviews (movie_id, user_id, rating, review_text) VALUES
(1, 1, 5, 'Excellent movie'),
(1, 2, 4, 'Great visuals'),
(2, 1, 5, 'Very entertaining');

INSERT INTO artists (artist_name) VALUES
('Leonardo DiCaprio'),
('Christopher Nolan');

INSERT INTO skills (skill_name) VALUES
('Acting'),
('Directing'),
('Producing');

INSERT INTO artist_skills (artist_id, skill_id) VALUES
(1, 1),
(2, 2),
(2, 3);

INSERT INTO artist_movie_roles (artist_id, movie_id, role_name) VALUES
(1, 1, 'Actor'),
(2, 1, 'Director'),
(2, 1, 'Producer');

SHOW TABLES;
DESC users;
DESC movies;
DESC media;
DESC genres;
DESC movie_genres;
DESC reviews;
DESC artists;
DESC skills;
DESC artist_skills;
DESC artist_movie_roles;

SELECT * FROM users;
SELECT * FROM movies;
SELECT * FROM media;
SELECT * FROM genres;
SELECT * FROM movie_genres;
SELECT * FROM reviews;
SELECT * FROM artists;
SELECT * FROM skills;
SELECT * FROM artist_skills;
SELECT * FROM artist_movie_roles;