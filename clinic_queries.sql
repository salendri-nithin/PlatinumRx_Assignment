--clinic Management System
--Q1:Find the revenue we got from each sales channel in a given year?
SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY sales_channel;

--clinic Management System
--Q2:Find top 10 the most valuable customers for a given year?
SELECT 
    uid,
    SUM(amount) AS total_spent
FROM clinic_sales
WHERE strftime('%Y', datetime) = '2021'
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

--clinic Management System
--Q3:Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year
SELECT 
    strftime('%m', cs.datetime) AS month,
    SUM(cs.amount) AS revenue,
    SUM(e.amount) AS expense,
    SUM(cs.amount) - SUM(e.amount) AS profit,
    CASE 
        WHEN SUM(cs.amount) - SUM(e.amount) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM clinic_sales cs
JOIN expenses e ON cs.cid = e.cid
WHERE strftime('%Y', cs.datetime) = '2021'
GROUP BY strftime('%m', cs.datetime);

--clinic Management System
--Q4:For each city find the most profitable clinic for a given month
SELECT *
FROM (
    SELECT 
        c.city,
        c.cid,
        SUM(cs.amount) - SUM(e.amount) AS profit
    FROM clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    JOIN expenses e ON c.cid = e.cid
    WHERE strftime('%m', cs.datetime) = '11'
    GROUP BY c.city, c.cid
    ORDER BY profit DESC
) 
GROUP BY city;

--clinic Management System
--Q5:For each state find the second least profitable clinic for a given month
SELECT *
FROM (
    SELECT 
        c.state,
        c.cid,
        SUM(cs.amount) - SUM(e.amount) AS profit
    FROM clinics c
    JOIN clinic_sales cs ON c.cid = cs.cid
    JOIN expenses e ON c.cid = e.cid
    WHERE strftime('%m', cs.datetime) = '11'
    GROUP BY c.state, c.cid
    ORDER BY profit ASC
)
LIMIT 2;