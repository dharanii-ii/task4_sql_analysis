## Delivered orders ordered by date

order_id | customer_id | order_date | status
--- | --- | --- | ---
1008 | 6 | 2026-04-01 | Delivered
1007 | 2 | 2026-03-15 | Delivered
1005 | 4 | 2026-02-13 | Delivered
1004 | 3 | 2026-02-02 | Delivered
1002 | 2 | 2026-01-11 | Delivered
1001 | 1 | 2026-01-05 | Delivered

## INNER JOIN: detailed delivered order lines

order_id | customer_name | product_name | quantity | unit_price | line_total
--- | --- | --- | --- | --- | ---
1001 | Aarav Sharma | Wireless Mouse | 2 | 799.0 | 1598.0
1001 | Aarav Sharma | Coffee Mug | 1 | 349.0 | 349.0
1002 | Meera Iyer | Bluetooth Headphones | 1 | 2499.0 | 2499.0
1002 | Meera Iyer | Cotton T-Shirt | 3 | 599.0 | 1797.0
1004 | Kabir Khan | Running Shoes | 1 | 3199.0 | 3199.0
1004 | Kabir Khan | Desk Lamp | 2 | 1199.0 | 2398.0
1005 | Ananya Rao | Cotton T-Shirt | 2 | 599.0 | 1198.0
1005 | Ananya Rao | Coffee Mug | 4 | 349.0 | 1396.0
1007 | Meera Iyer | Wireless Mouse | 1 | 799.0 | 799.0
1007 | Meera Iyer | Desk Lamp | 1 | 1199.0 | 1199.0
1008 | Priya Nair | Coffee Mug | 2 | 349.0 | 698.0

## LEFT JOIN + view: customer lifetime value

customer_name | city | completed_orders | total_revenue
--- | --- | --- | ---
Meera Iyer | Bengaluru | 2 | 6294.0
Kabir Khan | Mumbai | 1 | 5597.0
Rohan Gupta | Pune | 1 | 4998.0
Ananya Rao | Hyderabad | 1 | 2594.0
Aarav Sharma | Delhi | 1 | 1947.0
Priya Nair | Unknown | 1 | 698.0

## GROUP BY with SUM and AVG

category | units_sold | category_revenue | average_selling_price
--- | --- | --- | ---
Electronics | 6 | 9894.0 | 1649.0
Fashion | 6 | 6194.0 | 1465.67
Home | 10 | 6040.0 | 689.0

## Subquery: customers above average revenue

customer_name | total_revenue
--- | ---
Meera Iyer | 6294.0
Kabir Khan | 5597.0
Rohan Gupta | 4998.0

## View usage: top products

product_name | category | units_sold | revenue
--- | --- | --- | ---
Bluetooth Headphones | Electronics | 3 | 7497.0
Desk Lamp | Home | 3 | 3597.0
Running Shoes | Fashion | 1 | 3199.0
Cotton T-Shirt | Fashion | 5 | 2995.0
Coffee Mug | Home | 7 | 2443.0

## Null handling with COALESCE

customer_id | customer_name | cleaned_city | state
--- | --- | --- | ---
1 | Aarav Sharma | Delhi | Delhi
2 | Meera Iyer | Bengaluru | Karnataka
3 | Kabir Khan | Mumbai | Maharashtra
4 | Ananya Rao | Hyderabad | Telangana
5 | Rohan Gupta | Pune | Maharashtra
6 | Priya Nair | Unknown city | Kerala
