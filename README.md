# Revenue Growth & Profitability Analysis

**[Explore the live Power BI report](https://app.powerbi.com/view?r=eyJrIjoiOTg4MDQ5MWQtNmY0Yi00NTVlLTgzMWYtYTkwNDQ5ZmMwM2U1IiwidCI6IjhjNzhjMTIyLWY3ODEtNDUwMC05YzJhLWY2NDVhNzYyODFmNSJ9)**

Aakanksha Bhondve · Power BI · Power Query · DAX · SQL

**Did revenue growth improve profitability?** In January–November 2013, reseller sales grew 31.5% to $33.57M. Gross profit fell from $1.10M to a $491,870 loss versus the same months in 2012.


## Where did margin go?

Bikes represented 80.2% of sales but lost $1.02M. Discounted bike lines lost $902,143 on $2.53M of revenue, a −35.71% margin. Even bike lines with no recorded discount lost $114,479. Touring bikes alone lost $1.03M across both pricing groups. These cuts overlap and should not be added together. The comparison does not isolate the effect of discounts from product mix or cost changes.

**Recommendation** — Require approval for below-cost bike quotes and audit touring-bike unit costs before the next promotion. Track gross profit and order volume together during the pilot.


## Would removing discounts restore profit?

Select Bikes in Scenario lab and remove 100% of recorded discounts with zero volume loss. The affected lines recover $246,469 but still lose $655,674. Across all bikes the loss remains $770,153. This is a sensitivity calculation, not a forecast. Some base prices already fall below the recorded product cost. Validate cost allocations and contract prices before changing promotions.


At the prior gross margin, revenue growth would have added $346,031 to profit. The change in overall margin reduced profit by $1,935,658, leaving a net decline of $1,589,626. This two-factor comparison does not independently estimate the effects of volume, mix or unit costs.

## Are repeat buyers profitable?

294 accounts generated $1.50M in combined gross losses before gains on other accounts. Account IDs separate resellers that share names. 456 of 489 active reseller accounts ordered at least twice during the period. Warehouses generated 49% of revenue and $338,675 of gross losses. Review pricing on high-volume warehouse accounts first.

Source — [Microsoft AdventureWorksDW](https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/adventure-works/data-warehouse-install-script). The full model contains 60,855 sales lines and 3,796 orders. The target assumes 10% growth.
