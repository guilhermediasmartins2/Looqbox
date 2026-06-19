-- What are the 10 most expensive products in the company?

SELECT *
FROM `looqbox-challenge`.data_product dp 
ORDER BY dp.PRODUCT_VAL  DESC
LIMIT 10;

-- What sections do the 'BEBIDAS' and 'PADARIA' departments have?

SELECT 
	DISTINCT(dp.DEP_NAME) ,
	dp.SECTION_NAME 
FROM `looqbox-challenge`.data_product dp 
WHERE dp.DEP_NAME IN ('BEBIDAS', 'PADARIA')
ORDER BY dp.DEP_NAME ;

-- What was the total sale of products (in $) of each Business Area in the first quarter of 2019?

SELECT 
	dsc.BUSINESS_NAME, 
	SUM(dps.SALES_VALUE)AS 'TOTAL SALES VALUE $',
	sum(dps.SALES_QTY )AS 	'TOTAL SALES QTY'
FROM `looqbox-challenge`.data_product_sales dps
LEFT JOIN `looqbox-challenge`.data_store_cad dsc   ON dps.STORE_CODE  = dsc.STORE_CODE
WHERE dps.`DATE` BETWEEN '2019-01-01' AND '2019-03-31'
GROUP BY dsc.BUSINESS_NAME ;

