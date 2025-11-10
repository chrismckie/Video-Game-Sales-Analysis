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