# Connecting to a real database: what is tested, and what is not

Waznoun can read from PostgreSQL, MySQL/MariaDB, SQL Server and SQLite. This page says which of those
paths are exercised by an automated test against a local SQL Server instance (LocalDB), and which are only exercised as far as a
connection can be built without one.

## The four paths

| Database | Driver | Package the app asks for | Live server in the test suite |
| --- | --- | --- | --- |
| SQLite | built in | none | Yes: a real file is created, written and read in every run |
| PostgreSQL | psycopg2 | `psycopg2-binary` (shipped) | No |
| MySQL / MariaDB | pymysql | `pymysql` (shipped) | No |
| SQL Server | pyodbc | `pyodbc` plus an ODBC driver (not shipped) | Yes: a real LocalDB instance on the Windows CI runner |

## What every path has, and is tested for

These run for all four dialects, against SQLite where a server would be needed:

- **One statement, read only.** Only `SELECT` or `WITH` is sent. A second statement behind a semicolon is
  refused, and so is `SELECT ... INTO`, which creates a table on SQL Server. The check reads the
  statement with string literals and comments removed, so a word inside a value is not mistaken for a
  keyword.
- **A row cap.** 200,000 rows, so a big table cannot fill the machine's memory.
- **A time limit.** 20 seconds, so a slow server cannot hang the page.
- **A read-only transaction** where the dialect has one.
- **A quoted table name** built per dialect, so a table called `a]b` cannot close the quoting on SQL
  Server (`[a]]b]`) or on MySQL.
- **A password that never lands in a file.** It goes to the OS keychain when one is available; the
  connection string is redacted before it is ever printed or logged.
- **An error the user can act on.** A missing driver is reported as a driver problem, not as a bad
  query, and a refused connection is reported as a network problem.

## SQL Server specifically

The app connects with `mssql+pyodbc://user:password@host:port/database`, which works against SQL Server
Express, Developer, Standard and Azure SQL alike: from the driver's point of view they are the same
server. Two things have to be true on the machine:

1. `pyodbc` is installed (`pip install pyodbc`), and
2. a Microsoft ODBC driver for SQL Server (17 or 18) is installed beside it.

If either is missing the app says so, and names the package. It does not pretend the connection failed
for another reason.

**A live SQL Server is tested, on every build.** The Windows CI job `windows_sqlserver_localdb` does this
on a fresh Windows VM before it runs the live tests:

1. installs LocalDB from Microsoft's own `SqlLocalDB.msi` (silent, exit code checked);
2. runs `sqllocaldb create waznoun-test -s`, which creates and starts a real instance;
3. installs the Microsoft ODBC Driver 18 for SQL Server;
4. runs `tests/test_sqlserver_live.py` against it with `WAZNOUN_MSSQL_INTEGRATED=1` and
   `WAZNOUN_MSSQL_HOST=(localdb)\waznoun-test`.

On 8 December 2026 that job passed with `6 passed, 1 skipped`: the connection, the table list, the
columns, the preview, a full read that computes the KPIs over a table with Arabic product and customer
names, dates and decimals, and the refusal of a write. The skipped test is the wrong-password case, which
cannot run in that mode because an integrated connection carries no password. The unit tests still cover
the password path, the URL, the escaping, the redaction, the read-only guard including `SELECT ... INTO`,
the bracket quoting, and the `driver_missing` answer.

What is still not covered: a SQL Server reached with a SQL login and password over a network (unit-tested
only), Azure SQL, and a domain-joined machine. The local instance proves the driver, the dialect, the
schema listing, the preview and the read; it does not prove a customer's own server.

A user who wants to confirm it on their own instance can: install `pyodbc` and the ODBC driver, enter
the host, port, database and user on the database screen, and press test. The screen reports the same
error names this page lists.
