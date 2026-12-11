# Employee SQL Project

A simple SQLite employee-management database project with 4 SQL files.

## Project Structure

```text
sqlproject/
├── README.md
└── sql/
    ├── 01_schema.sql
    ├── 02_seed_data.sql
    ├── 03_basic_queries.sql
    └── 04_reports.sql
```

## Database Tables

- **departments** — department name and location
- **employees** — employee details, salary, hire date, department, and manager

## SQL Concepts Covered

- Primary and foreign keys
- `CHECK` and `UNIQUE` constraints
- `INSERT`, `SELECT`, `JOIN`, and `WHERE`
- Aggregate functions with `GROUP BY`
- A reusable SQL `VIEW`

## Run with SQLite

1. Install SQLite or use a SQLite extension in VS Code.
2. Create a database named `employee.db`.
3. Execute the SQL files in this order:

```sql
.read sql/01_schema.sql
.read sql/02_seed_data.sql
.read sql/03_basic_queries.sql
.read sql/04_reports.sql
```

### Command-Line Option

From the project folder:

```powershell
sqlite3 employee.db ".read sql/01_schema.sql" ".read sql/02_seed_data.sql" ".read sql/03_basic_queries.sql" ".read sql/04_reports.sql"
```

Or open `employee.db` interactively:

```powershell
sqlite3 employee.db
```

## Optional Practice Tasks

- Find the highest-paid employee in each department.
- Count employees hired before 2021.
- Add a new department and employee.
- Update a salary and verify the department salary summary.
- Create a query that shows all managers with more than one report.
