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