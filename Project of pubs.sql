USE pubs;
GO

/*=========================================================
Business Analysis Project - Pubs Database
 Osama Ashraf
=========================================================*/

----------------------------------------------------------
-- Question 1
-- Which publisher generated the highest total Year-To-Date sales?
----------------------------------------------------------

SELECT
    p.pub_name,
    SUM(t.ytd_sales) AS Total_YTD_Sales
FROM publishers p
JOIN titles t
    ON p.pub_id = t.pub_id
WHERE t.ytd_sales IS NOT NULL
GROUP BY p.pub_name
ORDER BY Total_YTD_Sales DESC;


----------------------------------------------------------
-- Question 2
-- What are the Top 10 best-selling books?
----------------------------------------------------------

SELECT TOP 10
    title,
    ytd_sales
FROM titles
WHERE ytd_sales IS NOT NULL
ORDER BY ytd_sales DESC;


----------------------------------------------------------
-- Question 3
-- Which books have never been sold?
----------------------------------------------------------

SELECT
    title,
    ytd_sales
FROM titles
WHERE ytd_sales IS NULL
   OR ytd_sales = 0;


----------------------------------------------------------
-- Question 4
-- Which stores purchased the highest quantity of books?
----------------------------------------------------------

SELECT
    s.stor_name,
    SUM(sa.qty) AS Total_Quantity
FROM stores s
JOIN sales sa
    ON s.stor_id = sa.stor_id
GROUP BY s.stor_name
ORDER BY Total_Quantity DESC;


----------------------------------------------------------
-- Question 5
-- Which publisher has published the largest number of books?
----------------------------------------------------------

SELECT
    p.pub_name,
    COUNT(t.title_id) AS Total_Books
FROM publishers p
JOIN titles t
    ON p.pub_id = t.pub_id
GROUP BY p.pub_name
ORDER BY Total_Books DESC;


----------------------------------------------------------
-- Question 6
-- What is the average price of books for each publisher?
----------------------------------------------------------

SELECT
    p.pub_name,
    AVG(t.price) AS Average_Price
FROM publishers p
JOIN titles t
    ON p.pub_id = t.pub_id
WHERE t.price IS NOT NULL
GROUP BY p.pub_name
ORDER BY Average_Price DESC;


----------------------------------------------------------
-- Question 7
-- Which publisher has the highest average book price?
----------------------------------------------------------

SELECT TOP 1
    p.pub_name,
    AVG(t.price) AS Average_Price
FROM publishers p
JOIN titles t
    ON p.pub_id = t.pub_id
WHERE t.price IS NOT NULL
GROUP BY p.pub_name
ORDER BY Average_Price DESC;


----------------------------------------------------------
-- Question 8
-- Which publishers have published more than 3 books?
----------------------------------------------------------

SELECT
    p.pub_name,
    COUNT(t.title_id) AS Total_Books
FROM publishers p
JOIN titles t
    ON p.pub_id = t.pub_id
GROUP BY p.pub_name
HAVING COUNT(t.title_id) > 3
ORDER BY Total_Books DESC;


----------------------------------------------------------
-- Question 9
-- Which books are priced above the average price?
----------------------------------------------------------

SELECT
    title,
    price
FROM titles
WHERE price >
(
    SELECT AVG(price)
    FROM titles
    WHERE price IS NOT NULL
)
ORDER BY price DESC;


----------------------------------------------------------
-- Question 10
-- Which books sold above the average sales?
----------------------------------------------------------

SELECT
    title,
    ytd_sales
FROM titles
WHERE ytd_sales >
(
    SELECT AVG(ytd_sales)
    FROM titles
    WHERE ytd_sales IS NOT NULL
)
ORDER BY ytd_sales DESC;


----------------------------------------------------------
-- Question 11
-- Which authors have written the largest number of books?
----------------------------------------------------------

SELECT
    CONCAT_WS(' ',a.au_fname,a.au_lname) AS Author_Name,
    COUNT(ta.title_id) AS Total_Books
FROM authors a
JOIN titleauthor ta
    ON a.au_id = ta.au_id
GROUP BY
    a.au_id,
    a.au_fname,
    a.au_lname
ORDER BY Total_Books DESC;


----------------------------------------------------------
-- Question 12
-- Which authors wrote books priced above average?
----------------------------------------------------------

SELECT DISTINCT
    CONCAT_WS(' ',a.au_fname,a.au_lname) AS Author_Name,
    t.title,
    t.price
FROM authors a
JOIN titleauthor ta
    ON a.au_id = ta.au_id
JOIN titles t
    ON ta.title_id = t.title_id
WHERE t.price >
(
    SELECT AVG(price)
    FROM titles
    WHERE price IS NOT NULL
)
ORDER BY t.price DESC;


----------------------------------------------------------
-- Question 13
-- What is the average price of books for each author?
----------------------------------------------------------

SELECT
    CONCAT_WS(' ',a.au_fname,a.au_lname) AS Author_Name,
    AVG(t.price) AS Average_Book_Price
FROM authors a
JOIN titleauthor ta
    ON a.au_id = ta.au_id
JOIN titles t
    ON ta.title_id = t.title_id
WHERE t.price IS NOT NULL
GROUP BY
    a.au_id,
    a.au_fname,
    a.au_lname
ORDER BY Average_Book_Price DESC;


----------------------------------------------------------
-- Question 14
-- Which books have multiple authors?
----------------------------------------------------------

SELECT
    t.title,
    COUNT(ta.au_id) AS Number_Of_Authors
FROM titles t
JOIN titleauthor ta
    ON t.title_id = ta.title_id
GROUP BY
    t.title
HAVING COUNT(ta.au_id) > 1
ORDER BY Number_Of_Authors DESC;


----------------------------------------------------------
-- Question 15
-- Which books generated the highest estimated business value?
----------------------------------------------------------

SELECT
    title,
    price,
    ytd_sales,
    (price * ytd_sales) AS Business_Value
FROM titles
WHERE price IS NOT NULL
  AND ytd_sales IS NOT NULL
ORDER BY Business_Value DESC;
