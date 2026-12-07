# Every number, and how it is worked out

This page is the dictionary: what each number on the screen means, the arithmetic behind it, and the case where
it comes out blank. Nothing here is rounded up to look better, and no number is invented to fill a gap. When the
file does not carry what a number needs, the number is blank and the reason is shown instead of a zero.

Cancelled orders: every number below except the cancellation rate leaves cancelled rows out. A cancelled order
sold nothing, so counting its money would be wrong, and counting its loss would be wrong the other way.

## The headline numbers

| number | how it is worked out | when it is blank |
| --- | --- | --- |
| Revenue | the sum of the revenue column over the rows that are not cancelled | the file has no revenue column and no price × quantity to build one |
| Profit | the sum of profit (revenue − cost) over the rows that are not cancelled and do have a cost | no row has a cost |
| Orders | the number of different order numbers, cancelled ones left out; rows are counted when the file has no order column | never, an empty file gives 0 |
| Average order value | revenue ÷ orders | orders is 0 |
| Margin % | profit ÷ the revenue of the rows that have a cost, × 100 | no row has a cost |
| Cost covered % | the revenue of the rows that have a cost ÷ the whole revenue, × 100 | no row has a cost |
| Customers | the number of different customer names on the rows that are not cancelled | the file has no customer column |
| Cancellation rate | cancelled orders ÷ all orders (cancelled or not), × 100 | the file has no status column |
| Units | the sum of the quantity column | the file has no quantity column |
| Average selling price | revenue ÷ units | no quantity column, or units is 0 |
| Growth | (this period − the period before) ÷ the absolute value of the period before, × 100 | the period before is 0 or missing, because a jump from nothing has no percentage |

Two of these are easy to misread, so they are said plainly:

- **Margin %** is not profit ÷ the whole revenue. If a third of the revenue has no cost written against it, the
  margin is measured on the two thirds that do, and **Cost covered %** tells you that two thirds figure. Reading a
  margin built on 30% of the revenue as if it were the whole shop is the mistake this pair exists to prevent.
- **Orders** counts order numbers, not rows. A file with one row per product per order has many more rows than
  orders, and every per-order number (average order value, cancellation rate) uses the order count.

## Patterns and trends

| number | how it is worked out |
| --- | --- |
| The time series | revenue (or profit, or orders) added up per day, week or month. The step is picked from how much history the file has, so a month of data is read by day and two years by month |
| Weekday pattern | the average of the daily revenue for each weekday, and the same for the count of orders |
| Concentration, products | the share of revenue held by the top 1, 5 and 10 products, and how many products it takes to reach 80% of the revenue |
| Concentration, customers | the same three shares and the same 80% count, over customers |
| Cancellations by | the cancellation rate worked out inside each branch, channel or product rather than for the whole file |

The concentration shares are shares of revenue, not of profit: a product can carry a big share of the revenue and
a small share of the profit, and the products page shows both so the difference is visible.

## Returns and netting

Gross revenue is what the file says was sold. Net revenue takes the returns off. The waterfall on the sales page
shows gross, returns, discounts and net as separate steps, in money, so the difference between the two numbers is
never a mystery. When the file has no returns column, the returns step is zero and the page says the file carried
no returns rather than showing a return rate of 0% as if it were measured.

## Forecast

The method, the band and how the error is measured are in [METHODOLOGY.md](METHODOLOGY.md). In one line: a
straight trend that leans on recent periods, plus the weekday or month pattern, with a band of 1.96 standard
deviations of the recent misses that widens further out. What it cannot know is on the page next to the number: a
new branch, a price change, a promotion, or a supplier problem that never happened in the history.

## What is never done

- No number is annualised. A month of data is reported as a month, not multiplied by twelve.
- No currency is converted silently. The currency is the one in the file or the one you set, and it is printed
  next to the number.
- No gap is filled with an average or a zero to make a chart look complete. A missing value stays missing and is
  counted in the data-quality scan.
- No percentage is shown without the two numbers it was built from being available on the same page.

If a number on the screen does not match the arithmetic on this page, that is a bug worth reporting, and the
verification kit in [verify/](verify/) has small files with hand-checked answers to compare against.
