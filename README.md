# Task 10 – Configure MySQL Environment

## App idea
A **college canteen menu** app. The `canteen_db` database stores menu items in one table, `menu_items`. The app connects with its own limited user, not root.

## What I did
I created a separate database with `utf8mb4`, made an app user with only the rights it needs, and connected from MySQL Workbench and from a small Node.js script that reads the `menu_items` table. The password is kept in a `.env` file that is in `.gitignore`.

## Versions
- MySQL Server: `WRITE VERSION (SELECT VERSION();)`
- MySQL Workbench: `WRITE VERSION`
- Node.js: `WRITE VERSION (node -v)`
- OS: `WRITE YOUR OS`

## Table (field list)
| Field | Type | Notes |
|---|---|---|
| `item_id` | INT AUTO_INCREMENT | **PRIMARY KEY**: identifies each row, cannot be empty |
| `name` | VARCHAR(60) | NOT NULL |
| `category` | VARCHAR(30) | Meals, Tiffin, Beverages |
| `price` | DECIMAL(6,2) | must be 0 or more |
| `veg` | BOOLEAN | default TRUE |

## Steps
1. Logged in to MySQL as root (Workbench or `mysql -u root -p`).
2. Edited a **local copy** of [`sql/setup.sql`](sql/setup.sql) and replaced `<YOUR_STRONG_PASSWORD>` with a strong password (not committed).
3. Ran the script. It:
   - created `canteen_db` with `utf8mb4` and `utf8mb4_unicode_ci`
   - created user `canteen_app` with only `SELECT, INSERT, UPDATE, DELETE` on `canteen_db`
   - created the `menu_items` table and inserted 5 real items
4. Ran the checks in [`sql/verify.sql`](sql/verify.sql): version, character set, tables and `SHOW GRANTS`.
5. Created a new Workbench connection as `canteen_app` and tested it.
6. Copied `.env.example` to `.env` and filled in the app user's password.
7. Ran `npm install` then `npm start`. The script printed the 5 menu items.
8. Checked that `.env` is in `.gitignore` and that no password is in any committed file.

## Screenshots
| What it proves | Screenshot |
|---|---|
| MySQL version | ![version](screenshots/1-mysql-version.png) |
| `canteen_db` uses utf8mb4 | ![charset](screenshots/2-charset.png) |
| `SHOW GRANTS` shows only the rights the app needs | ![grants](screenshots/3-show-grants.png) |
| Workbench connected as `canteen_app` | ![workbench](screenshots/4-workbench-app-user.png) |
| Table data visible in Workbench | ![data](screenshots/5-menu-items.png) |
| Node.js script reads the table | ![node](screenshots/6-node-output.png) |
| `.env` is ignored by Git | ![gitignore](screenshots/7-gitignore.png) |

## How to run
```bash
npm install
cp .env.example .env     # then fill in DB_PASSWORD
npm start
```

## Problems I faced
`WRITE ONE REAL PROBLEM AND HOW YOU FIXED IT, e.g. "Access denied for user canteen_app" -> I had typed a different password in .env than in CREATE USER. Or "Cannot connect" -> MySQL service was not running.`

## What I would add next
- An `orders` table linked to `menu_items` with a foreign key
- Insert and update from the script using safe parameterised queries
- A small REST API on top of this database

## What I learned
- A PRIMARY KEY uniquely identifies each row and cannot be empty.
- An app should use its own user with the least rights needed, not root.
- `utf8mb4` supports all characters, including Tamil and emoji.
- `SHOW TABLES;` and `SHOW GRANTS` help me check my setup.
- Passwords go in `.env` (ignored by Git), never in the repo.

## Security note
No passwords are committed. `sql/setup.sql` has a placeholder only. See `.env.example`.
