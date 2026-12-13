### \# Retail Sales Analysis: SQL and Power BI

# 

#### Project A: analysing an online marketplace's sales, delivery and customer behaviour (in progress).

# 

**## Business questions**



**### 1. Monthly revenue and orders**

\*\*Question:\*\* What is the revenue per month and the order count. Which 3 months are highest?

\*\*Decision it supports:\*\* Know when to run promotions and when to stock up ahead of the busiest months.

\*\*Findings:\*\* Between Jan 2017 and Aug 2018, monthly revenue grew from about R$120k to R$850k-R$990k. The three highest months were 1) Nov 2017 (R$1.00M, 7,421 orders), 2) Apr 2018 (R$993.6k) and 3) May 2018 (R$992.9k). Sep-Dec 2016 and Sep 2018 hold very few orders (1 to 290), so they are treated as incomplete and left out of the trend. **No orders appear in Nov 2016.**



\*\*SQL:\*\* [sql/03\_q1\_monthly\_revenue.sql](sql/03_q1_monthly_revenue.sql)



**### 2. Product categories**

\*\*Question:\*\* Which 10 categories have the highest revenue and which 10 the lowest?

\*\*Decision it supports:\*\* Decide which categories to promote and stock more of, also which to review or drop.

\*\*Findings:\*\* The top 10 categories bring in about 62% of all revenue (R$8.42M of R$13.49M). health\_beauty leads with R$1.26M, followed by watches\_gifts (R$1.20M) and bed\_bath\_table (R$1.04M). bed\_bath\_table sells the most items (11,097) but earns less per item than watches\_gifts. The lowest-revenue categories overall (for example security\_and\_services with 2 items) are tiny niches, so I also looked at categories with at least 100 items sold. Among those, the lowest earners are christmas\_supplies (R$8.8k), fashion\_underwear\_beach (R$9.5k) and fashion\_male\_clothing (R$10.7k). Price per item explains part of this: food\_drink and christmas\_supplies average roughly R$55 to R$58 per item, while costruction\_tools\_tools averages about R$154. **610 products have no category** and **2 categories have no English translation**, so I kept them using a **LEFT JOIN**.



\*\*SQL:\*\* [sql/04\_q2\_categories.sql](sql/04_q2_categories.sql)



**### 3. Repeat customers**

\*\*Question:\*\* What share of customers (by customer\_unique\_id) ordered more than once and does it differ by state?

\*\*Decision it supports:\*\* Decide whether to invest in loyalty offers, depending on how few customers come back.

\*\*Findings:\*\* Only about 3% of customers come back. Of 94,990 customers with valid orders, 2,888 (3.04%) ordered more than once: 2,652 ordered twice, 188 three times and 48 four or more. The dataset gives every order a new customer\_id, so people were counted by customer\_unique\_id (96,096 people against 99,441 ids). Among states with at least 500 customers, the repeat rate runs from 1.69% in CE to 3.38% in RJ. The gap is small and the smaller states rest on few customers (CE has 22 repeat customers), so I treat it as weak evidence. Since about 97% of customers buy once, growth depends mostly on new customers, and loyalty offers have room to help. A person's state is taken with MIN() for the few who ordered from different states.



\*\*SQL:\*\* \[sql/05\_q3\_repeat\_customers.sql](sql/05\_q3\_repeat\_customers.sql)



**### 4. Late deliveries**

\*\*Question:\*\* What share of delivered orders arrive after the estimated date and which 5 states have the highest late share?

\*\*Decision it supports:\*\* Choose which states need a faster courier or a more realistic delivery estimate.



**### 5. Delivery and reviews**

\*\*Question:\*\* Do late orders get a lower average review score than on-time orders?

\*\*Decision it supports:\*\* Decide how much to invest in fixing late deliveries based on how much they hurt reviews.



**### 6. Top sellers**

\*\*Question:\*\* Which 10 sellers earn the most revenue and what are their late-delivery rate and average review score?

\*\*Decision it supports:\*\* Decide which sellers to reward, support or warn about based on revenue, lateness and reviews.



**### 7. Payment types**

\*\*Question:\*\* What share of orders use each payment type and what is the average payment value per type?

\*\*Decision it supports:\*\* Choose which payment options to keep or promote and whether to offer instalments on big orders.



**### 8. Sales by state**

\*\*Question:\*\* Which 10 states have the highest revenue and average order value?

\*\*Decision it supports:\*\* Decide which states to focus marketing and stock on based on revenue and order size.

## Definitions and data notes

* **Revenue** is the sum of item price (shipping excluded), in Brazilian reais (BRL).
* Orders with status canceled or unavailable are excluded.
* Trend analysis uses Jan 2017 to Aug 2018. Earlier and later months are incomplete.
* Nov 2016 has no orders in the data.
* Lowest-earning category comparisons use only categories with at least 100 items sold to avoid tiny niches. While, products with no category or no English translation are kept, shown by their Portuguese name or as "unknown".

\## Data source

*Brazilian E-Commerce Public Dataset by Olist, from Kaggle.*

*Licence: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/).*

*Used here for non-commercial learning and portfolio purposes only.*

*Amounts are in Brazilian reais (BRL). The raw data is not included in this repository.*

