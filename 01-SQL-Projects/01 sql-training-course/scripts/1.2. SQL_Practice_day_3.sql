/* Vendor performance analysis
Intermediate DQL

Business scenario
BatteryCo management wants to identify vendors whose products have been purchased by customers.
They want a report showing vendor performance.

vendor_id			Vendor ID
vendor_name			Vendor name
total_products		Number of inventory products supplied
total_orders		Number of orders involving their products
total_quantity		Total quantity ordered 

Conditions:
1. Include vendors whose products have been ordered.
2. Count distinct inventory products.
3. Count distinct orders.
4. Calculate total quantity ordered.
5. Display vendors with more than 10 total units ordered.
6. Sort by total quantity in descending order. */
-- 
SELECT 
    v.vendor_id AS [Vendor ID],
    v.vendor_name AS [Vendor Name],
    COUNT(DISTINCT i.stock_id) AS [Number of Inventory Products Supplied],
    COUNT(DISTINCT o.order_id) AS [Number of Orders Involving Their Products],
    SUM(o.qty) AS [Total Quantity Ordered]
FROM vendors v
INNER JOIN inventory i 
    ON v.vendor_id = i.vendor_id
INNER JOIN orders o 
    ON i.stock_id = o.stock_id
GROUP BY 
    v.vendor_id, 
    v.vendor_name
HAVING 
    SUM(o.qty) > 10
ORDER BY 
    [Total Quantity Ordered] DESC;


