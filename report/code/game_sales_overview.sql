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