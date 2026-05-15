# Amazon Delivery Analysis Project 🚚📊

This project provides a comprehensive end-to-end data analysis of Amazon delivery operations. It combines the power of **Python** for data cleaning and manipulation with **PostgreSQL** for deep analytical querying and data engineering.

## 🛠 Project Workflow

### 1. Data Preprocessing & Manipulation (Python)
The initial stage focused on preparing the raw data for analysis using Python (Pandas). Key steps included:
* **Standardization:** Converted all column names to lowercase for consistency and easier SQL integration.
* **Data Cleaning:** Handled missing values (NaNs) and removed unnecessary rows that didn't contribute to the analysis.
* **Outlier Treatment:** Identified and handled anomalous data points, specifically within the "Age" demographics.
* **Exploratory Data Analysis (EDA):** Created various visualizations to explore data distributions and identify initial patterns.

### 2. Analytical SQL & Data Engineering (PostgreSQL)
After cleaning, the data was migrated to a PostgreSQL environment for deeper technical processing:
* **Data Engineering:** Structured the database schema and optimized data types for performance.
* **Business Logic:** Developed complex SQL queries to answer critical business questions and derive actionable insights.

### 3. Insights & Recommendations
The final phase involved synthesizing the findings into a formal report. This included:
* Identifying key bottlenecks and trends in the delivery process.
* Proposing data-driven solutions to solve identified business problems.

---

## 📁 Repository Structure

| File Name | Description |
| :--- | :--- |
| `Amazon_delivery.ipynb` | Jupyter Notebook containing Python preprocessing, cleaning, and EDA. |
| `Data_Engineering.sql` | SQL script for database schema creation and data structuring. |
| `Business_questions.sql` | SQL queries designed to answer specific analytical business questions. |
| `AMAZON DELIVERY ANALYSIS.docx` | Final report documenting discoveries and strategic recommendations. |

---

## 🚀 Technologies Used
* **Languages:** Python (Pandas, Matplotlib/Seaborn), SQL.
* **Database:** PostgreSQL.
* **Tools:** Jupyter Notebook, Microsoft Word.

---

## 📖 How to Use
1. Run the `Amazon_delivery.ipynb` notebook to generate the cleaned dataset.
2. Import the cleaned data into your PostgreSQL instance.
3. Execute `Data_Engineering.sql` to set up the environment.
4. Run `Business_questions.sql` to see the analytical results.
5. Refer to the `.docx` file for the final business summary.
