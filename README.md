## Zepto Product Analysis — SQL
A end-to-end SQL project analysing a Zepto grocery product dataset. Covers database design, data exploration, cleaning, and business insights using MySQL.

## 📁 Project structure
zepto-sql-analysis/
├── README.md
├── zepto_project.sql
└── zepto_data.csv

## 🛠 Tools used
- MySQL & MySQL Workbench

📊 What I explored
| Area | Questions answered |
|------|-------------------|
| Data exploration | Row counts, nulls, category breakdown, stock status |
| Data cleaning | Removed zero-price rows, fixed paise→rupee conversion |
| Discount analysis | Top 10 best-value products, categories with highest avg discount |
| Inventory | Out-of-stock high-MRP products, total inventory weight per category |
| Revenue | Estimated revenue per category |
| Value analysis | Price per gram, product weight segmentation |

## 💡 Key findings
- Several products had prices stored in paise — cleaned and converted to rupees
- Products with MRP > ₹500 but discount < 10% were flagged as poor value
- Identified top 5 categories offering the best average discount
- Price-per-gram analysis revealed which products offer the best weight-based value

## ▶ How to run
1. Import `zepto_data.csv` into a table called `zepto`
2. Open `zepto_project.sql` in MySQL Workbench
3. Run queries section by section
