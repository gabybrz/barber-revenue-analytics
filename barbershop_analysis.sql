-- Total recorded payments
SELECT SUM(total_amount) AS total_payments
FROM transactions;

-- Total payments by payment method
SELECT payment_method,
       SUM(total_amount) AS total_payments
FROM transactions
GROUP BY payment_method
ORDER BY total_payments DESC;

-- Weekly total payments
SELECT week_ending,
       SUM(total_amount) AS weekly_payments
FROM transactions
GROUP BY week_ending
ORDER BY week_ending

--Total barber revenue
SELECT SUM(total_amount) AS total_revenue
FROM transactions
WHERE transaction_category='Barber Service'

--Barber revenue by payment method
SELECT SUM(total_amount) AS total_revenue,
       payment_method
FROM transactions
WHERE transaction_category='Barber Service'
GROUP BY payment_method
ORDER BY total_revenue DESC;

--Weekly barber revenue
SELECT SUM (total_amount) AS total_revenue,
week_ending
FROM transactions
WHERE transaction_category= 'Barber Service'
GROUP BY week_ending
ORDER BY week_ending ASC;

--Total tips earned
SELECT SUM (tip_amount)
FROM transactions
WHERE transaction_category= 'Barber Service';

-- Total barber service transactions
SELECT COUNT (*) AS total_transactions
FROM transactions
WHERE transaction_category='Barber Service';

--Average revenue per transaction
SELECT ROUND(AVG(total_amount),2) AS average_revenue
FROM transactions
WHERE transaction_category='Barber Service';

--Barber revenue KPI summary
SELECT SUM(total_amount) AS total_revenue,
SUM(tip_amount)AS total_tips,
COUNT (payment_id)AS amount_transactions,
ROUND(AVG(total_amount),2) AS avg_revenue
FROM transactions
WHERE transaction_category ='Barber Service';

--Average tip per transaction
SELECT ROUND(AVG(tip_amount),2) AS average_tip
FROM transactions
WHERE transaction_category='Barber Service';

--Daily barber revenue
SELECT payment_date,
SUM(total_amount) AS daily_revenue
FROM transactions
WHERE transaction_category='Barber Service'
GROUP BY payment_date
ORDER BY payment_date ASC;

--Daily barber transaction count
SELECT COUNT (payment_id)AS daily_transactions, 
payment_date
FROM transactions
WHERE transaction_category='Barber Service'
GROUP BY payment_date
ORDER BY payment_date ASC;

--Daily barber revenue and transaction count
SELECT payment_date,
COUNT (payment_id) AS daily_transactions,
SUM (total_amount) AS daily_revenue
FROM transactions
WHERE transaction_category='Barber Service'
GROUP BY payment_date
order by payment_date ASC;

--Highest earning day
SELECT payment_date,
SUM (total_amount) AS total_revenue
FROM transactions
WHERE transaction_category='Barber Service'
GROUP BY payment_date
ORDER BY total_revenue DESC
LIMIT 1;

--Lowest earning day 
SELECT payment_date,
SUM (total_amount) AS total_revenue
FROM transactions
WHERE transaction_category='Barber Service'
GROUP BY payment_date
ORDER BY total_revenue ASC
LIMIT 1;

--Average revenue by payment method
SELECT payment_method,
ROUND (AVG(total_amount),2) AS average_revenue
FROM transactions
WHERE transaction_category='Barber Service'
GROUP BY payment_method
ORDER BY average_revenue DESC;

--Tip percentage by payment method
SELECT payment_method,
ROUND (SUM(tip_amount)/SUM(service_amount)*100,2) AS tip_percentage
FROM transactions
WHERE transaction_category='Barber Service'
GROUP BY payment_method
ORDER BY tip_percentage DESC;

