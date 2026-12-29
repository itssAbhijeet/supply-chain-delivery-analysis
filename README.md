# Supply Chain Delivery Analysis

Why are orders arriving late, and how much business does it affect?

**Tools:** Python (pandas), MySQL, Power BI (Power Query, data modelling, DAX)

**Data:** [DataCo Smart Supply Chain dataset](https://data.mendeley.com/datasets/8gx2fvg2k6/5) (CC BY 4.0), 180,519 order items from 2015 to early 2018.

![Overview](overview.png)
![Details](details.png)

## Key findings
- **57.3%** of shipped order items arrived late.
- Late deliveries account for **54.7% of revenue** (about 18.1M).
- Shipping mode makes the biggest difference:

| Shipping mode | Promised days | Average actual days | Late rate |
|---|---|---|---|
| First Class | 1 | 2.0 | 100% |
| Second Class | 2 | about 4 | 79.8% |
| Same Day | 0 | about 0.5 | 47.9% |
| Standard Class | 4 | about 4 | 39.8% |

- Location and customer type matter far less: late rates range from 56.8% to 57.7% across markets, 51.6% to 60.1% across regions, and 57.1% to 57.6% across customer segments.
- The monthly late rate stayed roughly between 55% and 59%, with no steady improvement or decline.

## Recommendations
1. Review the First Class and Second Class delivery promises. Either set realistic dates or fix the process behind them.
2. Track late rate by shipping mode every month.
3. Collect carrier and warehouse data to find out why actual shipping times miss the promise.

## Data model
A star schema with one `Sales` fact table linked to `Dates`, `Products` and `Shipping` dimension tables.

![Data model](model.png)

## Approach
1. **Python:** checked quality, removed personal customer details and unused columns, created `delay_days`.
2. **MySQL:** late rate by shipping mode, revenue by delivery status, and monthly trend using a CTE and window functions.
3. **Power BI:** star schema, DAX measures and a two-page dashboard.

## Limitations
- A 100% late rate for First Class is unusual and may reflect how this dataset was built.
- Rates are counted per order item, not per order.
- Revenue "tied to" late deliveries is not revenue lost. The data does not show customer reactions.
- The data has no carrier or warehouse information, so root causes cannot be confirmed.

## Files
| File | What it is |
|---|---|
| `supply_chain.ipynb` | Cleaning and analysis in Python |
| `supply_queries.sql` | SQL queries |
| `supply_dashboard.pbix` | Power BI dashboard |

The raw data is not included. Download it from the link above.
