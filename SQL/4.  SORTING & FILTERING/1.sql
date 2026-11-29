CREATE TABLE IF NOT EXISTS book(
book_id INTERGER PRIMARY KEY,
title TEXT NOT NULL,
genre TEXT NOT NULL,
rating real NOT NULL,
pages INTEGER NOT NULL,
pub_year INTEGER NOT NULL
);

INSERT INTO book VALUES
(1, 'Dragon Quest', ' Fantasy', 9.2, 312, 2021),
(2, 'Code wizards', ' Sci-fi', 8.5, 280, 2020),
(3, 'ocean deep', ' Adventure', 7.8, 195, 2022),
(4, 'star Rangers', ' Fantasy', 7.8, 340, 2019),
(5, 'Foresyts secrets', ' Fantasy', 9.5, 228, 2023),
(6, 'Robot city', 'Sci-fi', 8.1, 260, 2021),
(7, 'Time jumper', ' Adventure', 7.2, 175, 2022),
(8, 'Magic academy', ' Fantasy', 8.9, 398, 2020),
(9, 'Lost Kingdom', ' Fantasy', 9.0, 290, 2018),
(10, 'Galaxy war', 'Sci-fi', 7.5, 420, 2023),
(11, 'Hidden treasure', ' Fantasy', 9.1, 210, 2019),
(12, 'The last planet', 'Sci-fi', 8.3, 350, 2022),
(13, 'Mystic river', ' Adventure', 8.8, 310, 2024),
(14, 'Desert storm', ' Sci-fi', 9.4, 240, 2020),
(15, 'Futre world', ' Fantasy', 7.6, 300, 2024),
(16, 'Shadow hunters', ' Fantasy', 8.0, 380, 2021),
(17, 'Mountain escape', ' Adventure', 8.7, 190, 2023),
(18, 'cyber dream', 'Sci-fi', 7.9, 275, 2018),
(19, 'Enchanted forest', ' Fantasy', 8.6, 330, 2022),
(20, 'Island mystery', 'Adventure', 8.4, 220, 2024);

SELECT * FROM book;

SELECT title, rating FROM book
order by rating ASC;
SELECT title, rating FROM book
order by rating DESC;

SELECT title, rating FROM book
order by title ASC;
SELECT title, rating FROM book
order by title DESC;

SELECT title, genre, rating FROM book ORDER BY genre ASC, rating DESC;

SELECT title, rating FROM book ORDER BY rating DESC LIMIT 3;
 
SELECT title, pub_year FROM book ORDER BY pub_year ASC LIMIT 5;

SELECT genre, COUNT(*) AS book_count FROM book GROUP BY genre;

SELECT genre, SUM(pages) AS total_pages FROM book GROUP BY genre;


SELECT genre, AVG(rating) AS avg_rating 
FROM book
GROUP BY genre 
HAVING AVG(rating) >= 8.5;


