# Canteen Management System — Database

A relational database for a campus canteen management system, originally built as a coursework project for **SEHH2240 Database Systems** at HKCC.

The schema and sample data are provided in three formats:

- 📊 **Excel workbook** — one sheet per table, easiest for browsing
- 📄 **CSV files** — one per table, easiest for diffing on GitHub and importing into any tool
- 🗄️ **SQL scripts** — `CREATE TABLE` statements for SQLite, MySQL, and PostgreSQL

## 📊 Schema overview

| Table              | Purpose                                       | Rows |
| ------------------ | --------------------------------------------- | ---- |
| Admin              | Administrator accounts (anonymized)           | 3    |
| Canteen            | Canteen / outlet master data                  | 20   |
| Dish               | Dish catalog (name, category, taste tags)     | 614  |
| CanteenDish        | Many-to-many: which dishes each canteen sells | 641  |
| OperatingHours     | Daily opening hours per canteen               | 48   |
| Holiday            | Public / school holidays                      | 12   |
| SystemLog          | Admin action audit log                        | 1    |
| UserPreferenceTemp | Temporary user preference cache               | 0    |

## 📁 Repository layout

```
.
├── canteen_management.xlsx        # All 8 tables in one workbook
├── csv/                           # One CSV per table
│   ├── Admin.csv
│   ├── Canteen.csv
│   └── ...
├── sql/
│   ├── schema_sqlite.sql
│   ├── schema_mysql.sql
│   └── schema_postgres.sql
├── scripts/
│   └── build_sqlite.sh            # Build a ready-to-query .sqlite from CSVs
├── LICENSE
└── README.md
```

## 🚀 Quick start

### Just want to browse the data?

Open `canteen_management.xlsx` in Excel, Numbers, or LibreOffice. Each table is a sheet.

### Build a SQLite database (zero dependencies)

```bash
bash scripts/build_sqlite.sh
sqlite3 canteen.sqlite "SELECT COUNT(*) FROM Dish;"
```

### Import into MySQL / PostgreSQL

```bash
mysql -u root -p < sql/schema_mysql.sql
# or
psql -U postgres -f sql/schema_postgres.sql
```

Then load each CSV with `LOAD DATA INFILE` (MySQL) or `\copy` (PostgreSQL).

## 🔒 Privacy note

The `Admin` and `SystemLog` tables have been anonymized — all real names removed and plain-text passwords replaced with placeholders. If you fork this for any real deployment, hash passwords with bcrypt or argon2 first.

## 📜 License

Released under the [MIT License](LICENSE). Dish names and pricing are illustrative only.

## 📚 Course context

Developed for SEHH2240 (Database Systems) at HKCC. The project covered ERD design in Crow's Foot notation, normalization to 3NF, and Oracle / MS Access syntax differences.
