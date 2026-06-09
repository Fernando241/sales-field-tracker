# Database Schema

## Database

sales_field_tracker.db

Version: 1

---

## Tables

### daily_sessions

| Column        | Type                     |
| ------------- | ------------------------ |
| id            | INTEGER PK AUTOINCREMENT |
| session_date  | TEXT UNIQUE              |
| sales_goal    | INTEGER                  |
| attempts_goal | INTEGER                  |
| status        | TEXT                     |
| created_at    | TEXT                     |
| updated_at    | TEXT                     |

---

### products

| Column                 | Type                     |
| ---------------------- | ------------------------ |
| id                     | INTEGER PK AUTOINCREMENT |
| name                   | TEXT UNIQUE              |
| current_purchase_price | INTEGER                  |
| current_sale_price     | INTEGER                  |
| is_active              | INTEGER                  |
| created_at             | TEXT                     |
| updated_at             | TEXT                     |

---

### routes

| Column     | Type                     |
| ---------- | ------------------------ |
| id         | INTEGER PK AUTOINCREMENT |
| name       | TEXT UNIQUE              |
| is_active  | INTEGER                  |
| created_at | TEXT                     |
| updated_at | TEXT                     |

---

### strategies

| Column     | Type                     |
| ---------- | ------------------------ |
| id         | INTEGER PK AUTOINCREMENT |
| name       | TEXT UNIQUE              |
| is_active  | INTEGER                  |
| created_at | TEXT                     |
| updated_at | TEXT                     |

---

### sales_attempts

References:

* daily_sessions
* routes
* strategies

---

### attempt_products

References:

* sales_attempts

Historical snapshot strategy enabled.

---

### expenses

References:

* daily_sessions
