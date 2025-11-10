-- Compares sales of the same game across multiple consoles and regions
CREATE VIEW Game_Sales_Overview AS
SELECT 
	g.game_id, 
    g.game_name, 
    g.genre,
    c.console_id, 
    c.console_name,
    gr.release_year,
    na.sales AS na_sales,
    eu.sales AS eu_sales,
    jp.sales AS jp_sales,
    ot.sales AS other_sales,
    gs.sales AS global_sales,
    gs.sales_rank AS global_rank
FROM Game_Releases gr
JOIN Games g ON gr.game_id = g.game_id
JOIN Global_Game_Sales gs ON gr.game_id = gs.game_id AND gr.console_id = gs.console_id
JOIN Consoles c ON gr.console_id = c.console_id
LEFT JOIN Regional_Game_Sales na ON na.game_id = gr.game_id AND na.console_id = gr.console_id AND na.region = "NA"
LEFT JOIN Regional_Game_Sales eu ON eu.game_id = gr.game_id AND eu.console_id = gr.console_id AND eu.region = "EU"
LEFT JOIN Regional_Game_Sales jp ON jp.game_id = gr.game_id AND jp.console_id = gr.console_id AND jp.region = "JP"
LEFT JOIN Regional_Game_Sales ot ON ot.game_id = gr.game_id AND ot.console_id = gr.console_id AND ot.region = "OTHER"
ORDER BY sales_rank, global_sales, game_name;

-- Compares sales by genre. Sorted by year and region
CREATE VIEW Sales_By_Genre AS
SELECT 
	g.genre,
    gr.release_year,
    r.region,
    SUM(r.sales) AS sales
FROM Games g
JOIN Game_Releases gr ON g.game_id = gr.game_id
LEFT JOIN Regional_Game_Sales r ON gr.game_id = r.game_id
GROUP BY g.genre, gr.release_year, r.region
HAVING gr.release_year IS NOT NULL AND sales IS NOT NULL
ORDER BY gr.release_year;

-- Takes the View_Sales_By_Genre and returns the global sales
CREATE VIEW Global_Sales_By_Genre AS
SELECT
    genre,
    release_year,
    SUM(sales) AS global_sales
FROM Sales_By_Genre;
GROUP BY genre, release_year

-- Compares genre sales by platform. Sorted by console name and region
CREATE VIEW Genre_Sales_By_Console AS
SELECT 
	g.genre,
    c.console_name,
    c.developer,
    r.region,
    SUM(r.sales) AS sales
FROM Games g
JOIN Game_Releases gr ON g.game_id = gr.game_id
JOIN Consoles c ON c.console_id = gr.console_id
LEFT JOIN Regional_Game_Sales r ON gr.game_id = r.game_id
GROUP BY g.genre, c.console_name, r.region
HAVING sales IS NOT NULL
ORDER BY c.console_name;

-- Compares console sales across regions
CREATE VIEW Console_Sales_Overview AS
SELECT 
	c.console_id,
    c.console_name,
    c.developer,
    c.generation,
    na.sales AS na_sales,
    eu.sales AS eu_sales,
    jp.sales AS jp_sales,
    ot.sales AS other_sales,
    gs.sales AS global_sales,
    gs.sales_rank AS global_rank
FROM Consoles c
JOIN Global_Console_Sales gs ON c.console_id = gs.console_id
LEFT JOIN Regional_Console_Sales na ON c.console_id = na.console_id AND na.region = "NA"
LEFT JOIN Regional_Console_Sales eu ON c.console_id = eu.console_id AND eu.region = "EU"
LEFT JOIN Regional_Console_Sales jp ON c.console_id = jp.console_id AND jp.region = "JP"
LEFT JOIN Regional_Console_Sales ot ON c.console_id = ot.console_id AND ot.region = "OTHER"
WHERE gs.sales_rank IS NOT NULL
ORDER BY sales_rank, global_sales, console_name;