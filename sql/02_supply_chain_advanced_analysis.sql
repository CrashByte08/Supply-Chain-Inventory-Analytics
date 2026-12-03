-- 1. Supplier performance ranking

WITH supplier_metrics AS (
    SELECT
        supplier,
        COUNT(*) AS total_records,
        AVG(lead_time_days) AS avg_lead_time,
        AVG(order_accuracy::INT) * 100 AS accuracy_rate,
        AVG(backorder::INT) * 100 AS backorder_rate
    FROM supply_chain
    GROUP BY supplier
)
SELECT
    supplier,
    total_records,
    ROUND(avg_lead_time::NUMERIC, 2) AS avg_lead_time,
    ROUND(accuracy_rate::NUMERIC, 2) AS accuracy_rate_pct,
    ROUND(backorder_rate::NUMERIC, 2) AS backorder_rate_pct,
    RANK() OVER (ORDER BY avg_lead_time ASC) AS lead_time_rank
FROM supplier_metrics
ORDER BY lead_time_rank;

-- 2. Identify high-risk warehouses

SELECT
    warehouse,
    ROUND(AVG(capacity_utilisation_pct)::NUMERIC, 2)
        AS avg_utilisation,
    COUNT(*) FILTER (
        WHERE inventory_status = 'Low Inventory'
    ) AS low_inventory_records,
    COUNT(*) FILTER (
        WHERE backorder = TRUE
    ) AS backorder_records
FROM supply_chain
GROUP BY warehouse
ORDER BY backorder_records DESC,
         low_inventory_records DESC;

-- 3. Backorder rate by category

SELECT
    category,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE backorder = TRUE)
        AS backorder_records,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE backorder = TRUE)
        / NULLIF(COUNT(*), 0),
        2
    ) AS backorder_rate_pct
FROM supply_chain
GROUP BY category
ORDER BY backorder_rate_pct DESC;

-- 4. Monthly demand trend

SELECT
    year,
    month,
    month_name,
    SUM(units_sold) AS total_units_sold,
    SUM(transportation_cost) AS total_transportation_cost
FROM supply_chain
GROUP BY year, month, month_name
ORDER BY year, month;

-- 5. Warehouse capacity risk

SELECT
    warehouse,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (
        WHERE capacity_utilisation_pct > 90
    ) AS high_utilisation_records,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE capacity_utilisation_pct > 90
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS high_utilisation_rate_pct
FROM supply_chain
GROUP BY warehouse
ORDER BY high_utilisation_rate_pct DESC;

-- 6. Supplier and category combinations

SELECT
    supplier,
    category,
    COUNT(*) AS total_records,
    ROUND(AVG(lead_time_days)::NUMERIC, 2)
        AS avg_lead_time,
    ROUND(AVG(backorder::INT)::NUMERIC * 100, 2)
        AS backorder_rate_pct
FROM supply_chain
GROUP BY supplier, category
ORDER BY backorder_rate_pct DESC,
         avg_lead_time DESC;

-- 7. Regional operation scorecard

SELECT
    region,
    COUNT(*) AS total_records,
    SUM(units_sold) AS total_units_sold,
    ROUND(AVG(lead_time_days)::NUMERIC, 2)
        AS avg_lead_time,
    ROUND(AVG(order_accuracy::INT)::NUMERIC * 100, 2)
        AS accuracy_rate_pct,
    ROUND(AVG(backorder::INT)::NUMERIC * 100, 2)
        AS backorder_rate_pct,
    ROUND(AVG(capacity_utilisation_pct)::NUMERIC, 2)
        AS avg_capacity_utilisation
FROM supply_chain
GROUP BY region
ORDER BY total_units_sold DESC;

-- 8. Inventory and demand comparision

SELECT
    category,
    ROUND(AVG(inventory_level)::NUMERIC, 2)
        AS avg_inventory,
    ROUND(AVG(units_sold)::NUMERIC, 2)
        AS avg_units_sold,
    ROUND(
        AVG(inventory_level - units_sold)::NUMERIC,
        2
    ) AS avg_inventory_demand_difference
FROM supply_chain
GROUP BY category
ORDER BY avg_inventory_demand_difference ASC;

-- 9. Categories ranked by inventory-demand difference

SELECT
    category,
    ROUND(AVG(inventory_level)::NUMERIC, 2)
        AS avg_inventory,
    ROUND(AVG(units_sold)::NUMERIC, 2)
        AS avg_units_sold,
    ROUND(AVG(inventory_level - units_sold)::NUMERIC, 2)
        AS avg_inventory_demand_difference
FROM supply_chain
GROUP BY category
ORDER BY avg_inventory_demand_difference ASC;