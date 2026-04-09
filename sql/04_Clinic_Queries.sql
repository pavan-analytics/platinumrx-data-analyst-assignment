1. Find the revenue we got from each sales channel in a given year
SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic.clinic_sales
WHERE EXTRACT(YEAR FROM datetime) = 2021
GROUP BY sales_channel;

2. Find top 10 the most valuable customers for a given year
SELECT 
    c.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic.clinic_sales cs
JOIN clinic.customer c 
    ON cs.uid = c.uid
WHERE EXTRACT(YEAR FROM cs.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;

3. Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year
WITH clinic_profit AS (
    SELECT 
        c.city,
        c.cid,
        c.clinic_name,
        SUM(cs.amount) - COALESCE(SUM(e.amount), 0) AS profit
    FROM clinic.clinics c
    LEFT JOIN clinic.clinic_sales cs 
        ON c.cid = cs.cid 
        AND DATE_TRUNC('month', cs.datetime) = '2021-11-01'
    LEFT JOIN clinic.expenses e 
        ON c.cid = e.cid 
        AND DATE_TRUNC('month', e.datetime) = '2021-11-01'
    GROUP BY c.city, c.cid, c.clinic_name
),
ranked AS (
    SELECT *,
        RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM clinic_profit
)
SELECT *
FROM ranked
WHERE rnk = 1;

4. For each city find the most profitable clinic for a given month
WITH revenue AS (
    SELECT cid, SUM(amount) AS revenue
    FROM clinic.clinic_sales
    WHERE DATE_TRUNC('month', datetime) = '2021-11-01'
    GROUP BY cid
),
expense AS (
    SELECT cid, SUM(amount) AS expense
    FROM clinic.expenses
    WHERE DATE_TRUNC('month', datetime) = '2021-11-01'
    GROUP BY cid
),
profit_calc AS (
    SELECT 
        c.city,
        c.cid,
        c.clinic_name,
        COALESCE(r.revenue,0) - COALESCE(e.expense,0) AS profit
    FROM clinic.clinics c
    LEFT JOIN revenue r ON c.cid = r.cid
    LEFT JOIN expense e ON c.cid = e.cid
)
SELECT *
FROM (
    SELECT *,
        RANK() OVER (PARTITION BY city ORDER BY profit DESC) AS rnk
    FROM profit_calc
) t
WHERE rnk = 1;

5. For each state find the second least profitable clinic for a given month
WITH revenue AS (
    SELECT cid, SUM(amount) AS revenue
    FROM clinic.clinic_sales
    WHERE DATE_TRUNC('month', datetime) = '2021-11-01'
    GROUP BY cid
),
expense AS (
    SELECT cid, SUM(amount) AS expense
    FROM clinic.expenses
    WHERE DATE_TRUNC('month', datetime) = '2021-11-01'
    GROUP BY cid
),
profit_calc AS (
    SELECT 
        c.state,
        c.cid,
        c.clinic_name,
        COALESCE(r.revenue,0) - COALESCE(e.expense,0) AS profit
    FROM clinic.clinics c
    LEFT JOIN revenue r ON c.cid = r.cid
    LEFT JOIN expense e ON c.cid = e.cid
),
ranked AS (
    SELECT *,
        RANK() OVER (PARTITION BY state ORDER BY profit ASC) AS rnk
    FROM profit_calc
)
SELECT *
FROM ranked
WHERE rnk = 2;