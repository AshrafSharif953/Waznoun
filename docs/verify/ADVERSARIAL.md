# The file that tries to break it

`adversarial.csv` is nine rows built to hurt: an exact duplicate line, a missing cost, a refund typed as
a negative price, a returned row, a zero-quantity row, a cost above revenue, a date four years in the
future, and a cancelled order. Every expected number below was worked out by hand from the file first,
then checked against the app.

| order | date | customer | product | qty | price | cost | status | what it is |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| X1 | 2026-01-05 | نور | شاي | 2 | 50 | 30 | done | |
| X1 | 2026-01-05 | نور | شاي | 2 | 50 | 30 | done | exact duplicate of the line above |
| X2 | 2026-01-06 | محمود | قهوة | 1 | 100 | (empty) | done | no cost |
| X3 | 2026-01-07 | سلمى | سكر | 1 | -80 | 60 | done | refund typed as a negative price |
| X4 | 2026-01-08 | سلمى | سكر | 1 | 80 | 60 | returned | returned |
| X5 | 2026-01-09 | نور | عسل | 0 | 0 | 40 | done | zero quantity, cost still there |
| X6 | 2026-01-10 | محمود | عسل | 1 | 120 | 200 | done | cost above revenue |
| X7 | 2030-01-01 | نور | شاي | 1 | 50 | 30 | done | date in the future |
| X8 | 2026-01-11 | سلمى | شاي | 1 | 50 | 30 | cancelled | cancelled |

## Hand arithmetic

- Live revenue: 100 + 100 + 100 - 80 - 80 + 0 + 120 + 50 = **310**
- Profit (rows that carry a cost), with cost read per unit: 40 + 40 - 140 - 20 + 0 - 80 + 20 = **-140**
- Orders: seven distinct order ids among live rows = **7**, so average order = 310 / 7 = **44.29**
- Costed revenue: 100 + 100 - 80 - 80 + 0 + 120 + 50 = **210**, so margin = -140 / 210 = **-66.67%**
- Share of revenue with a cost: 210 / 310 = **67.7%**
- Customers: three = **3**. Cancellation rate: 1 of 8 orders = **12.5%**
- Units: 2 + 2 + 1 + 1 - 1 + 0 + 1 + 1 = **7** (the returned line is flipped, not dropped)

`tests/test_adversarial.py` asserts all of these, so the numbers cannot drift silently.

## Which reading of the cost column

The `cost` column here is a cost **per unit**: the same product carries 30 at quantity 2 and 30 at
quantity 1, and a line total would have to change with the quantity. The app now decides that from the
data (one cost value appearing against two different quantities is a unit cost) and multiplies by the
quantity, and the report prints which reading it used. Under the other reading, a line total, profit
would be -120 and margin -57.14%; both numbers are in the app's own tests so the difference cannot pass
unnoticed.

## What this file exposes, honestly

1. **A duplicated line inflates revenue by 100.** The app counts rows, not unique orders. The cleaning
   screen reports duplicates; it does not delete them without being told.
2. **A future date is counted in the totals.** A row dated 2030 lands in revenue today. Nothing flags it
   as impossible yet, which is a real gap.
3. **A refund typed as a negative price** becomes negative revenue with the cost still counted, so the row
   shows a -140 profit. That is arithmetically consistent, but a shop reading "revenue" would not expect a
   refund to appear there.
4. **A zero-quantity row with a cost** shows a -40 profit and drags the margin down. The row is wrong in the
   file; the app reports it rather than hiding it.
5. **A returned row keeps its cost** and loses its revenue: -20 profit. If the supplier refunds the cost,
   the file has to say so.

None of these is a crash. All of them are the kind of thing a reviewer should see stated rather than
discovered later.
