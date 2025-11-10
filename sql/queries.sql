-- Queries involving the view Game_Sales_Overview
-- Compare regional and global sales of specific game across multiple consoles
SELECT
    game_name,
    console_name,
    release_year,
    na_sales,
    eu_sales,
    jp_sales,
    global_sales
FROM Game_Sales_Overview
WHERE game_name = "Grand Theft Auto V";

-- Compare the regional and global sales of games across a series
SELECT
    game_name,
    console_name,
    release_year,
    na_sales,
    eu_sales,
    jp_sales,
    global_sales
FROM Game_Sales_Overview
WHERE game_name LIKE "%mario%";

-- Compare the regional sales of game series specifically on PlayStation consoles
SELECT
    game_name,
    console_name,
    release_year,
    na_sales,
    eu_sales,
    jp_sales,
    other_sales
FROM Game_Sales_Overview
WHERE game_name LIKE "%call of duty%" AND console_name LIKE "%playstation%";

-- Find the best selling console of a game, along with the sales on that console
SELECT
    game_name,
    console_name AS sold_best_on,
    na_sales,
    release_year
FROM Game_Sales_Overview gs_outer
WHERE na_sales = (
	SELECT MAX(na_sales)
	FROM Game_Sales_Overview AS gs_inner
	WHERE gs_inner.game_name = gs_outer.game_name)
AND gs_outer.game_name LIKE "%call of duty%";

-- View the number of games in a genre were released per view, ordered by year
-- Use to compare the popularity of a single genre over time
SELECT 
	gr.release_year,
    g.genre,
    COUNT(*) AS games_released
FROM Games g
JOIN Game_Releases gr ON g.game_id = gr.game_id
GROUP BY g.genre, gr.release_year
HAVING gr.release_year IS NOT NULL
ORDER BY g.genre, gr.release_year;

-- Similar query, used to see how many shooter games were released per year
SELECT  
    gr.release_year,
    COUNT(*) AS shooter_games_released
FROM Games g
JOIN Game_Releases gr ON g.game_id = gr.game_id
GROUP BY g.genre, gr.release_year
HAVING gr.release_year IS NOT NULL AND g.genre = "Shooter"
ORDER BY gr.release_year;

-- Compare the global sales of Action and Role-Playing games between 1990 and 2015
SELECT * 
FROM Global_Sales_By_Genre
WHERE (genre = "Action" OR genre = "Role-Playing") 
AND (release_year BETWEEN 1990 AND 2015)
ORDER BY release_year, genre;

-- Compare the sales of Action and Role-Playing games between North American and Japan
SELECT
	na.genre,
    na.release_year,
    na.sales AS na_sales,
    jp.sales AS jp_sales
FROM Sales_By_Genre na
JOIN Sales_By_Genre jp 
	ON na.genre = jp.genre 
	AND na.release_year = jp.release_year
WHERE (na.genre = "Adventure" OR na.genre = "Role-Playing")
	AND (na.region = "NA" AND jp.region = "JP")
	AND (na.release_year BETWEEN 1995 AND 2015)
ORDER BY na.release_year, na.genre;

-- Same comparison, but adds Sports, Shooters, and Fighting genres
SELECT
	na.genre,
    na.release_year,
    na.sales AS na_sales,
    jp.sales AS jp_sales
FROM Sales_By_Genre na
JOIN Sales_By_Genre jp 
	ON na.genre = jp.genre 
	AND na.release_year = jp.release_year
WHERE (na.genre = "Shooter" 
		OR na.genre = "Adventure" 
		OR na.genre = "Role-Playing" 
        OR na.genre = "Sports"
        OR na.genre = "Fighting")
	AND (na.region = "NA" AND jp.region = "JP")
	AND (na.release_year BETWEEN 1995 AND 2015)
ORDER BY na.release_year, na.genre;

-- Same comparison of genres, but compares by console releases on Nintendo Wii, Playstation 3, and Xbox 360
SELECT
	na.genre,
    na.console_name,
    na.sales AS na_sales,
    jp.sales AS jp_sales
FROM Genre_Sales_By_Console na
JOIN Genre_Sales_By_Console jp 
	ON na.genre = jp.genre 
	AND na.console_name = jp.console_name
WHERE (na.genre = "Adventure" OR na.genre = "Role-Playing" 
		OR na.genre = "Sports" OR na.genre = "Fighting"
        OR na.genre = "Shooter")
	AND (na.region = "NA" AND jp.region = "JP")
    AND (na.console_name = "Nintendo Wii" 
		OR na.console_name = "Playstation 3"
        OR na.console_name = "Xbox 360")
ORDER BY na.console_name, na.genre;

-- Compare total console sales across genrations
SELECT 
	console_sales_outer.generation, 
    SUM(na_sales) AS na_sales,
    SUM(eu_sales) AS eu_sales,
    SUM(jp_sales) AS jp_sales,
    SUM(other_sales) AS other_sales,
    SUM(global_sales) AS total_sales,
    (SELECT console_name
		FROM Console_Sales_Overview console_sales_inner
        WHERE console_Sales_inner.generation = console_sales_outer.generation
        ORDER BY console_sales_inner.global_sales DESC
        LIMIT 1) AS best_selling_console
FROM Console_Sales_Overview console_sales_outer
GROUP BY generation
ORDER BY total_sales DESC;

-- Compares console sales grouped by developers across generations
SELECT 
	developer,
    generation,
	SUM(na_sales) AS na_sales,
    SUM(eu_sales) AS eu_sales,
    SUM(jp_sales) AS jp_sales,
    SUM(other_sales) AS other_sales,
    SUM(global_sales) AS total_sales
FROM Console_Sales_Overview
GROUP BY developer, generation
HAVING generation  > 3
ORDER BY developer, generation;

-- Compares the total sales of each genre across generations
SELECT 
    g.genre,
    c.generation,
    SUM(r.sales) AS total_sales
FROM Games g
JOIN Game_Releases gr ON g.game_id = gr.game_id
JOIN Consoles c ON gr.console_id = c.console_id
LEFT JOIN Regional_Game_Sales r ON gr.game_id = r.game_id AND gr.console_id = r.console_id
WHERE g.genre IN ('Adventure', 'Fighting', 'Role-Playing', 'Sports', 'Shooter')
GROUP BY g.genre, c.generation
ORDER BY g.genre, c.generation, total_sales DESC;