# Connecting to a real database: what is tested, and what is not

Waznoun can read from PostgreSQL, MySQL/MariaDB, SQL Server and SQLite. This page says which of those
paths are exercised by an automated test, and which are only exercised as far as a connection can be
built without a server.

## The four paths

| Database | Driver | Package the app asks for | Live server in the test suite |
| --- | --- | --- | --- |
| SQLite | built in | none | Yes: a real file is created, written and read in every run |
| PostgreSQL | psycopg2 | `psycopg2-binary` (shipped) | No |
| MySQL / MariaDB | pymysql | `pymysql` (shipped) | No |
| SQL Server | pyodbc | `pyodbc` plus an ODBC driver (not shipped) | No |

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

**A live SQL Server was not tested, and this is why.** The machine this build was made on has no Docker
daemon, no SQL Server instance, no `sqlcmd` and no ODBC driver, so there was nothing to connect to; the
shared Windows runner that builds the installer has no SQL Server service either, and a shared runner
cannot be given one. What is tested is everything that runs before the driver is reached: the URL, the
escaping, the redaction, the read-only guard including `SELECT ... INTO`, the bracket quoting, and the
`driver_missing` answer when the driver is absent. The connection itself, the schema listing and the
preview on SQL Server remain unverified here and are stated as unverified rather than claimed.

A user who wants to confirm it on their own instance can: install `pyodbc` and the ODBC driver, enter
the host, port, database and user on the database screen, and press test. The screen reports the same
error names this page lists.
