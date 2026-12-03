-- 1. Overall business KPIs

SELECT
    COUNT(*) AS total_records,
    SUM(units_sold) AS total_units_sold,
    ROUND(AVG(units_sold)::NUMERIC, 2) AS avg_units_sold,
    ROUND(AVG(inventory_level)::NUMERIC, 2) AS avg_inventory,
    ROUND(AVG(lead_time_days)::NUMERIC, 2) AS avg_lead_time,
    ROUND(AVG(transportation_cost)::NUMERIC, 2)
        AS avg_transportation_cost,
    ROUND(AVG(capacity_utilisation_pct)::NUMERIC, 2)
        AS avg_capacity_utilisation
FROM supply_chain;

-- 2. Demand by product category

SELECT
    category,
    SUM(units_sold) AS total_units_sold,
    ROUND(AVG(units_sold)::NUMERIC, 2) AS avg_units_sold
FROM supply_chain
GROUP BY category
ORDER BY total_units_sold DESC;

-- 3. Warehouse performance

SELECT
    warehouse,
    ROUND(AVG(inventory_level)::NUMERIC, 2)
        AS avg_inventory,
    ROUND(AVG(capacity_utilisation_pct)::NUMERIC, 2)
        AS avg_capacity_utilisation,
    SUM(units_sold) AS total_units_sold
FROM supply_chain
GROUP BY warehouse
ORDER BY avg_capacity_utilisation DESC;

-- 4. Supplier lead-time analysis

SELECT
    supplier,
    COUNT(*) AS total_records,
    ROUND(AVG(lead_time_days)::NUMERIC, 2)
        AS avg_lead_time,
    MAX(lead_time_days) AS max_lead_time,
    MIN(lead_time_days) AS min_lead_time
FROM supply_chain
GROUP BY supplier
ORDER BY avg_lead_time DESC;

-- 5. Backorder analysis

SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE backorder = TRUE)
        AS backorder_records,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE backorder = TRUE)
        / NULLIF(COUNT(*), 0),
        2
    ) AS backorder_rate_pct
FROM supply_chain;

-- 6. Regional transportation costs

SELECT
    region,
    SUM(transportation_cost) AS total_transportation_cost,
    ROUND(AVG(transportation_cost)::NUMERIC, 2)
        AS avg_transportation_cost,
    SUM(units_sold) AS total_units_sold
FROM supply_chain
GROUP BY region
ORDER BY total_transportation_cost DESC;

-- 7. Order accuracy by region

SELECT
    region,
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE order_accuracy = TRUE)
        AS accurate_records,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE order_accuracy = TRUE)
        / NULLIF(COUNT(*), 0),
        2
    ) AS accuracy_rate_pct
FROM supply_chain
GROUP BY region
ORDER BY accuracy_rate_pct DESC;

-- 8. Inventory status distribution

SELECT
    inventory_status,
    COUNT(*) AS total_records,
    ROUND(AVG(inventory_level)::NUMERIC, 2)
        AS avg_inventory,
    ROUND(AVG(capacity_utilisation_pct)::NUMERIC, 2)
        AS avg_utilisation
FROM supply_chain
GROUP BY inventory_status
ORDER BY total_records DESC;

-- 9. Warehouse rank by backorders

SELECT
    warehouse,
    COUNT(*) AS backorder_records
FROM supply_chain
WHERE backorder = TRUE
GROUP BY warehouse
ORDER BY backorder_records DESC;