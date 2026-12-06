CREATE TABLE IF NOT EXISTS Restuarant(
    res_id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    neighborhood TEXT NOT NULL,
    cuisine TEXT NOT NULL,
    review REAL,
    price TEXT,
    health TEXT
    );

    INSERT into Restuarant
    (name, neighborhood, cuisine, review, price, health)
    VALUES
    ('Peter', 'Brooklyn', 'steak', 4.4, '$$$$','A'),
    ('Jongro', 'Midtown', 'Korean', 3.5, '$$','A'),
    ('pocha', 'Midtown', 'Pizza', 4.0, '$$$','B'),
    ('Lighthouse', 'Queens', 'Chinese', 3.9, '$','A'),
    ('Minca', 'Downtown', 'American', 4.6, '$$$',''),
    ('Marea', 'chinatown', 'Chinese', 3.0, '$$',''),
    ('Dirty Candy', 'Uptown', 'Italian', 4.9, '$$$$','B'),
    ('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, '$$','A'),
    ('Golden Unicorn', 'Uptown', 'Italian', 3.8, '$$','A');

    SELECT * FROM Restuarant;
    
    SELECT DISTINCT neighborhood FROM Restuarant;

    SELECT DISTINCT cuisine FROM Restuarant;

    SELECT * 
    FROM Restuarant 
    WHERE cuisine = 'Chinese';

    SELECT * FROM Restuarant
    WHERE REVIEW >= 4.0;

    SELECT * FROM Restuarant
    WHERE cuisine = 'Italian' AND price IN ('$$','$$$');

    SELECT * FROM Restuarant
    WHERE price = '$$$';

    SELECT * FROM Restuarant 
    WHERE name LIKE '%Candy%';

    SELECT * FROM Restuarant
    WHERE neighborhood IN ('Midtown', 'Downtown', 'Chinatown');

   
    SELECT * FROM Restuarant 
    WHERE health = ''
    OR health IS NULL;

    SELECT * FROM Restuarant 
    ORDER BY review DESC
    LIMIT 4;

    SELECT COUNT(*) AS total_restaurants
    FROM Restuarant;

    SELECT ROUND(AVG(review)) AS average_review
    FROM Restuarant;

    SELECT cuisine, COUNT(*) AS Total
    FROM Restuarant
    GROUP BY cuisine
    ORDER BY Total DESC;

    SELECT neighborhood, COUNT(*) AS Total
    FROM Restuarant
    GROUP BY neighborhood   
    ORDER BY Total DESC;

    SELECT name, cuisine, neighborhood, review
    FROM Restuarant
    ORDER BY review DESC
    LIMIT 1;

    SELECT * FROM Restuarant 
    WHERE health = 'A';

    SELECT * 
    FROM Restuarant
    ORDER BY 
        CASE price
            WHEN '$' THEN 1
            WHEN '$$' THEN 2
            WHEN '$$$' THEN 3
            WHEN '$$$$' THEN 4
        END DESC;

    SELECT 
        COUNT(*) AS total_restaurants,
        COUNT(DISTINCT neighborhood) AS total_neighborhoods,
        COUNT(DISTINCT cuisine) AS total_cuisines,
        ROUND(AVG(review), 2) AS average_review,
        MAX(review) AS highest_review,
        MIN(review) AS lowest_review
    FROM Restuarant;



