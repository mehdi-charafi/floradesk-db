# FloraDesk — Relational Database & SQL Queries

Relational database design and implementation for **FloraDesk**, a plant nursery management application migrating from browser-local storage to a shared MySQL 8.4 back-end database.

---

## 1. Project Overview

FloraDesk enables nursery staff and management to track:
- **Catalog & Inventory:** Plants organized into categories, with selling prices, current stock levels, and low-stock alert thresholds.
- **Suppliers & Purchasing:** Multiple suppliers per plant, each offering a specific purchase price.
- **Customers & Sales:** Customer profiles, multi-item orders (`pending`, `delivered`, `cancelled`), and historical unit pricing at order time.

---

## 2. Entity-Relationship Diagram (ERD)

The logical and physical schema is available in the `docs/` folder:
- **Diagram:** `docs/erd.png`
- **Source file:** `docs/erd.dbml` *(or `docs/erd.drawio`)*

```markdown
![FloraDesk ERD](docs/erd.png)
```

### Entities & Cardinalities
| Relationship | Cardinality | Implementation |
| :--- | :---: | :--- |
| `category` — `plant` | `1,N` / `1,1` | Foreign key `plant.category_id` (`ON DELETE RESTRICT`) |
| `supplier` — `plant` | `1,N` / `1,N` | Junction table `supplier_plant` (`purchase_price`) |
| `customer` — `orders` | `0,N` / `1,1` | Foreign key `orders.customer_id` |
| `orders` — `plant` | `1,N` / `0,N` | Junction table `order_item` (`quantity`, `unit_price`) |

---

## 3. Architectural & Normalization Choices (3NF)

1. **Third Normal Form (3NF):**
   - Every non-key attribute depends solely on its table's primary key (`1NF` atomic columns, `2NF` no partial dependencies on composite keys, `3NF` no transitive dependencies).
   - Many-to-many relationships (`supplier` ↔ `plant` and `orders` ↔ `plant`) are decomposed into dedicated junction tables (`supplier_plant` and `order_item`).
2. **Historical Unit Price Snapshot (`order_item.unit_price`):**
   - `order_item` stores the `unit_price` applied at the moment the order was placed so future updates to `plant.selling_price` do not alter historical order totals or revenue reports.
3. **Referential Integrity & Business Constraints:**
   - **Category protection:** `plant.category_id` uses `ON DELETE RESTRICT` to prevent deleting any category that still contains plants.
   - **Domain validation:** `CHECK` constraints enforce `selling_price > 0`, `purchase_price > 0`, `stock >= 0`, `alert_threshold >= 0`, and `quantity >= 1`.
   - **Uniqueness:** `UNIQUE` constraints enforce distinct category names (`category.name`) and customer email addresses (`customer.email`).

---

## 4. Repository Structure

```text
floradesk/
├── docs/
│   ├── erd.png          # Exported Entity-Relationship Diagram
│   └── erd.dbml         # ERD source file
├── schema.sql           # Database & table creation script (DDL + constraints)
├── data.sql             # Seed dataset (categories, plants, suppliers, customers, orders)
├── requetes.sql         # 15+ commented SQL queries, view vstockcritique, and DML operations
└── README.md            # Project documentation and installation guide
```

---

## 5. Installation & Import Guide (Docker + MySQL 8.4)

### Prerequisites
- Docker Desktop (running MySQL 8.4 container `floradesk-db` and phpMyAdmin 5.2)

### Execution Order (Important)
Scripts **must** be imported in the following order on an empty database:
1. `schema.sql` — creates the `floradesk` database and all 7 tables with keys and constraints.
2. `data.sql` — inserts initial test records (respecting parent-before-child foreign key order).
3. `requetes.sql` — runs analytical queries, creates the `vstockcritique` view, and tests `INSERT`/`UPDATE`/`DELETE`.

### Option A: Import via Terminal (PowerShell / Bash)

```bash
# 1. Create schema and tables
docker exec -i floradesk-db mysql -u root -proot < schema.sql

# 2. Load seed data
docker exec -i floradesk-db mysql -u root -proot floradesk < data.sql

# 3. Execute queries and create vstockcritique view
docker exec -i floradesk-db mysql -u root -proot floradesk < requetes.sql
```

### Option B: Import via phpMyAdmin
1. Open phpMyAdmin in your browser (`http://localhost:8080`).
2. Select or create the `floradesk` database (`utf8mb4_unicode_ci`).
3. Open the **Import** tab and execute `schema.sql`, then `data.sql`, and finally `requetes.sql`.

---

## 6. Queries Summary (`requetes.sql`)

| # | Description | Key SQL Concepts |
| :-: | :--- | :--- |
| 1 | List all plants with category name, sorted alphabetically | `INNER JOIN`, `ORDER BY` |
| 2 | Identify plants in critical stock (`stock <= alert_threshold`) | `WHERE` comparison filter |
| 3 | Count plants per category, including empty categories | `LEFT JOIN`, `COUNT(p.id)`, `GROUP BY` |
| 4 | Compute total stock value (`selling_price * stock`) per category | `LEFT JOIN`, `SUM()`, `GROUP BY` |
| 5 | List plants never ordered | `LEFT JOIN ... WHERE oi.plant_id IS NULL` |
| 6 | List customers who never placed an order | `LEFT JOIN ... WHERE o.customer_id IS NULL` |
| 7 | Display line-item details and subtotals for a given order | Multi-table `INNER JOIN`, calculated column |
| 8 | Compute total amount per order | `SUM(quantity * unit_price)`, `GROUP BY` |
| 9 | Calculate revenue by city (`delivered` orders only) | `INNER JOIN`, `WHERE status = 'delivered'` |
| 10 | Rank top 3 best-selling plants by quantity sold | `SUM(quantity)`, `ORDER BY DESC`, `LIMIT 3` |
| 11 | Find the cheapest supplier for each plant | Correlated `NOT EXISTS` subquery |
| 12 | Calculate unit margin per plant (`selling_price - min purchase_price`) | `LEFT JOIN`, `MIN()`, arithmetic expression |
| 13 | Identify the customer who spent the most | `SUM()`, `GROUP BY`, `ORDER BY DESC`, `LIMIT 1` |
| 14 | Create and query the `vstockcritique` view | `CREATE OR REPLACE VIEW` |
| 15 | Execute targeted `INSERT`, `UPDATE`, and `DELETE` operations | DML statements respecting `CHECK` & `FK` rules |