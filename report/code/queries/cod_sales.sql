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