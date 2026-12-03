# Supply Chain & Inventory Analytics

## Project Overview

This project analyses supply chain and inventory operations using Python, Pandas, PostgreSQL, SQL and Power BI.

The objective is to explore product demand, inventory levels, supplier lead times, warehouse capacity utilisation, backorders and transportation costs to identify operational patterns and potential improvement opportunities.

## Business Objectives

- Analyse product demand across categories and regions.
- Evaluate inventory levels and warehouse capacity utilisation.
- Compare supplier lead-time performance.
- Investigate backorder patterns.
- Examine transportation costs across regions.
- Evaluate order accuracy and operational performance.
- Develop data-driven operational recommendations.

## Technology Stack

- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **Database:** PostgreSQL
- **Query Language:** SQL
- **Visualisation:** Power BI
- **Development Tools:** Jupyter Notebook, VS Code, pgAdmin

## Dataset

The project uses the Inventory & Supply Chain Dataset, containing 1,200 records and 15 original fields.

**Dataset source:** [Inventory & Supply Chain Dataset](https://github.com/Nabisha40/inventory-supply-chain-analysis)

The original dataset is not included in this repository. Users must obtain it separately and place it in the appropriate local directory before running the notebooks.

This dataset is used as a practice business case. Its records should not be interpreted as verified operational data from a real company.

## Project Workflow

### 1. Data Understanding
- Inspected dataset structure and data types.
- Examined descriptive statistics.
- Checked missing values and duplicate records.
- Explored categorical and numerical variables.

### 2. Data Cleaning and Exploratory Analysis
- Standardised column names.
- Converted data types.
- Checked data quality.
- Created time-based and operational features.
- Analysed category demand, warehouse inventory, supplier lead times, backorders and regional transportation costs.

### 3. SQL Analysis
- Created a PostgreSQL database and imported the cleaned dataset.
- Performed aggregations and filtering.
- Used CTEs and window functions.
- Analysed supplier performance, warehouse risks, inventory-demand differences and regional operational metrics.

### 4. Power BI Dashboard
- Developed an interactive two-page report.
- Created KPI measures using DAX.
- Visualised demand, inventory, warehouse utilisation, supplier lead times, backorders and transportation costs.

## Dashboard

### Supply Chain Overview

![Supply Chain Overview](reports/screenshots/supply_chain_overview.png)

### Inventory & Operations

![Inventory & Operations](reports/screenshots/inventory_operations.png)

## Repository Structure

```text
Supply-Chain-Inventory-Analytics/
│
├── data/
│   └── processed/
│       └── supply_chain_cleaned.csv
│
├── notebooks/
│   ├── 01_supply_chain_data_understanding.ipynb
│   └── 02_supply_chain_data_cleaning_eda.ipynb
│
├── sql/
│   ├── 01_supply_chain_basic_analysis.sql
│   └── 02_supply_chain_advanced_analysis.sql
│
├── dashboards/
│   ├── Supply_Chain_Inventory_Dashboard.pbix
│   └── Supply_Chain_Inventory_Dashboard.pdf
│
├── reports/
│   ├── screenshots/
│   ├── sql_exports/
│   └── sql_findings.md
│
├── README.md
├── requirements.txt
└── .gitignore
```

## How to Run

Follow these steps to reproduce the analysis locally.

### Step 1: Clone the Repository

Open PowerShell or a terminal and run:

```bash
git clone https://github.com/CrashByte08/Supply-Chain-Inventory-Analytics
```

Navigate into the project directory:

```bash
cd Supply-Chain-Inventory-Analytics
```

### Step 2: Set Up the Python Environment

Create a virtual environment:

```bash
python -m venv .venv
```

Activate it on Windows:

```powershell
.venv\Scripts\activate
```

Install the required dependencies:

```bash
pip install -r requirements.txt
```

### Step 3: Obtain the Dataset

Download the original CSV dataset from the [source repository](https://github.com/Nabisha40/inventory-supply-chain-analysis).

Create the following local directory:

```text
data/raw/
```

Place the downloaded file inside it using this filename:

```text
Inventory_SupplyChain_Dataset.csv
```

The raw dataset is required to execute the notebooks but is intentionally not tracked in this GitHub repository.

### Step 4: Run the Python Notebooks

Open the project in VS Code or Jupyter Notebook.

Run the notebooks in numerical order:

1. `notebooks/01_supply_chain_data_understanding.ipynb`
2. `notebooks/02_supply_chain_data_cleaning_eda.ipynb`

Execute the cells sequentially.

The data cleaning and feature engineering workflow produces the processed dataset:

```text
data/processed/supply_chain_cleaned.csv
```

### Step 5: Perform PostgreSQL Analysis

1. Open pgAdmin and connect to your PostgreSQL server.
2. Create a database named `supply_chain_analytics`.
3. Create the `supply_chain` table using the appropriate column names and data types from the cleaned dataset.
4. Import `data/processed/supply_chain_cleaned.csv` into the table.
5. Open and execute the SQL scripts in the following order:

   - `sql/01_supply_chain_basic_analysis.sql`
   - `sql/02_supply_chain_advanced_analysis.sql`

6. Review the query results and export the required analysis outputs when needed.

### Step 6: Open the Power BI Dashboard

Open the Power BI report:

```text
dashboards/Supply_Chain_Inventory_Dashboard.pbix
```

If Power BI requests a data source location, point it to the local processed CSV:

```text
data/processed/supply_chain_cleaned.csv
```

Refresh the data to view the dashboard.

The exported PDF version is also available in the `dashboards/` directory.

## Key Analytical Areas

- Product demand by category and region.
- Warehouse inventory and capacity utilisation.
- Supplier lead-time performance.
- Backorder patterns across warehouses and categories.
- Transportation cost distribution.
- Order accuracy across regions.
- Inventory-demand differences.

## Important Analytical Considerations

- Warehouse capacity utilisation is calculated using recorded inventory divided by recorded capacity.
- Inventory-demand difference is a comparative metric, not a verified stock balance.
- Backorder records represent flagged records, not necessarily the number of individual units backordered.
- Dataset patterns are descriptive and do not establish causation.
- Operational thresholds used in the analysis are analytical assumptions.

## Author

Mechanical Engineer | Data Analytics | Python, SQL & Power BI
