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