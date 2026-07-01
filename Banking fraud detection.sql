create database new_banking;
DROP TABLE IF EXISTS banking_fraud;
use new_banking;
select * from banking_fraud;

#Total number of transactions
SELECT COUNT(*) AS Total_Transactions
FROM banking_fraud;

#Average transaction amount
SELECT AVG('Transaction Amount') AS Avg_Transaction
FROM banking_fraud;

SELECT Country,
COUNT(*) AS Total_Transactions
FROM banking_fraud
GROUP BY Country
ORDER BY ('Total Transactions') DESC;

#Top cities by transaction
SELECT City,
COUNT(*) AS Transactions
FROM banking_fraud
GROUP BY City
ORDER BY Transactions DESC;

#Top 10 highest transaction amounts
SELECT *
FROM banking_fraud
ORDER BY (`Transaction Amount`) DESC
LIMIT 10;

#Countries with highest fraud
SELECT Country,
COUNT(*) AS Fraud_Count
FROM banking_fraud
WHERE (`Is Fraud`)=1
GROUP BY Country
ORDER BY Fraud_Count DESC;

SELECT Country,
ROUND(SUM(`Is Fraud`)*100.0/COUNT(*),2) AS Fraud_Rate
FROM banking_fraud
GROUP BY Country
ORDER BY Fraud_Rate DESC;

#Cities with most fraud transactions
select City,Count(*) as fraud_transactions from banking_fraud
WHERE (`Is Fraud`)=1
group by City
order by fraud_transactions desc;

SELECT `Hour Of Day`,
COUNT(*) AS Fraud_Count
FROM banking_fraud
WHERE (`Is Fraud`)=1
GROUP BY `Hour Of Day`
ORDER BY Fraud_Count DESC;

#Frauds after recent PIN changes
SELECT
COUNT(*) AS Fraud_Count
FROM banking_fraud
WHERE `Is Fraud`=1
AND `Pin Changed Recently`=1;

SELECT Country,
COUNT(*) AS Fraud_Count,
DENSE_RANK() OVER(ORDER BY COUNT(*) DESC) AS Country_Rank
FROM banking_fraud
WHERE `Is Fraud`=1
GROUP BY Country;