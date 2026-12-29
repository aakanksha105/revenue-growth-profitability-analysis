-- Run from the project folder in DuckDB
CREATE OR REPLACE VIEW lines AS
SELECT s.*, p.Category, p.Family, s.Revenue - s.Cost AS profit
FROM read_csv_auto('data/Sales.csv') s
JOIN read_csv_auto('data/Product.csv') p USING (SKU);

SELECT count(*) AS line_count, count(distinct Invoice) AS orders,
round(sum(Revenue),2) AS sales, round(sum(profit),2) AS gross_profit FROM lines;

SELECT year(Date) AS yr, count(distinct Invoice) AS orders,
sum(Revenue) AS sales, sum(profit) AS gross_profit,
100 * sum(profit) / sum(Revenue) AS margin_pct
FROM lines WHERE year(Date) >= 2012 AND month(Date) <= 11 GROUP BY yr;

SELECT Category, Band, sum(Revenue) AS sales, sum(profit) AS gross_profit,
100 * sum(profit) / sum(Revenue) AS margin_pct
FROM lines WHERE year(Date) = 2013 GROUP BY Category, Band ORDER BY gross_profit;

SELECT count(*) AS accounts, count(*) FILTER (WHERE n > 1) AS repeat_accounts
FROM (SELECT Account, count(distinct Invoice) AS n FROM lines WHERE year(Date) = 2013 GROUP BY Account);
