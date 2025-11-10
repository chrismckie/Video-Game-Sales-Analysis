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