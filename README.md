# Revenue Growth & Profitability Analysis

**[Explore the live Power BI report](https://app.powerbi.com/view?r=eyJrIjoiOTg4MDQ5MWQtNmY0Yi00NTVlLTgzMWYtYTkwNDQ5ZmMwM2U1IiwidCI6IjhjNzhjMTIyLWY3ODEtNDUwMC05YzJhLWY2NDVhNzYyODFmNSJ9)**

Aakanksha Bhondve · Power BI · Power Query · DAX · SQL

[Download PBIX](Revenue_Growth_and_Profitability_Analysis.pbix) · [View DAX](Measures.dax) · [SQL checks](verify.sql)

**Did revenue growth improve profitability?** In January–November 2013, reseller sales grew 31.5% to $33.57M. Gross profit fell from $1.10M to a $491,870 loss versus the same months in 2012.


![Dashboard preview](1-1.png)

## Where did margin go?

Bikes represented 80.2% of sales but lost $1.02M. Discounted bike lines lost $902,143 on $2.53M of revenue, a −35.71% margin. Even bike lines with no recorded discount lost $114,479. Touring bikes alone lost $1.03M across both pricing groups. These cuts overlap and should not be added together. The comparison does not isolate the effect of discounts from product mix or cost changes.

**Recommendation** — Require approval for below-cost bike quotes and audit touring-bike unit costs before the next promotion. Track gross profit and order volume together during the pilot.


## Would removing discounts restore profit?

Select Bikes in Scenario lab and remove 100% of recorded discounts with zero volume loss. The affected lines recover $246,469 but still lose $655,674. Across all bikes the loss remains $770,153. This is a sensitivity calculation, not a forecast. Some base prices already fall below the recorded product cost. Validate cost allocations and contract prices before changing promotions.


At the prior gross margin, revenue growth would have added $346,031 to profit. The change in overall margin reduced profit by $1,935,658, leaving a net decline of $1,589,626. This two-factor comparison does not independently estimate the effects of volume, mix or unit costs.

## Are repeat buyers profitable?

294 accounts generated $1.50M in combined gross losses before gains on other accounts. Account IDs separate resellers that share names. 456 of 489 active reseller accounts ordered at least twice during the period. Warehouses generated 49% of revenue and $338,675 of gross losses. Review pricing on high-volume warehouse accounts first.


## Explore the report

1. Extract the whole folder on Windows. Open Sales.pbip in Power BI Desktop with project and enhanced report support. Refresh to load the embedded snapshot. No credentials or local CSV paths are needed.
2. The first three pages filter Year to 2013 and MonthNo to 1–11 because the sample ends in November. Use the Filters pane to change dates. The growth target is a scenario equal to prior-period sales × 1.10. It is not a Microsoft budget.
3. On Products and regions, select Bikes to compare margins by discount status. Drill down to family and product or right-click a category and choose Drill through → Product detail. Use the page tabs to return. Top 10 uses dense profit ranks and includes ties.
4. In Scenario lab, select one percentage per slicer. Discount removal defaults to 100% and lost volume to 0%. Both revenue and cost scale with retained volume on discounted lines. All other lines remain unchanged.

## Model and checks

[Microsoft AdventureWorksDW source](https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/adventure-works/data-warehouse-install-script). Data folder contains audit copies. The import partitions contain compressed copies of the five core CSVs and two disconnected scenario tables.

Sales contains 60,855 unique invoice lines across 3,796 orders from December 2010 through November 2013. Date, Product, Customer (reseller) and Region (territory) each filter Sales through a single one-to-many relationship. Category and family sit in Product to keep a single filter path. Distinct invoices prevent multi-line orders from inflating average order value.

The full snapshot reconciles to $80,450,596.98 revenue and $470,482.60 gross profit. Gross profit subtracts TotalProductCost from SalesAmount. Discount compares ExtendedAmount with SalesAmount. Repeat rate counts active accounts with multiple distinct invoices in the filter context. See Measures.dax for all 29 measures.

## Companion previews

These browser and PDF views illustrate the analysis separately from the live Power BI report.



![Preview 2](1-2.png)

![Preview 3](1-3.png)
