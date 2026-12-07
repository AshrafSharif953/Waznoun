# The thirty-file kit

The verification kit used to be three small files. Reviewers pointed out the obvious: three files
cannot cover the ways a real shop's export is broken. This folder holds thirty, one per case, and each
one is checked two ways: by the app, and by a SQL query written from the documented arithmetic without
touching the app's code.

## How a number is checked

`scripts/kit_expect.py` loads each CSV into SQLite and computes revenue, profit, costed revenue, units,
orders, customers, average order, margin and the cancellation rate in one SQL query. The result is
frozen next to the file as `<name>.expected.json`, so the expectation is a committed, reviewable number
and not something the app produces about itself. `scripts/verify_kit30.py` then runs the app's own
pipeline over the same file and prints every number where the two disagree, naming the file and the
number. It runs in CI on the Windows build machine, and `tests/test_verify_kit30.py` runs it with the
rest of the suite.

Two more checks ride along: the SQL is re-run against the frozen numbers, so an edit to the query that
changes an answer fails loudly, and each file records which reading of the cost column it states, so a
file that means a unit cost cannot quietly be read as a line total.

## The files

| file | rows | cost read as | what it is |
| --- | --- | --- | --- |
| `01_clean.csv` | 3 | total | nothing wrong: the control |
| `02_missing_cost.csv` | 3 | total | one row has no cost, so it counts in revenue but not in profit |
| `03_duplicate_line.csv` | 3 | total | the same line twice: revenue counts it twice, orders counts it once |
| `04_duplicate_order_two_products.csv` | 3 | total | one order, two products: two lines, one order |
| `05_partial_cancellation.csv` | 3 | total | one line of an order cancelled, the rest of it kept |
| `06_return.csv` | 3 | unit | a returned row: it goes negative against the month |
| `07_negative_price_refund.csv` | 2 | total | a refund typed as a negative price |
| `08_negative_quantity.csv` | 2 | unit | a negative quantity that is not marked returned |
| `09_zero_price.csv` | 2 | total | a free sample: zero revenue, real cost |
| `10_zero_cost.csv` | 2 | total | a zero cost is a real cost of zero, not a missing one |
| `11_cost_above_revenue.csv` | 2 | total | a loss-making line |
| `12_discount_money.csv` | 2 | total | a discount column in money |
| `13_discount_percent.csv` | 2 | total | a discount column in percent |
| `14_tax.csv` | 2 | total | a tax column |
| `15_two_currencies.csv` | 2 | total | two currencies in one file |
| `16_branches.csv` | 3 | total | two branches in one file |
| `17_unknown_customer.csv` | 3 | total | a sale with no customer name |
| `18_mixed_dates.csv` | 3 | total | three date formats in one column |
| `19_arabic_digits_date.csv` | 2 | total | a date written in Arabic-Indic digits |
| `20_arabic_names.csv` | 3 | unit | the same product spelled two ways in Arabic |
| `21_english_names.csv` | 2 | total | Latin names in the same columns |
| `22_future_date.csv` | 2 | total | a row dated four years from now |
| `23_no_quantity.csv` | 2 | total | no quantity column at all: one unit per row |
| `24_total_cost_header.csv` | 2 | total | the header says the cost is the line total |
| `25_unit_cost_arabic_header.csv` | 2 | unit | the Arabic header for a buying price, which is per unit |
| `26_zero_quantity.csv` | 2 | total | a row with zero quantity and a cost still filled in |
| `27_all_cancelled.csv` | 2 | total | every row cancelled: revenue is zero, not missing |
| `28_single_row.csv` | 1 | total | one row: the smallest file that still means something |
| `29_cost_repeats_across_quantities.csv` | 3 | unit | one cost value on three different quantities: that is a unit cost |
| `30_cost_all_quantity_one.csv` | 3 | total | every quantity is one, so the file cannot say: the plain reading is a line total |

## What the kit already found

- The all-cancelled file made the app report revenue 0 and profit blank at the same time. It now reports
  zero profit, because nothing was sold and nothing was lost.
- The Arabic header for a buying price, `سعر الشراء`, is read per unit; the English `total cost` is read
  as the cost of the line. Both are in the kit so neither can regress.
- A cost value repeated across different quantities is read as a unit cost, and a file where every
  quantity is one is read as a line total, which is the only reading that file supports.

## Running it

```bash
python scripts/verify_kit30.py          # every file, every number
python scripts/verify_kit30.py --only 07  # one case
python scripts/kit_expect.py --check    # is the SQL still saying the same thing?
```

To change the kit itself, edit `scripts/make_verify_kit.py`, run it, then `scripts/kit_expect.py`, and
commit the CSVs with their frozen expectations.
