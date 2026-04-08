--1 the revenue we got from each sales channel in a given year 
SELECT clinic_sales.sales_channel,
SUM(clinic_sales.amount) AS total_revenue 
FROM clinic_sales 
WHERE YEAR(clinic_sales.datetime)=2021 
GROUP BY clinic_sales.sales_channel;

--2 Find top 10 the most valuable customers for a given year
SELECT clinic_sales.uid,
SUM(clinic_sales.amount) AS total_spend 
FROM clinic_sales 
WHERE YEAR(clinic_sales.datetime)=2021 
GROUP BY clinic_sales.uid
ORDER BY total_spend DESC 
LIMIT 10;

--3 Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year 
SELECT combined.month,
SUM(combined.revenue) AS total_revenue,
SUM(combined.expense) AS total_expense,
SUM(combined.revenue)-SUM(combined.expense) AS profit,
CASE 
    WHEN SUM(combined.revenue)-SUM(combined.expense) > 0 THEN 'Profit'
    ELSE 'Loss'
END AS status
FROM (
    SELECT MONTH(clinic_sales.datetime) AS month,
    SUM(clinic_sales.amount) AS revenue,
    0 AS expense 
    FROM clinic_sales 
    GROUP BY MONTH(clinic_sales.datetime)

    UNION ALL 

    SELECT MONTH(expenses.datetime) AS month,
    0 AS revenue,
    SUM(expenses.amount) AS expense 
    FROM expenses 
    GROUP BY MONTH(expenses.datetime)

) AS combined  
GROUP BY combined.month;

--4 For each city find the most profitable clinic for a given month 
SELECT clinics.cid,
clinics.city,
SUM(clinic_sales.amount) AS total_revenue
FROM clinic_sales 
JOIN clinics ON clinic_sales.cid=clinics.cid 
GROUP BY clinics.cid,clinics.city
ORDER BY clinics.city, total_revenue DESC;

--5 For each state find the second least profitable clinic for a given month 
SELECT clinics.cid,
clinics.state,
SUM(expenses.amount) AS total_expense 
FROM expenses 
JOIN clinics ON expenses.cid=clinics.cid 
GROUP BY clinics.cid,clinics.state
ORDER BY clinics.state, total_expense ASC;