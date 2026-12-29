# collegiumwitelona-INFO-bazydanych
university projects

# SQL Families Reference

## DML — Data Manipulation Language (Reading & changing rows)
- `SELECT`: Reads rows from tables (filters, joins, aggregates).
- `INSERT`: Adds new rows into a table.
- `UPDATE`: Modifies column values in existing rows (usually with `WHERE`).
- `DELETE`: Removes existing rows from a table (usually with `WHERE`).

## DDL — Data Definition Language (Structure, schemas, rules)
- `CREATE`: Creates databases, schemas, tables, indexes, views, constraints.
- `ALTER`: Modifies existing structures (add/drop columns, change types/constraints).
- `DROP`: Permanently deletes objects (e.g., `DROP TABLE ... CASCADE`).
- `TRUNCATE`: Fast-wipes all rows from a table by deallocating data pages (DDL-like reset; behaves differently from `DELETE` with triggers/locks).

## DCL — Data Control Language (Who is allowed to do what)
- `GRANT`: Gives privileges (e.g., `SELECT`, `INSERT`, `USAGE`) to a role/user.
- `REVOKE`: Removes previously granted privileges from a role/user.

## TCL — Transaction Control Language (Grouping work into safe units)
- `BEGIN` / `START TRANSACTION`: Opens a transaction block.
- `COMMIT`: Permanently saves all changes made in the transaction.
- `ROLLBACK`: Discards all changes made since `BEGIN` (or to a savepoint).
- `SAVEPOINT` / `RELEASE SAVEPOINT`: Creates a partial checkpoint inside a transaction.
