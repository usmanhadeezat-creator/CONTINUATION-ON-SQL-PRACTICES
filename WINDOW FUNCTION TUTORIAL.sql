--WINDOW FUNCTION

SELECT *
FROM sales_record

/*
--1. Rank provinces based on their total sales using RANK()

SELECT [PROVINCE], [SALES],
row_number() over(partition by [PROVINCE] ORDER BY [SALES] DESC) AS ROW_NUM,
RANK() over(partition by [PROVINCE] ORDER BY [SALES] DESC) AS RANK_NUM
FROM sales_record;


SELECT [PROVINCE], 
row_number() over(partition by [PROVINCE] ORDER BY SUM([SALES]) DESC) AS ROW_NUM,
RANK() over(partition by [PROVINCE] ORDER BY  SUM([SALES])  DESC) AS RANK_NUM
FROM sales_record
GROUP BY [PROVINCE];



--2. Rank product categories based on their avg sales using DENSE RANK().

SELECT [PRODUCT CATEGORY],
DENSE_RANK() OVER(PARTITION BY [PRODUCT CATEGORY] ORDER BY AVG([SALES]) DESC) AS DENSE_RANK_NUM
FROM sales_record
GROUP BY [PRODUCT CATEGORY];


SELECT [PRODUCT CATEGORY],[SALES],
DENSE_RANK() OVER(PARTITION BY [PRODUCT CATEGORY] ORDER BY [SALES] DESC) AS DENSE_RANK_NUM
FROM sales_record;


--3. Cal the running total of sales ordered by ORDER DATE.

WITH RUNNING_TOTAL AS
(
	SELECT 
		YEAR([ORDER DATE]) AS SALES_YEAR,
		MONTH([ORDER DATE]) AS SALES_MONTH,
		SUM([SALES]) AS TOTAL_SALES
	FROM sales_record
	GROUP BY
	YEAR([ORDER DATE]),
	MONTH([ORDER DATE])
) SELECT 
		SALES_YEAR,
		SALES_MONTH,
		TOTAL_SALES,
		SUM([TOTAL_SALES]) OVER(ORDER BY SALES_YEAR, SALES_MONTH) AS RUNNING_TOTAL
	FROM  RUNNING_TOTAL 
ORDER BY SALES_YEAR, SALES_MONTH;


--4. Rank customer segments based on their total sales using ROW-NUMBER.

SELECT [CUSTOMER SEGMENT],[SALES],
ROW_NUMBER() OVER(PARTITION BY  [CUSTOMER SEGMENT]  ORDER BY [SALES]) AS ROW_NUM
FROM sales_record;


SELECT [CUSTOMER SEGMENT],[SALES],
ROW_NUMBER() OVER(PARTITION BY  [CUSTOMER SEGMENT]  ORDER BY [SALES]) AS ROW_NUM,
RANK() OVER(PARTITION BY  [CUSTOMER SEGMENT]  ORDER BY [SALES]) AS RANK_NUM,
DENSE_RANK() OVER(PARTITION BY  [CUSTOMER SEGMENT]  ORDER BY [SALES]) AS D_RANK_NUM
FROM sales_record;
*/



--5. Cal each province's % contribution to total company sales using a window function
--6. Find the top 3 product sub_categories based on total sales.