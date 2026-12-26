# Query results

Output of the 10 business questions in [`sql/taptrack.sql`](../sql/taptrack.sql), run on MySQL 8.0. **All of the data is made up for the class project.** These are not Stan Tap's real sales.

## 1. Which menu items generate the most revenue from completed orders?

| Menu_Item_ID | Item_Name           | Units_Sold | Net_Sales_Revenue |
|---|---|---|---|
|            1 | Cheeseburger        |          7 |             75.00 |
|            3 | Chicken Wings       |          9 |             74.00 |
|           10 | Domestic Draft Beer |         16 |             48.00 |
|            4 | Nachos              |          5 |             43.20 |
|            2 | Chicken Sandwich    |          3 |             33.00 |
|           11 | Craft Draft Beer    |          3 |             21.00 |
|            8 | Soda                |          6 |             18.00 |
|            5 | Mozzarella Sticks   |          2 |             15.20 |
|            9 | Iced Tea            |          4 |             12.00 |
|            7 | Onion Rings         |          2 |             10.00 |
|            6 | French Fries        |          1 |              4.00 |

## 2. Which menu categories sell the most units on completed orders?

| Category              | Units_Sold |
|---|---|
| Alcoholic Beverage    |         19 |
| Appetizer             |         16 |
| Entree                |         10 |
| Nonalcoholic Beverage |         10 |
| Side                  |          3 |

## 3. Which customers have placed more than one completed order, and how much have they spent?

| Customer_ID | First_Name | Last_Name | Completed_Orders | Total_Spent |
|---|---|---|---|---|
|           1 | Alex       | Johnson   |                3 |       89.00 |
|           5 | Casey      | Wilson    |                2 |       46.20 |
|           3 | Jordan     | Davis     |                2 |       40.00 |
|           2 | Taylor     | Smith     |                2 |       39.00 |
|           8 | Cameron    | Thomas    |                2 |       29.00 |
|           6 | Jamie      | Miller    |                2 |       28.20 |

## 4. How much completed sales revenue did Stan Tap generate on November 15, 2026?

| Sales_Date | Net_Sales_Revenue |
|---|---|
| 2026-11-15 |             74.00 |

## 5. How many completed walk-in orders have no customer recorded?

| Completed_Walk_In_Orders |
|---|
|                        3 |

## 6. Which available menu items cost more than the average available menu item?

| Menu_Item_ID | Item_Name         | Current_Price |
|---|---|---|
|            1 | Cheeseburger      |         12.00 |
|            2 | Chicken Sandwich  |         11.00 |
|            3 | Chicken Wings     |         10.00 |
|            4 | Nachos            |          9.00 |
|            5 | Mozzarella Sticks |          8.00 |

## 7. Which draft beer items generate the most revenue from completed orders?

| Menu_Item_ID | Item_Name           | Units_Sold | Net_Sales_Revenue |
|---|---|---|---|
|           10 | Domestic Draft Beer |         16 |             48.00 |
|           11 | Craft Draft Beer    |          3 |             21.00 |

## 8. How many units and how much revenue come from appetizers and entrees on completed orders?

| Category  | Units_Sold | Net_Sales_Revenue |
|---|---|---|
| Appetizer |         16 |            132.40 |
| Entree    |         10 |            108.00 |

## 9. Which registered customers have never placed an order?

| Customer_ID | First_Name | Last_Name | Email                   |
|---|---|---|---|
|           9 | Avery      | Moore     | avery.moore@example.com |
|          10 | Sam        | Martin    | NULL                    |

## 10. Which events generate the most revenue, and how many completed orders are associated with each?

| Event_ID | Event_Name                   | Completed_Orders | Net_Sales_Revenue |
|---|---|---|---|
|        1 | College Football Watch Party |                4 |             77.00 |
|        4 | Sunday Football Watch Party  |                3 |             74.00 |
|        2 | Sports Trivia Night          |                3 |             60.40 |
|        3 | Pool Tournament              |                3 |             53.00 |
