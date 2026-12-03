# Supply Chain SQL Analysis — Business Findings

## 1. Overall Performance
- Total records: 1200
- Total units sold: 640671
- Average lead time: 15.74
- Average inventory: 2530.47
- Average capacity utilisation: 35.48

## 2. Supplier Performance
- Supplier with lowest average lead time: Supplier A
- Supplier with highest average lead time: Supplier B
- Supplier with highest backorder rate: Supplier D

## 3. Warehouse Performance
- Warehouse with highest average utilisation: Warehouse 2
- Warehouse with most low-inventory records: Warehouse 3
- Warehouse with most backorder records: Warehouse 1

## 4. Product Demand
- Highest-demand category: Clothing
- Category with highest backorder rate: Furniture
- Category with lowest inventory-demand difference: Furniture

## 5. Regional Performance
- Region with highest transportation costs: North
- Region with highest order accuracy: East
- Region with highest backorder rate: North

## Key Business Observations

1. **Furniture Drives the Highest Backorder Rate Amid Tighter Stock Buffers:** While the overall backorder rate sits at 9.67% across 1,200 records, **Furniture** exhibits the highest backorder rate at **12.42%** (compared to 7.32% for Electronics). This aligns with inventory buffers, as Furniture holds the lowest average inventory-to-demand surplus (1,874.08 units) among all categories, whereas Clothing maintains the largest buffer (2,097.17 units) and leads total sales volume (168,642 units).
2. **North Region Leads Sales Volume but Faces Operational Friction:** The **North** region generates the highest total units sold (170,175 units) and incurs the highest total transportation cost (~$2.50M), yet it suffers from the longest average lead time (**16.11 days**) and highest regional backorder rate (**11.04%**). Conversely, the **East** region achieves the highest operational efficiency with a **93.31%** order accuracy rate and the lowest backorder rate (**8.10%**), though it carries the highest average transportation cost per order ($7,977.15).
3. **Supplier Performance Shows a Lead-Time and Backorder Correlation:** **Supplier A** ranks first across key reliability metrics, delivering the fastest average lead time (**15.23 days**), highest order accuracy (**92.31%**), and lowest backorder rate (**7.05%**). In contrast, slower suppliers experience substantially higher fulfillment bottlenecks, with **Supplier D** recording a **12.21%** backorder rate and **Supplier B** posting the slowest average lead time at **16.17 days**.
4. **Demand Stabilized at High Volume From 2022 Onward:** Following sparse, intermittent order records in 2020 and 2021, monthly demand scaled and stabilized into a consistent operational cadence from January 2022 through December 2024, regularly ranging between **13,123 and 19,407 units sold per month** (peaking in October 2024).
5. **Warehouse 1 Leads Sales Throughput but Suffers the Most Backorders:** **Warehouse 1** handles the highest sales volume (**222,346 units sold**) while maintaining a lower average inventory (2,498.72 units) than Warehouse 2 (2,614.61 units), resulting in the highest backorder count at **44 records** (compared to 38 at Warehouse 2 and 34 at Warehouse 3).
6. **Low-Inventory Alerts in Warehouse 3 Do Not Translate to High Backorders:** Although **Warehouse 3** records the lowest average inventory (2,479.96 units), lowest capacity utilization (**34.80%**), and highest frequency of low-inventory alerts (**69 records**—38.0% more than Warehouse 1 and 46.8% more than Warehouse 2), it maintains the lowest actual backorder count (**34 records**), indicating effective replenishment timing compared to Warehouse 1.

## Strategic Recommendations

1. **Increase Safety Stock Buffers for Furniture:** Furniture carries the highest category backorder rate (**12.42%**) alongside the smallest inventory-to-demand surplus (1,874.08 units). Raising reorder points and safety stock thresholds specifically for Furniture SKUs will directly reduce missed fulfillment.
2. **Reallocate Stock from Warehouse 2 to Warehouse 1:** Warehouse 2 holds the highest average inventory (2,614.61 units) and capacity utilization (**36.66%**) despite moving the fewest units (205,064), whereas Warehouse 1 leads sales volume (222,346 units) with the highest backorder count (44). Rebalancing stock allocation toward Warehouse 1—and consolidating excess space across facilities averaging ~35% utilization—will improve fulfillment rates.
3. **Shift Order Volume Toward Supplier A and Audit Suppliers D & B:** **Supplier A** outperforms all vendors across lead time (**15.23 days**), accuracy (**92.31%**), and backorders (**7.05%**). Prioritizing Supplier A for high-demand categories while enforcing stricter SLA penalties or dual-sourcing on **Supplier D** (12.21% backorder rate) and **Supplier B** (16.17-day lead time) will stabilize upstream supply.
4. **Resolve Fulfillment Bottlenecks in the North Region:** Because the **North** region generates the highest unit demand (170,175 units) and highest total freight spend (~$2.50M) while experiencing the slowest lead times (**16.11 days**) and highest backorders (**11.04%**), regional routing optimization and pre-positioning inventory closer to North distribution hubs will yield the largest operational payoff.
5. **Audit South Region Picking Accuracy and East Region Freight Rates:** Target quality-control checks in the **South** region to lift its lagging **89.36%** order accuracy up toward the East region's 93.31% benchmark, while renegotiating carrier contracts in the **East** region to bring down its elevated per-order transportation cost ($7,977.15 vs. $7,327.69 in the South).