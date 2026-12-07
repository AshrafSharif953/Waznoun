# قايمة نسخة 1.0

الميزات اللي ينفع نقول عليها 1.0 بشرط واحد: الجرد بيقول «كامل»، وفيه اختبار بيستورد الملف اللي الجرد بيسميه، وبيستدعي الدالة اللي بيسميها، وبيعمل `assert` على الناتج. الاستدعاء لوحده بيثبت إن الدالة بتشتغل مش إن السلوك متأكد منه، فمش بيتحسب. اللي أقرب من كده بيتطبع في التقرير كسؤال يتراجع بالعين، مش بيتحول لقايمة.

| # | الميزة | القسم | الكود | اختبارات بتستدعيها |
|---|---|---|---|---|
| 4 | Smart Column Mapping | استيراد البيانات ومعالجة الملفات | `waznoun/schema.py: detect_mapping, detect_kind; dbconnect.suggest_mapping` |  |
| 153 | Data Source Management | إدارة المشاريع والملفات | `waznoun/sources.py: list/add/remove/refresh` |  |
| 86 | Margin Erosion Detection | اكتشاف المشاكل والتنبيهات | `waznoun/anomaly.py margin_erosion + detect_all` |  |
| 91 | Sales Forecasting | التوقعات والتحليل المستقبلي | `waznoun/forecast.py: forecast_revenue` |  |
| 5 | Automatic Data Type Detection | استيراد البيانات ومعالجة الملفات | `waznoun/schema.py: parse_dates, to_number, detect_currency, parse_hours` |  |
| 45 | Break-Even Analysis | التحليل المالي | ``waznoun/breakeven.py`` |  |
| 16 | Customer Name Standardization | تنظيف البيانات وجودتها | `waznoun/names.py: norm, groups, suspects, unify, apply_aliases, suggest` |  |
| 27 | Before & After Comparison | تنظيف البيانات وجودتها | `waznoun/reconcile.py: build, totals, removal_reasons` |  |
| 66 | Customer Lifetime Value | تحليل العملاء | ``waznoun/clv.py`` |  |
| 70 | Customer Retention Rate | تحليل العملاء | ``waznoun/retention.py`` |  |
| 77 | Customer Cohort Analysis | تحليل العملاء | ``waznoun/retention.py`` |  |
| 169 | KPI Benchmarking | التحليل المتقدم وإدارة القرارات | `waznoun/targets.py compare_kpis + كارت المستهدفات في النظرة العامة` |  |
| 170 | Budget vs Actual Analysis | التحليل المتقدم وإدارة القرارات | `waznoun/targets.py compare_months + كارت الموازنة في صفحة المبيعات` |  |
| 2 | Direct Database Connection | استيراد البيانات ومعالجة الملفات | `waznoun/dbconnect.py: url_from, list_tables, preview (SQLAlchemy: SQL Server, MySQL/MariaDB, PostgreSQL, SQLite). PostgreSQL وMySQL وSQLite متجربين على قاعدة حقيقية؛ SQL Server مبني ومتجرّب على الكود بس، والتطبيق بيقول ده للمستخدم` |  |
| 6 | Saved Import Profiles | استيراد البيانات ومعالجة الملفات | `waznoun/profiles.py + صفحة البيانات (اختيار ملف محفوظ، حفظ، مسح)` |  |
| 9 | Import Preview | استيراد البيانات ومعالجة الملفات | `waznoun/ui/preview.py + page_preview` |  |
| 19 | Currency Normalization | تنظيف البيانات وجودتها | `waznoun/fx.py: parse_rates, missing_rates, convert (أسعار يدخلها المستخدم وبتتسجل)` |  |
| 21 | Outlier Detection | تنظيف البيانات وجودتها | `waznoun/outliers.py: bounds, find_outliers, apply_outliers` |  |
| 39 | Discount Impact Analysis | التحليل المالي | `waznoun/discounts.py + كارت الخصومات في صفحة المنتجات` |  |
| 44 | Financial Period Comparison | التحليل المالي | `waznoun/compare.py: compare_periods, headline` |  |
| 57 | Product Affinity Analysis | تحليل المنتجات والمبيعات | ``waznoun/affinity.py`` |  |
| 59 | Sales Channel Analysis | تحليل المنتجات والمبيعات | ``waznoun/channels.py`` |  |
| 61 | Salesperson Performance Analysis | تحليل المنتجات والمبيعات | ``waznoun/channels.py`` |  |
| 67 | Customer Churn Detection | تحليل العملاء | `waznoun/churn.py: churn_table + صفحة العملاء والتقرير` |  |
| 82 | Unusual Discount Detection | اكتشاف المشاكل والتنبيهات | ``waznoun/discounts.py`` |  |
| 103 | Ask Your Data | مساعد الذكاء الاصطناعي | `waznoun/assistant.py: ask` |  |
| 104 | Automatic Insight Generation | مساعد الذكاء الاصطناعي | `waznoun/insights.py: recommendations` |  |
| 158 | Local Encryption | الأمان والخصوصية | `waznoun/sealed.py + store.save_project` |  |
| 201 | Company profile | 70.9 | `waznoun/company.py: understand, build, apply, summary` | `test_company.py`, `test_company_ui.py` |
| 202 | Order policy (EOQ, safety stock, reorder point) | 70.9 | `waznoun/eoq.py: solve, from_file, per_product` | `test_eoq.py` |

## اللي مش في 1.0

- جزئي: **50** ميزة، والناقص منها مكتوب صف صف في `docs/feature-audit.md`.
- ناقص: **28** ميزة.
- الميزتين الجداد (ملف الشركة، وموديول الطلب) لسه عليهم علامة «جديد» لحد ما يتراجعوا.

الاختبار بيثبت إن الملف والدالة بيتلمسوا، مش إن كل سلوك مغطى. الصفوف اللي دليلها ضعيف متسابة بره القايمة.
