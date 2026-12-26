# TapTrack: Sports Bar Sales Database

**MIS 3200 · Database Management | Iowa State University | Group Project**  
**Project lead:** Matt Abraham

Which menu items bring in the most money? Which customers come back? How much is sold during a watch party or trivia night? TapTrack is a MySQL database we designed for Stan Tap, a sports bar in Ames, Iowa, to keep sales, events, and promotions in one place and answer questions like these.

> **Result:** A **7-table** relational database with enforced keys and rules, and **10 SQL queries** that each answer a question a bar manager could ask. All of the data is made up for the class, and the bar does not use the database.

[View the project poster](docs/project_poster.pdf) · [Read the SQL](sql/taptrack.sql) · [See the query results](docs/query-results.md) · [Read the design document](docs/taptrack_design.pdf)

[![TapTrack project poster](docs/project_poster.png)](docs/project_poster.pdf)

---

## Business Problem

A sports bar sells food and drinks, runs specials, and hosts events, often all on the same night. If those records are kept apart, it is hard to see which items sell, which customers return, or what was sold during an event. TapTrack links them so one query can answer each question.

## My Role

This was a group project, and I was the project lead. I oversaw the project, assigned roles, came up with the business questions behind the SQL, and did the writing.

## Database Design

![TapTrack entity-relationship diagram](docs/erd.png)

| Table | What it holds | Sample rows |
| --- | --- | ---: |
| `Customer` | Registered customers | 10 |
| `Menu` | Food and drink items, with current price and availability | 12 |
| `Promotion` | Specials, with discount type, amount, and dates | 5 |
| `Event` | Watch parties, trivia, tournaments, and game nights | 5 |
| `Event_Promotion` | Which promotions run at which events | 7 |
| `Orders` | Each purchase, with time, status, and payment type | 20 |
| `Details` | Each item on an order, with quantity, price, and discount | 38 |

### Decisions that shaped it

- **Walk-ins are valid orders.** `Customer_ID` can be empty on an order, because many bar sales have no registered customer. The same goes for orders placed when no event is on.
- **Old sales keep their old price.** Each order line stores the price at the time of sale, so changing the menu later does not change past revenue.
- **Events and promotions are many-to-many.** One event can run several specials, and one special can run at several events, so a bridge table connects them.
- **The database blocks bad data where it can.** `CHECK` rules reject negative prices, percentage discounts over 100, events that end before they start, and discounts with no promotion attached.
- **We cut scope.** Our first proposal also covered employees and staffing. We dropped them to focus on sales, events, and promotions.

## Business Questions

| # | Question | Answer in the sample data |
| ---: | --- | --- |
| 1 | Which menu items bring in the most revenue? | Cheeseburger, $75.00 |
| 2 | Which categories sell the most units? | Alcoholic beverages, 19 units |
| 3 | Which customers have ordered more than once? | 6 customers; the top one spent $89.00 over 3 orders |
| 4 | How much was sold on November 15, 2026? | $74.00 |
| 5 | How many completed orders were walk-ins? | 3 |
| 6 | Which available items cost more than average? | 5 items, above a $7.00 average |
| 7 | Which draft beers bring in the most revenue? | Domestic, $48.00 |
| 8 | How do appetizers and entrees compare? | Appetizers $132.40, entrees $108.00 |
| 9 | Which registered customers have never ordered? | 2 customers |
| 10 | Which events had the most sales? | College Football Watch Party, $77.00 over 4 orders |

Sales questions count completed orders only, after discounts. Together the queries use multi-table joins, subqueries, `GROUP BY` with `HAVING`, aggregates, `LIKE`, `IN`/`NOT IN`, `IS NULL`, and date functions. [Full results](docs/query-results.md)

## Repository Guide

| Path | Contents |
| --- | --- |
| `sql/taptrack.sql` | Creates the tables, loads the sample data, checks it, and runs the 10 queries |
| `docs/query-results.md` | Output of all 10 queries |
| `docs/taptrack_design.pdf` | Team design document: data model, data dictionary, and query explanations |
| `docs/erd.png` | Entity-relationship diagram |
| `docs/project_poster.pdf` | One-page project poster (PNG preview in `docs/project_poster.png`) |

### Run it yourself

You need MySQL 8.0.16 or newer; older versions ignore `CHECK` rules. The script drops and recreates its seven tables, so use a new, empty database:

```bash
mysql -u root -p -e "CREATE DATABASE gold1_database"
mysql -u root -p --table < sql/taptrack.sql
```

## Limits

- **The data is made up.** The menu, prices, customers, and orders were created to test the design. The answers above say nothing about the real bar.
- **Revenue is not profit.** The database does not store food, labor, or other costs.
- **Sales during an event are not sales caused by it.** There is no comparison to a similar night without one.
- **Some rules rely on staff or an app.** For example, the database does not check that a promotion was active on the order date or that it covers the item it was used on.

---

**MIS 3200 Group Project** · Iowa State University  
**Matt Abraham:** [LinkedIn](https://www.linkedin.com/in/mabe2124/) · [GitHub](https://github.com/mattabe212400)
