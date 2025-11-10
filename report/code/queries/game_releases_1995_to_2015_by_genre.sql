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