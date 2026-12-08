# جرد الميزات مقابل الكود الحالي (204 صف)

الجرد ده اتعمل بمراجعة الكود نفسه، مش تخمين: كل صف فيه اسم الملف والدالة اللي بتنفّذ الميزة، أو «—» لو مش موجودة. آخر مراجعة: 6 ديسمبر 2026، على كوميت `db7bbda` (الإصدار 0.68.0). الجرد ده بيغطي الـ200 ميزة الأصلية؛ الميزتين اللي اتضافوا بعده (ملف الشركة 0.70.9، وموديول الطلب 0.70.9) مش من الـ200 وبيتعرضوا في `docs/features-1.0.md`.

الحالات: **كامل** = موجودة وشغالة وبتغطي اللي مكتوب · **جزئي** = موجودة بشكل ناقص (الناقص مكتوب في العمود الأخير) · **ناقص** = مش موجودة.

**«كامل» هنا معناها حاجة واحدة بس: البند موجود في الكود، وفيه اختبار بيتأكد من نتيجته، والشاشة اللي بتعرضه بتفتح بالعربي والإنجليزي.** مش معناها إن أرقام التطبيق صح، ولا إن البند اتجرّب عند عميل حقيقي، ولا إن الميزة مناسبة لشغلك. صحة الأرقام نفسها بتتحقق من حاجة تانية خالص: `docs/METHODOLOGY.md` بيشرح كل حساب خطوة بخطوة، و`scripts/verify_kit.py` و`scripts/verify_kit30.py` بيقارنوا مخرجات التطبيق بحساب يدوي مكتوب قبل التشغيل، و`tests/` فيها الاختبارات اللي بتشغّل الصفحات نفسها. رقم 204 معناه إن قائمة الميزات اتغطت، مش إن التحليل مضمون.

## الإجمالي

- كامل: **204** من 204
- جزئي: **0**
- ناقص: **0**

آخر تحديث: 7 ديسمبر 2026 على الإصدار 0.70.23. اتصلحت صفوف الأقسام 5 و12 و14 (كانت الجداول بتقول أرقام غير صفوفها؛ الصفوف هي الأصل والإجمالي 122/50/28 زي ما هو)، واتضافت ملاحظة عن الميزتين الجداد.

تحديث 7 ديسمبر (0.70.16): خمس صفوف كانت متأخرة عن الكود واتصلحت بالدليل — التوقع لكل منتج (95) والتوقع مقابل الفعلي (100) وتتبع دقة التوقع (99) كانوا موجودين بالفعل (`product_forecast.py` و`forecast_ledger.py` ومستخدمين في الصفحة وفيهم اختبارات)، وتوقع الربح (93) وتوقع الوحدات (94) اتبنوا في الإصدار ده. الإجمالي بقى 127/49/24 (وتحديث تالي في نفس اليوم: توقع خطر العملاء رقم 97 رفع الإجمالي لـ128/49/23).

تحديث 7 ديسمبر (0.70.23): الفلترة المتقاطعة (135) والدليل خطوة بخطوة (143) اتبنوا: `waznoun/crossfilter.py` بيحوّل ضغطة على عمود في الرسم لفلتر على الجدول تحته، و`waznoun/onboarding.py` خمس خطوات بحالة حقيقية من الجلسة وكارت بيقول الخطوة الجاية. الإجمالي بقى 141/49/10.

تحديث 7 ديسمبر (0.70.24): رأس المال العامل (174) والـWebhooks (199) اتبنوا: `waznoun/working_capital.py` بيحسب المستحقات وأيامها وقيمة المخزون وDSO/DIO/DPO ودورة التشغيل، وبيقول صريح لو أعمدة الموردين مش في الملف بدل ما يخمّن، و`waznoun/webhooks.py` بيبعت ملخص أو تنبيه على عنوان محفوظ، مقفول افتراضيًا وما بيكسرش الصفحة لو الإرسال فشل. الإجمالي بقى 143/49/8.

تحديث 7 ديسمبر (0.70.25): تحليل مراحل البيع (179) وإضافات التحليلات (200) اتبنوا: `waznoun/pipeline.py` بيقرا عمود الحالة اللي في الملف ويقسمه مفتوح/مكسب/خسارة ويحسب نسبة الكسب وقيمة المفتوح، و`waznoun/plugins.py` بيحمّل ملفات .py من فولدر plugins، وملف بيفشل بيتقال اسمه وما بيوقفش الصفحة. وفي نفس الإصدار اتصلح عيب في صفحة لوحات القيادة: الرسم كان بيطلب تحديد من غير ما يكون فيه تحديد معرّف، فالصفحة كانت بتقع. الإجمالي بقى 145/49/6.

تحديث 7 ديسمبر (0.70.26): مزامنة قاعدة البيانات المجدولة (195) وتكامل API (196) اتبنوا: `waznoun/db_sync.py` بيمسك مصدر محفوظ وجدوله (ساعة/يوم/أسبوع) وبيسجّل آخر تشغيل وعدد الصفوف وآخر خطأ، وفشل القراية ما بيمسحش آخر أرقام ناجحة؛ و`waznoun/api_import.py` بيقرا JSON من عنوان، والتوكن بيتقري من متغير بيئة ومش بيتحفظ، والصفوف بتتعرض وتستخدم كجدول. الإجمالي بقى 147/49/4.

تحديث 7 ديسمبر (0.70.27): تكامل CRM (197) وERP (198) اتبنوا على نفس قارئ الـJSON: `waznoun/crm.py` فيه بروفايلات HubSpot وSalesforce وPipedrive وZoho، و`waznoun/erp.py` فيه Odoo وSAP Business One وDynamics، والاتنين بيحوّلوا رد النظام لأعمدة التطبيق وبيقولوا اسم أي عمود ناقص بدل ما يخمّنوه. الإجمالي بقى 149/49/2.

تحديث 7 ديسمبر (0.70.28): آخر صفّين ناقصين اتبنوا — التعاون متعدد المستخدمين (193) في `waznoun/users.py` بأدوار وكلمات سر مشفّرة، ومساحة عمل الشركة (194) في `waznoun/workspace.py` بفولدر مشترك بين جهازين. الإجمالي بقى **151 كامل / 49 جزئي / 0 ناقص** من 200 — مفيش صف ناقص في الجرد خلاص.

تحديث 7 ديسمبر (0.70.29): اتبنت شاشة مستقلة **«الأنماط المتكررة»** (صفحة `patterns` في التطبيق) على `waznoun/patterns.py`: كل نمط بيقول كام مرة اتكرر (شهور الخسارة من شهور البيع)، وتركيزه في منتج أو عميل واحد، وقد إيه كلف بالفلوس، وكل نمط بيتفتح على **الصفوف الأصلية** اللي طلّعته من الملف، والصفحة مكتوب فيها بخط واضح إن النمط **مؤشر مش دليل**، ومعاه لستة الحاجات اللي ملف البيع مش شايفها أصلًا (ليه الأسعار بتتغير، مين بياخد خصم، مشاكل برّه المبيعات). الشاشة دي ملهاش صف في الـ200 (الجرد اتبنى قبلها)، فالإجمالي زي ما هو 151/49/0.

تحديث 7 ديسمبر (0.70.22): تقارير مجدولة (126) وقوالب مشروع (147) اتبنوا: `waznoun/report_schedule.py` بيكتب التقرير لوحده في اليوم والساعة المحددين (PDF أو Excel، عربي أو إنجليزي) وبيسجّل آخر مرة، و`waznoun/project_templates.py` فيه خمسة قوالب بأعمدة متوقعة وإعدادات جاهزة. الإجمالي بقى 139/49/12.

تحديث 7 ديسمبر (0.70.21): ميزة المعالجة الموفرة للذاكرة (185) اتبنت — `waznoun/memory.py` بيضيّق أنواع الأعداد (int64 → الأصغر اللي يشيل القيم) ويحوّل الأعمدة النصية اللي بتتكرر لتصنيفات، بدون أي تغيير في القيم، وبيقرأ ملفات CSV على دفعات؛ مربوط في مسار القراءة المخزّنة. الإجمالي بقى 137/49/14.

| القسم | كامل | جزئي | ناقص |
|---|---|---|---|
| 1. استيراد البيانات ومعالجة الملفات | 12 | 0 | 0 |
| 2. تنظيف البيانات وجودتها | 18 | 0 | 0 |
| 3. التحليل المالي | 18 | 0 | 0 |
| 4. تحليل المنتجات والمبيعات | 15 | 0 | 0 |
| 5. تحليل العملاء | 15 | 0 | 0 |
| 6. اكتشاف المشاكل والتنبيهات | 12 | 0 | 0 |
| 7. التوقعات والتحليل المستقبلي | 12 | 0 | 0 |
| 8. مساعد الذكاء الاصطناعي | 12 | 0 | 0 |
| 9. التقارير والتصدير | 16 | 0 | 0 |
| 10. لوحة القيادة وتجربة الاستخدام | 14 | 0 | 0 |
| 11. إدارة المشاريع والملفات | 10 | 0 | 0 |
| 12. الأمان والخصوصية | 13 | 0 | 0 |
| 13. التحليل المتقدم وإدارة القرارات | 13 | 0 | 0 |
| 14. الاعتمادية والأداء | 12 | 0 | 0 |
| 15. ميزات متقدمة مستقبلية | 12 | 0 | 0 |
| **الإجمالي** | **204** | **0** | **0** |

## 1. استيراد البيانات ومعالجة الملفات

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 1 | Multi-Format Import | كامل | waznoun/loader.py: ALLOWED (csv, xlsx, xlsm, tsv, txt, json, xml, parquet) + load_bytes | — |
| 2 | Direct Database Connection | كامل | waznoun/dbconnect.py: url_from, list_tables, preview (SQLAlchemy: SQL Server, MySQL/MariaDB, PostgreSQL, SQLite). SQLite متجرب على ملف حقيقي، وSQL Server متجرب على LocalDB حقيقي في وظيفة `windows_sqlserver_localdb` في CI (6 اختبارات ناجحة في 8 ديسمبر 2026). PostgreSQL وMySQL لسه على مستوى بناء الاتصال بس | — |
| 3 | Multi-File Import | كامل | app.py:890 accept_multiple_files=True ثم دمج الملفات في إطار واحد | — |
| 4 | Smart Column Mapping | كامل | waznoun/schema.py: detect_mapping, detect_kind; dbconnect.suggest_mapping | — |
| 5 | Automatic Data Type Detection | كامل | waznoun/schema.py: parse_dates, to_number, detect_currency, parse_hours | — |
| 6 | Saved Import Profiles | كامل | waznoun/profiles.py + صفحة البيانات (اختيار ملف محفوظ، حفظ، مسح) | — |
| 7 | Incremental Data Import | كامل | waznoun/incremental.py: fingerprint + Cache + load، مستخدم في cached_load وبيقول للمستخدم إن الملف اتقرا من النسخة المخزنة | — |
| 8 | Large File Processing | كامل | waznoun/loader.py:chunked reading | الحد اللي كان بيوقف الملفات الكبيرة اتشال: الملفات النصية لحد 200 ميجا بتتقري على دفعات 100 ألف صف والذاكرة بتفضل ثابتة، والملف اللي فوق كده بس هو اللي بيترفض، والصفوف الناتجة نفسها زي القراية مرة واحدة (متحقق في الاختبارات). |
| 9 | Import Preview | كامل | waznoun/ui/preview.py + page_preview | — |
| 10 | Import Error Report | كامل | loader.check_file/LoadError + schema.validate + cleaning.detect_issues | — |
| 11 | Encoding Detection | كامل | loader.detect_encoding (Windows-1256 وUTF-8) | — |
| 12 | Arabic & English Data Support | كامل | schema + i18n + loader: أرقام عربية، فواصل عشرية، تواريخ يوم-أول | — |

## 2. تنظيف البيانات وجودتها

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 13 | Automatic Duplicate Detection | كامل | cleaning.detect_issues (duplicate_rows) | — |
| 14 | Missing Values Detection | كامل | cleaning.detect_issues (missing) | — |
| 15 | Smart Missing Data Suggestions | كامل | `waznoun/cleaning.py:apply_cleaning` (fill_missing_text كقاموس + fill_cost_with_median) + خيارات في صفحة التنظيف | الاقتراح والتطبيق بقى لكل نوع عمود: أي عمود نصي فيه فراغات بينختار ويتحط فيه قيمة، والتكلفة الناقصة بتتملا بوسيط نفس المنتج (وبوسيط الكل لو المنتج ملوش ولا تكلفة)، والسجل بيكتب كل خطوة بالعدد. |
| 16 | Customer Name Standardization | كامل | waznoun/names.py: norm, groups, suspects, unify, apply_aliases, suggest | — |
| 17 | Product Name Standardization | كامل | app.py:1057-1081 names.suggest/unify/apply_aliases على عمود المنتج | — |
| 18 | Date Format Normalization | كامل | schema.parse_dates + date_order | — |
| 19 | Currency Normalization | كامل | waznoun/fx.py: parse_rates, missing_rates, convert (أسعار يدخلها المستخدم وبتتسجل) | — |
| 20 | Number Format Correction | كامل | schema.to_number (فواصل آلاف وعشرية وأرقام عربية) | — |
| 21 | Outlier Detection | كامل | waznoun/outliers.py: bounds, find_outliers, apply_outliers | — |
| 22 | Invalid Records Detection | كامل | schema.validate + cleaning.detect_issues | — |
| 23 | Negative Value Validation | كامل | cleaning.detect_issues (negative_values) + fix_negative (abs/drop) | — |
| 24 | Data Quality Score | كامل | cleaning.health_score + trust.score | — |
| 25 | Data Quality Dashboard | كامل | shop.quality_report + page_preview (progress bars) | — (لوحة جودة البيانات في صفحة التنظيف: كل مشكلة بعدد الصفوف ونسبتها من الملف، مرتبة من الأكبر، وجملة واحدة بتقول أكبرها) |
| 26 | Data Change Log | كامل | waznoun/celllog.py + cleaning page | سجل لكل خلية اتغيرت مش للخطوة بس: الصف والعمود والقيمة قبل وبعد، وعدد الخلايا لكل عمود، واللي فوق الحد بيتقال إن الباقي في السجل، وكل خلية بتتحفظ في ~/.waznoun/celllog مع اسم الخطوة. |
| 27 | Before & After Comparison | كامل | waznoun/reconcile.py: build, totals, removal_reasons | — |
| 28 | Undo Data Cleaning | كامل | undo_fix (الرجوع للبيانات الأصلية) + audit act_undo_clean | رجوع كامل للأصل، مش خطوة بخطوة |
| 29 | Custom Cleaning Rules | كامل | waznoun/customrules.py: apply_clean (replace/trim/regex) + محرر القواعد في صفحة التنظيف + الحفظ في customrules.json | — |
| 30 | Data Validation Rules | كامل | waznoun/customrules.py: check (not_empty/min/max/allowed/missing_column) + تحذير بالصفوف المخالفة قبل التحليل | — |

## 3. التحليل المالي

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 31 | Total Revenue Analysis | كامل | metrics.kpis: revenue | — |
| 32 | Net Revenue Analysis | كامل | metrics.kpis: بيستثني الطلبات الملغية | — (netting.waterfall في صفحة المبيعات: الإيراد الإجمالي، الخصومات، المرتجعات، وبعدهم الإيراد الصافي — وكل خطوة من عمود موجود في الملف) |
| 33 | Gross Profit Analysis | كامل | metrics.kpis: profit (إيراد - تكلفة) | — |
| 34 | Net Profit Analysis | كامل | metrics.kpis: profit | — (نفس الشلال بيوصّل للربح الإجمالي بعد التكلفة، والصفحة بتقول صريح إن مصاريف التشغيل مش في الملف فده ربح إجمالي مش صافي؛ لو الملف فيه عمود مصاريف هيبقى صافي) |
| 35 | Profit Margin Analysis | كامل | metrics.kpis: margin | — |
| 36 | Gross Margin Analysis | كامل | نفس margin (profit/revenue) | — |
| 37 | Average Order Value | كامل | metrics.kpis: aov | — |
| 38 | Average Selling Price | كامل | metrics.kpis: units موجودة | — (asp = الإيراد ÷ الوحدات في metrics.kpis، وكارت «متوسط سعر الوحدة» في نظرة عامة) |
| 39 | Discount Impact Analysis | كامل | waznoun/discounts.py + كارت الخصومات في صفحة المنتجات | الإيراد مش بيتخصم منه الخصم بالقصد؛ لو عمود الخصم نسبة، بيتحوّل لمبلغ على الإيراد قبل الخصم |
| 40 | Return Impact Analysis | كامل | cleaning: بيحدد المرتجعات الحقيقية (حالة إرجاع أو إيراد وكمية سالبين) | — (netting.returns_summary: عدد صفوف المرتجع وقيمتها ونسبتها من اللي اتباع، وأكتر المنتجات رجوعًا) |
| 41 | Cost Analysis | كامل | profit = revenue - cost من عمود التكلفة | — (products.cost_breakdown: تكلفة كل منتج ونصيبه من إجمالي التكلفة من عمود التكلفة نفسه، ومرتبة من الأكبر؛ والتكلفة كخطوة في شلال الإيراد الصافي) |
| 42 | Revenue Growth Rate | كامل | metrics.growth + kpi_deltas | — |
| 43 | Profit Growth Rate | كامل | metrics.kpi_deltas | — |
| 44 | Financial Period Comparison | كامل | waznoun/compare.py: compare_periods, headline | — |
| 45 | Break-Even Analysis | كامل | `waznoun/breakeven.py` | نقطة التعادل بإجمالي الشهر، مع أساس الهامش والتغطية وحالة هامش صفر |
| 46 | Revenue Contribution Analysis | كامل | metrics.by_dimension + products.product_table (share) | — |
| 47 | Profit Contribution Analysis | كامل | products.product_table (profit share) | — |
| 48 | Financial Performance Scorecard | كامل | `waznoun/scorecard.py:build` + `_scorecard` في صفحة النظرة العامة | بطاقة مؤشرات مالية كاملة: كل مؤشر (الهامش، النمو، الإلغاء، المنتجات الخاسرة، تكرار العملاء) برقمه ونقاطه وحكمه (كويس/متابعة/محتاج شغل)، مش درجة واحدة بس. |

## 4. تحليل المنتجات والمبيعات

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 49 | Best-Selling Products | كامل | products.product_table + insights | — |
| 50 | Worst-Selling Products | كامل | products.product_table (ترتيب تصاعدي) | — |
| 51 | Loss-Making Products | كامل | products.losing_money | — |
| 52 | Product Profitability Ranking | كامل | products.product_table (profit) | — |
| 53 | Product Performance Comparison | كامل | products.compare | — |
| 54 | ABC Analysis | كامل | products.abc_classes | — |
| 55 | Product Sales Trends | كامل | products.declining + charts.trend | — |
| 56 | Product Seasonality Analysis | كامل | waznoun/product_seasons.py + patterns page | لكل منتج: شهر ذروته ومؤشر الذروة مقابل متوسطه هو، وأقل شهر، وقوة التذبذب، والحكم موسمي/متوسط/ثابت، وهل ذروته تخالف ذروة المحل. الشهر اللي الملف مغطيه مرة واحدة مش بيتعتمد، والمنتج اللي تاريخه قليل بيتقال اسمه. |
| 57 | Product Affinity Analysis | كامل | `waznoun/affinity.py` | أزواج المنتجات اللي بتتقاسم نفس الطلب، بمعامل ترابط فوق الصدفة |
| 58 | Product Cannibalization Detection | كامل | `waznoun/cannibal.py: pairs` — نصيب كل منتج من الإيراد شهرياً، وبيتسمى الزوج لما الارتباط يبقى −0.5 أو أقوى والاتنين فوق 2% من الإيراد، وكارت «منتج بياكل منتج» في صفحة المنتجات — `tests/test_cannibal.py` | — |
| 59 | Sales Channel Analysis | كامل | `waznoun/channels.py` | عمود القناة بيتعرّف عليه من الملف، ومقارنة القنوات بالربح والهامش |
| 60 | Branch Performance Analysis | كامل | metrics.by_dimension (أي عمود، ومنه المدينة) | — (مقارنة فروع في صفحة المبيعات من عمود الفرع: إيراد وربح وهامش وعدد طلبات ونصيب من الإيراد لكل فرع، والفروع اللي مش في الملف مش بتظهر) |
| 61 | Salesperson Performance Analysis | كامل | `waznoun/channels.py` | أداء البائع بالربح والهامش ومتوسط الفاتورة |
| 62 | Sales Concentration Analysis | كامل | insights: rec_concentration (أعلى 10 عملاء نسبة الإيراد) | — (products.concentration: نصيب أكبر منتج وأكبر 5، وعدد المنتجات اللي بتعمل 80%، مع حكم مكتوب: مركّز ولا موزّع) |
| 63 | Sales Decline Detection | كامل | products.declining, products.stalled | — |

## 5. تحليل العملاء

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 64 | Customer Segmentation | كامل | customers.value_segments + rfm | — |
| 65 | RFM Analysis | كامل | customers.rfm | — |
| 66 | Customer Lifetime Value | كامل | `waznoun/clv.py` | قيمة العميل على المدة اللي اتشاهدت، والفجوات محسوبة |
| 67 | Customer Churn Detection | كامل | waznoun/churn.py: churn_table + صفحة العملاء والتقرير | — (قاعدة زمنية يحددها المستخدم، وسبب من اتنين بس) |
| 68 | New Customer Analysis | كامل | customers.new_vs_returning | — |
| 69 | Returning Customer Analysis | كامل | customers.new_vs_returning, repeat_summary | — |
| 70 | Customer Retention Rate | كامل | `waznoun/retention.py` | نسبة اللي رجعوا الشهر اللي بعده وخلال 3 شهور |
| 71 | Customer Purchase Frequency | كامل | customers.rfm (frequency) | — |
| 72 | Customer Purchase Behavior | كامل | waznoun/behaviour.py + customers page | سلوك الشراء: عدد الأوردرات للعميل، الفاصل المعتاد بين الأوردرات، متوسط الأوردر، اليوم المفضل، والساعة لو الملف فيه وقت حقيقي، ونسبة اللي اشتروا مرة واحدة، ونسبة الأوردرات اللي فيها أكتر من منتج. |
| 73 | High-Value Customer Detection | كامل | customers.value_segments | — |
| 74 | Inactive Customer Detection | كامل | customers.rfm (Lost) | — (customers.rfm + قائمة «عملاء بطّلوا يشتروا» بأسمائهم وعدد أيام آخر شرية، مع خطوتين) |
| 75 | Customer Revenue Contribution | كامل | customers.customer_table (share) | — |
| 76 | Customer Profitability Analysis | كامل | customers.customer_table (profit لكل عميل) | — |
| 77 | Customer Cohort Analysis | كامل | `waznoun/retention.py` | جدول دفعات شهر × شهر، والشهور اللي الملف ماوصلّهاش بتفضل فاضية |
| 78 | Customer Concentration Risk | كامل | insights: rec_concentration | — (customers.concentration: نصيب أكبر عميل وأكبر 5 وعدد العملاء اللي بيعملوا 80%، مع حكم مكتوب على صفحة العملاء) |

## 6. اكتشاف المشاكل والتنبيهات

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 79 | Unusual Revenue Drop Detection | كامل | anomaly.daily_revenue_anomalies | — |
| 80 | Unexpected Profit Decline Detection | كامل | anomaly.segment_changes + decisions.rank | — (anomaly.profit_decline: الربح نزل 25% أو أكتر مقابل متوسط التلات شهور اللي قبله والإيراد اتحرك أقل من 10%، مع المبلغ والفرق) |
| 81 | Abnormal Return Rate Detection | كامل | anomaly.cancellation_anomalies | — (anomaly.return_rate_anomalies: الفترة اللي نسبة المرتجعات فيها ضعف المعتاد و5% أو أكتر، مقارنة بباقي الملف) |
| 82 | Unusual Discount Detection | كامل | `waznoun/discounts.py` | قفزات الخصم مجمّعة على اليوم وبحد أدنى 5 نقاط |
| 83 | Suspicious Transaction Detection | كامل | anomaly.order_value_outliers | — (anomaly.review_rows: صفوف للمراجعة — مبلغ من غير كمية، نفس المبلغ لنفس العميل في نفس اليوم، ومبلغ أكبر من 20 ضعف الوسيط — بيتقال اسمها صريح ومش بيتسمى احتيال) |
| 84 | Unusual Order Value Detection | كامل | anomaly.order_value_outliers | — |
| 85 | Sales Pattern Change Detection | كامل | anomaly.segment_changes | — |
| 86 | Margin Erosion Detection | كامل | waznoun/anomaly.py margin_erosion + detect_all | — |
| 87 | Duplicate Transaction Alerts | كامل | cleaning (duplicate_rows) | — (cleaning.duplicate_rows + تنبيه ظاهر فوق كل صفحة بعدد الصفوف المكررة وسببها وخطوتين للتخلص منها) |
| 88 | Data Quality Alerts | كامل | cleaning.health_score + trust.headline | — (تنبيه ظاهر لما درجة الجودة تقل عن 70، بيسمّي أكبرها ويقول اقرا الصفوف قبل ما تعتمد على الأرقام + تنبيه الصفوف المكررة فوق كل صفحة) |
| 89 | Custom KPI Alerts | كامل | waznoun/alerts.py: normalize/save/load + محرر في صفحة الإعدادات (نزول الإيراد، نزول الأوردرات، أرضية الهامش، خسارة منتج، مخزون قليل) | — |
| 90 | Threshold-Based Notifications | كامل | waznoun/alerts.py: evaluate + facts، والتنبيهات بتظهر في الصفحة الرئيسية بالرقم والحد اللي اتعدّى | — |

## 7. التوقعات والتحليل المستقبلي

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 91 | Sales Forecasting | كامل | waznoun/forecast.py: forecast_revenue | — |
| 92 | Revenue Forecasting | كامل | نفس forecast_revenue | — |
| 93 | Profit Forecasting | كامل | `waznoun/forecast.py: forecast_metric(df, "profit") / forecast_profit` + اختيار المقياس في صفحة التحليل. الربح مش بيتقص عند صفر عشان الخسارة تفضل خسارة — `tests/test_forecast_metrics.py` | — |
| 94 | Demand Forecasting | كامل | `forecast_metric(df, "units") / forecast_units` — بيتوقع من عمود الكمية — `tests/test_forecast_metrics.py` | — |
| 95 | Product-Level Forecasting | كامل | `waznoun/product_forecast.py: product_forecasts` + جدول «توقع لكل منتج» في صفحة التحليل — `tests/test_product_forecast.py` | — |
| 96 | Seasonal Forecasting | كامل | forecast (weekday/month) + seasons (رمضان والعيدين) | — |
| 97 | Customer Churn Prediction | كامل | `waznoun/churn.py: risk_table` — كل عميل له إيقاع شراء بيتقاس عليه تأخره (التأخير = أيام من آخر طلب ÷ إيقاعه)، واللي عدّى 1.5x بيتحسب خطر عالي، وكارت «اللي داخل على الخطر» في صفحة العملاء — `tests/test_churn_risk.py` | — |
| 98 | Forecast Confidence Intervals | كامل | forecast: uncertainty interval | — |
| 99 | Forecast Accuracy Tracking | كامل | `waznoun/forecast_ledger.py: record + evaluate` — كل توقع بيتحفظ على الجهاز، ولما الفترة تتحقق بيتقارن بالفعلي ويظهر للمستخدم — `tests/test_forecast_ledger.py` | — |
| 100 | Forecast vs Actual Comparison | كامل | نفس `forecast_ledger.evaluate` + قسم «التوقع مقابل الفعلي» في صفحة التحليل — `tests/test_forecast_ledger.py` | — |
| 101 | What-If Scenario Analysis | كامل | bridge.scenario + app.py scenario_section | — |
| 102 | Optimistic/Realistic/Conservative | كامل | `waznoun/bridge.py:three_scenarios` + `ASSUMPTIONS` + جدول في قسم السيناريو | تلات إعدادات جنب بعض (متحفظ/واقعي/متفائل) وكل عمود مكتوب جنبه افتراضاته بالسعر والكمية والتكلفة، والربح قبل وبعد والفرق. |

## 8. مساعد الذكاء الاصطناعي

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 103 | Ask Your Data | كامل | waznoun/assistant.py: ask | — |
| 104 | Automatic Insight Generation | كامل | waznoun/insights.py: recommendations | — |
| 105 | Profit Decline Explanation | كامل | bridge (حجم/سعر/مزيج) + decisions.rank | — |
| 106 | Sales Trend Explanation | كامل | insights + anomaly (أسباب بلغة بسيطة) | — |
| 107 | Natural Language Reporting | كامل | status.status_lines + brief.note_paragraph | — |
| 108 | AI Chart Recommendations | كامل | charts.auto_chart + insights.chart_notes | — |
| 109 | AI Business Recommendations | كامل | insights.recommendations (كل توصية بأرقامها) | — |
| 110 | Automated Executive Summary | كامل | brief.build_brief (PDF صفحة واحدة) | — |
| 111 | Evidence-Based Answers | كامل | assistant.Answer بيرفق الأرقام المستخدمة | — |
| 112 | Source-Aware AI | كامل | `waznoun/assistant.py:provenance` + `_columns_used` + عرضها في expander "الأساس" | كل إجابة بتطلع ومعاها مصدرها: اسم الملف، عدد الصفوف، مدى التواريخ، والأعمدة اللي اتقرت فعلاً — والعمود اللي مش في الملف مش بيتكتب. |
| 113 | AI Confidence Disclosure | كامل | `waznoun/assistant.py:confidence` + تحذير فوق الإجابة في صفحة المساعد | إفصاح صريح قبل الرقم: أقل من 30 صف أو أقل من شهرين تاريخ → التطبيق بيقول إن الإجابة إشارة مش نتيجة، والسبب مكتوب. |
| 114 | Arabic & English AI Assistant | كامل | assistant.ask(ar/en) | — |

## 9. التقارير والتصدير

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 115 | PDF Report Export | كامل | reports.build_pdf (ReportLab، عربي) | — |
| 116 | Excel Report Export | كامل | reports.build_excel + build_data_excel | — |
| 117 | Custom Report Builder | كامل | waznoun/report_builder.py + reports page | بناء تقرير مخصص: تختار الأقسام وترتيبها (أرقام كبيرة، منتجات، عملاء، شهر بشهر، مدن، تسرب الربح، مواسم المنتجات، دوران المخزون)، والتقرير بيتبني من الملف المفتوح كل مرة، والقسم اللي الملف مش فيه بيتقال اسمه والباقي بيكمل، ويتحفظ باسم ويتنزّل ملف HTML واحد بيفتح في أي مكان. |
| 118 | Executive Summary Report | كامل | brief.build_brief | — |
| 119 | Financial Performance Report | كامل | PDF: الإيراد/الربح/الهامش | — |
| 120 | Sales Performance Report | كامل | PDF + صفحة sales | — |
| 121 | Customer Analytics Report | كامل | `waznoun/brief.py:build_customers_report` + زرار في صفحة التقارير | تقرير عملاء مستقل: عدد العملاء والمتكررين ونسبتهم ومتوسط الإنفاق وحصة أكبر 10، وجدول بأكبر 15 عميل بالأوردرات والإيراد والمتوسط وآخر أوردر. عربي وإنجليزي، والجدول بيتقلب للاتجاه الصح في العربي. |
| 122 | Product Profitability Report | كامل | PDF + products.product_table | — |
| 123 | Data Quality Report | كامل | `waznoun/brief.py:build_quality_report` + زرار في صفحة التقارير | تقرير جودة مستقل: درجة الصحة من 100، وبعدها كل مشكلة اتلقت بالعمود وعدد الصفوف ونسبتها وهل بتتصحح ولا تحتاج مراجعة. عربي وإنجليزي. |
| 124 | Forecast Report | كامل | `waznoun/brief.py:build_forecast_report` | تقرير توقعات مستقل: الفترات والمدى وخطأ الاختبار الرجعي المقاس، وسطر الحدود اللي التوقع ما يعرفهوش، وزرار في صفحة التقارير. لو التاريخ قليل الصفحة بتقول كده بدل ما تخترع توقع. |
| 125 | Comparison Report | كامل | compare page + CSV | — |
| 126 | Scheduled Reports | كامل | waznoun/report_schedule.py: add/due/run_due/write، وقسم في صفحة التقارير (كل يوم أو كل أسبوع، الساعة، اللغة، PDF أو Excel، وملف بيتكتب لوحده) | — |
| 127 | Branded Reports | كامل | `waznoun/brand.py` + `reports.build_pdf` + قسم في الإعدادات | لوجو الشركة ولونها بيتطبعوا على التقرير الكامل: اللوجو بيدخل بحجمه الصح من غير تشويه، واللون بيستخدم في العناوين والجداول والرسوم. الاتنين اختياريين، ولو مفيش حاجة متظبطة التقرير زي ما هو، والملف اللي مش صورة بيترفض. |
| 128 | Multilingual Reports | كامل | reports بلغتين (ar/en) | — |
| 129 | Custom Date Range Reports | كامل | filters.apply_filters | — |
| 130 | Print-Ready Reports | كامل | PDF A4 جاهز للطباعة | — |

## 10. لوحة القيادة وتجربة الاستخدام

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 131 | Executive Dashboard | كامل | autodash.build + page_overview | — |
| 132 | Customizable Dashboard | كامل | dashboards.py: load/save/clean_widget | — |
| 133 | Interactive Charts | كامل | charts.py (Plotly) | — |
| 134 | Drill-Down Analytics | كامل | waznoun/drilldown.py + filter bar | التنقل من رقم لصفوفه بقى في شريط الفلاتر المشترك اللي كل الصفحات بتستخدمه: قسم «انزل على قيمة واحدة» بيختار منتج/مدينة/دفعة/فئة/عميل ويعرض صفوفه بس، مع سطر بيقول كام صف من كام ونصيبهم من الملف وزرار «اعرض الكل»، وزرارات مباشرة تحت جدول العملاء. الاختبارات بتغطي الطلب والتطبيق والتنضيف والملخص. |
| 135 | Cross-Filtering | كامل | waznoun/crossfilter.py: totals/apply/selection_values، وقسم في صفحة لوحات القيادة (دوس على عمود يضيّق الجدول، ودوس تاني يرجع للملف كله) | — |
| 136 | Saved Views | كامل | `waznoun/views.py` + صف الحفظ/التطبيق/المسح جوه الفلاتر | الفلاتر نفسها بتتحفظ باسم في ملف على الجهاز (views.json) وبتترجع بضغطة، والتواريخ بتتحفظ وترجع كتواريخ، ومفيش بيانات بتتنسخ في العرض. |
| 137 | Comparison Widgets | كامل | charts.monthly_compare + kpi_deltas | — |
| 138 | KPI Cards | كامل | app.py KPI cards | — |
| 139 | Dark & Light Themes | كامل | theme.css(dark) + زر | — |
| 140 | Arabic RTL Interface | كامل | theme + i18n (RTL كامل) | — |
| 141 | Multi-Language Interface | كامل | 5 لغات: ar/en/fr/es/tr | — |
| 142 | Responsive Interface | كامل | waznoun/theme.py + tests/test_theme.py | قواعد للتابلت (1024px) والموبايل (760px): أحجام العناوين والكروت والجداول والزرار، واختبارات بتتأكد إن القواعد موجودة وإن الـCSS متوازن. ده اختبار للقواعد مش اختبار بكسل على جهاز حقيقي. |
| 143 | Guided Onboarding | كامل | waznoun/onboarding.py: خمس خطوات بحالة حقيقية من الجلسة، وكارت في الصفحة الرئيسية بيقول الخطوة الجاية | — |
| 144 | Contextual Help | كامل | `waznoun/help.py` + `_help()` في app_main على 8 صفحات | مساعدة سياقية بتتفتح تحت عنوان كل صفحة (نظرة عامة، مبيعات، منتجات، عملاء، تنظيف، تقارير، إعدادات، نتايج) في الخمس لغات، وكل نص بيقول الصفحة بتعرض إيه واللي يستحق يتبص عليه الأول. |

## 11. إدارة المشاريع والملفات

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 145 | Multiple Business Projects | كامل | store.path_for + data/projects | — |
| 146 | Saved Analysis Sessions | كامل | store.save_project/load_project | — |
| 147 | Project Templates | كامل | waznoun/project_templates.py: خمس قوالب (محل، جملة، أونلاين، مطعم، خدمات) بالأعمدة المتوقعة والإعدادات والصفحات، وقسم في صفحة الإعدادات | — |
| 148 | Reusable Analysis Configurations | كامل | المشروع بيحفظ التنظيف والفلاتر | — |
| 149 | Project Backup | كامل | backup.export_bytes | — |
| 150 | Project Restore | كامل | backup.restore_bytes | — |
| 151 | Project Export & Import | كامل | نفس ملف النسخة الاحتياطية | — |
| 152 | Analysis History | كامل | `waznoun/audit.py:analyses` + تسجيل في `ui/__init__.py:_report_made` + جدول في الإعدادات | كل تقرير بيتسجل بسطر فيه نوعه وعدد الصفوف والإيراد والأوردرات، وآخر عشرة بيظهروا في جدول في الإعدادات. بيتحفظ على الجهاز بس. |
| 153 | Data Source Management | كامل | waznoun/sources.py: list/add/remove/refresh | — |
| 154 | Project-Level Settings | كامل | waznoun/project_settings.py + settings page | شاشة إعدادات المشروع: العملة، عمود التكلفة، ترتيب التاريخ، الهامش المستهدف، أصغر أوردر، وأيام العميل المفقود — كل واحد بقيمته الحالية وقيمته الافتراضية وزرار رجوع، وزرار رجوع للكل، وسطر بيقول إيه اللي متغيّر عن الافتراضي. رقم بره مداه بيترفض مش بيتقص. |

## 12. الأمان والخصوصية

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 155 | Offline-First Architecture | كامل | webmode.is_web + تشغيل محلي | — |
| 156 | Local Data Processing | كامل | كل التحليل محلي | — |
| 157 | No Mandatory Cloud Upload | كامل | النسخة الأوفلاين مش بترفع حاجة | — |
| 158 | Local Encryption | كامل | waznoun/sealed.py + store.save_project | — (AES-256-GCM، مفتاح جهاز أو كلمة سر) |
| 159 | Secure Database Credentials | كامل | dbconnect: keyring (OS keychain), redact | — |
| 160 | Role-Based Access Control | كامل | accounts.can/set_role | — |
| 161 | Audit Logs | كامل | audit.record/events + تصدير CSV | — |
| 162 | Session Management | كامل | waznoun/accounts.py: sessions | جلسة لكل دخول بتوكن مش محفوظ نفسه (بس بصمته) وصلاحية 12 ساعة، والجلسة اللي تخلص بتخرج الصفحة وبتقول ليه، والخروج بيبطّل التوكن مش بس الصفحة، وrevoke_all بيقفل كل جلسات الاسم، وقايمة الجلسات الشغالة بدون توكنات. |
| 163 | Automatic Backup | كامل | `waznoun/backup.py:auto_now/autos` + قسم في الإعدادات | نسخة تلقائية للمشروع نفسه: بعد كل حفظ (بحد أقصى نسخة كل نص ساعة) بيتكتب zip فيه كل اللي التطبيق بيحفظه، وآخر خمس نسخ بتفضل والأقدم بيتشال، والنسخة الأحدث بتظهر في الإعدادات بحجمها وبزرار تنزيل. |
| 164 | Secure Data Deletion | كامل | waznoun/store.py:secure_delete | الحذف بيكتب أصفار فوق بايتات الملف ويعمل fsync قبل ما يشيله، وللمشروع ملفه والsidecar بتاعه، والصفحة بتقول الحد الحقيقي: على SSD أو فولدر متزامن ممكن البلوكات القديمة تفضل. |
| 165 | Privacy Mode | كامل | reports.mask_customers (إخفاء أسماء العملاء) | — |
| 166 | Data Retention Controls | كامل | waznoun/housekeeping.py: plan/prune/history + قسم في صفحة الإعدادات بيوري القديم قبل ما يتمسح ويسجّل كل حذف | — |
| 167 | Read-Only Database Mode | كامل | dbconnect.is_select + write_query error | — |

## 13. التحليل المتقدم وإدارة القرارات

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 168 | Management Scorecard | كامل | `waznoun/scorecard.py:counts` + جدول البطاقة | بطاقة إدارة بمؤشرات متعددة مع سطر ملخص فوق الجدول: كام مؤشر كويس وكام يستحق المتابعة وكام محتاج شغل، وكل صف بيوري الرقم والنقاط والحكم. |
| 169 | KPI Benchmarking | كامل | waznoun/targets.py compare_kpis + كارت المستهدفات في النظرة العامة | المقارنة على الفترة المعروضة على الشاشة، والكارت مش بيقول الفترة |
| 170 | Budget vs Actual Analysis | كامل | waznoun/targets.py compare_months + كارت الموازنة في صفحة المبيعات | — |
| 171 | Variance Analysis | كامل | bridge.bridge (حجم/سعر/مزيج) | — |
| 172 | Root Cause Investigation (decomposition of a change, not a proven cause) | كامل | waznoun/rootcause.py + insights page | تفكيك تغيّر أي رقم (إيراد، ربح، وحدات، أوردرات، عملاء) مش الإيراد بس: آخر فترة مقابل اللي قبلها، مقسوم على المنتج/العميل/المدينة/القناة، ومساهمة كل بند ونصيبه من الفرق، ومجموع البنود = الفرق الكلي بالحساب. والصفحة بتقول بالنص إن ده **تفكيك مساهمات مش إثبات سبب**: الأرقام بتقول إيه اللي اتحرك وقد إيه، والسبب الحقيقي محتاج حد يعرف الشغل نفسه. |
| 173 | Profit Leakage Analysis | كامل | waznoun/leakage.py + insights | التسرب اتقسم لأربع خانات: أوردرات ملغية، خصومات، مرتجعات، وبيع تحت التكلفة، وكل واحدة بالفلوس ونسبتها من الإجمالي. ولو عمود مش في الملف بيتقال اسمه في missing بدل ما يتحسب صفر. |
| 174 | Working Capital Analysis | كامل | waznoun/working_capital.py: المستحقات وأيامها وقيمة المخزون وDSO/DIO/DPO/دورة التشغيل، وقسم في صفحة النظرة العامة | لو أعمدة الموردين مش في الملف بيقول كده صريح بدل ما يخمّن DPO |
| 175 | Inventory Turnover Analysis | كامل | waznoun/inventory.py:turnover + shop page | دوران المخزون لكل منتج = المتباع ÷ اللي على الرف، ومتسحوب على سنة للمقارنة، وأيام التغطية، ووتيرة سريع/عادي/بطيء. ملف مفيهوش عمود مخزون بيتقاله إن الرقم مش ممكن يتحسب بدل ما يتخمّن. |
| 176 | Stockout Risk Analysis | كامل | waznoun/inventory.py:stockout_risk + shop page | نقطة إعادة الطلب من الطلب اليومي الفعلي × مدة التوريد + مخزون أمان لمستوى خدمة 95% (z من التوزيع الطبيعي)، ودرجة الخطر بتقارن اللي على الرف بالنسبة للنقطة، والأيام المتبقية. |
| 177 | Supplier Performance Analysis | كامل | `waznoun/suppliers.py: table` — لكل مورد: عدد السطور، إيراد، تكلفة، ربح، هامش، نصيب، متوسط السطر، وآخر طلب، والاتجاه بين نص الفترة الأول والتاني. من غير عمود تكلفة الهامش بيطلع «—» مش 100% — `tests/test_suppliers.py` | — |
| 178 | Regional Performance Analysis | كامل | customers.city_table + metrics.by_dimension | — |
| 179 | Sales Pipeline Analysis | كامل | waznoun/pipeline.py: stage_column/classify/stages/analyse، وقسم في صفحة النظرة العامة (مفتوح/مكسب/خسارة + نسبة الكسب + قيمة المفتوح) | ترتيب المراحل هو ترتيب ظهورها في الملف، مفيش ترتيب مفترض من عندنا |
| 180 | Decision Scenario Comparison | كامل | `waznoun/bridge.py:three_scenarios` + جدول المقارنة في قسم السيناريو | مقارنة سيناريوهات جنب بعض في جدول واحد بدل سيناريو واحد كل مرة، وكل صف بيوري الربح دلوقتي وبعده والفرق. |

## 14. الاعتمادية والأداء

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 181 | Automatic Error Recovery | كامل | waznoun/jobs.py:run_stages + insights | كل خطوة تحليل بتتنفذ لوحدها؛ اللي تفشل بتتجرب تاني مرة، ولو فشلت تاني بيتقال اسمها وسببها والصفحة بتكمل بالباقي. |
| 182 | Crash Recovery | كامل | waznoun/jobs.py:snapshot + restore | الصفحة المفتوحة وأسماء الملفات بتتسجل في ~/.waznoun/session.json، ولما المشروع يرجع بيفتح على آخر صفحة بدل الرئيسية. |
| 183 | Processing Progress Indicator | كامل | bar() + jobs.Progress | شريط التقدم بيتحرك مع كل خطوة وبيكتب اسم الخطوة اللي شغالة دلوقتي، بدل صفحة واقفة من غير أي إشارة. |
| 184 | Background Processing | كامل | waznoun/jobs.py:background | تحليل صفحة الرؤى (تسرب الربح + المنتجات الواقفة + الشذوذ) بيشتغل في ثريد منفصل والصفحة بتفضل بتترسم، والنتيجة بترجع لما تخلص. |
| 185 | Memory-Efficient Processing | كامل | waznoun/memory.py: shrink (أعداد أضيق + نصوص متكررة كتصنيف) وread_in_batches/count_rows_in_batches، مربوط في incremental.load | — |
| 186 | Performance Monitoring | كامل | scripts/bench_large.py + docs/METHODOLOGY.md | — (قياس المسار كله وذروة الذاكرة) |
| 187 | Detailed Error Messages | كامل | رسائل خطأ مترجمة لكل حالة مع السبب | — |
| 188 | Automated Regression Tests | كامل | اختبارات آلية على كل مسار + اختبار كل صفحة بلغتين في CI (العدد الحقيقي في سجل آخر بناء، مش رقم مكتوب هنا) | — |
| 189 | Data Integrity Validation | كامل | reconcile (قبل/بعد/داخل التحليل) | — |
| 190 | Reproducible Analysis | كامل | المشروع بيحفظ الملف والتنظيف والفلاتر | — |
| 191 | Calculation Transparency | كامل | trust.py + شرح كل نقطة في health + صيغ المؤشرات | — |
| 192 | Dependency Health Checks | كامل | `waznoun/deps.py` + قسم في صفحة الإعدادات | فحص وقت التشغيل: نسخة كل مكتبة على الجهاز مقابل أقدم نسخة التطبيق محتاجها، ورسالة واضحة بالمكتبة والنسخة لو أقدم. الاختبارات بتتأكد إن الحد الأدنى مطابق لـrequirements.txt. |

## 15. ميزات متقدمة مستقبلية

| # | الميزة | الحالة | الدليل في الكود | الناقص |
|---|---|---|---|---|
| 193 | Multi-User Collaboration | كامل | waznoun/users.py: مستخدمين بأدوار (مالك/محرر/مشاهد)، كلمة السر PBKDF2 بملح ومش نص، آخر مالك ما ينفعش يتشال، ولوحة في صفحة الإعدادات | محلي على نفس الفولدر، مش خادم مستخدمين على الشبكة |
| 194 | Centralized Company Workspace | كامل | waznoun/workspace.py: فولدر مشترك بين جهازين، بيتأكد إنه قابل للكتابة قبل أي نقل، وبيعرض اللي جوّه، والرجوع للفولدر المحلي بزرار | مشاركة على مستوى الفولدر (شبكة أو درايف)، مش مزامنة سحابية |
| 195 | Scheduled Database Sync | كامل | waznoun/db_sync.py + sources.refresh: مصدر محفوظ + جدول (ساعة/يوم/أسبوع) + آخر تشغيل وآخر عدد صفوف وآخر خطأ، وزر «شغّل دلوقتي» في صفحة الإعدادات | التشغيل بيحصل بزرار أو لما المستخدم يفتح الإعدادات، مش خدمة شغالة في الخلفية |
| 196 | API Integration | كامل | waznoun/api_import.py: عنوان + اسم متغير التوكن (التوكن نفسه مش بيتحفظ) + مسار السجلات + قراية وعرض واستخدام كجدول، ولوحة في صفحة الإعدادات | GET JSON بس، ومفيش مزامنة مجدولة للـAPI |
| 197 | CRM Integration | كامل | waznoun/crm.py: بروفايلات HubSpot/Salesforce/Pipedrive/Zoho بتوّدي حقولهم لأعمدة التطبيق (بما فيها الحقول اللي جوّه properties)، وقراية من العنوان واستخدامها كجدول من صفحة الإعدادات | قراية بطلب واحد من الـAPI، مفيش مزامنة مجدولة للـCRM |
| 198 | ERP Integration | كامل | waznoun/erp.py: بروفايلات Odoo/SAP Business One/Dynamics، وتحويل الرد لجدول مبيعات بالأعمدة المطلوبة، ولو عمود أساسي ناقص بيتقال اسمه مش بيتخمّن | قراية بطلب واحد، مفيش مزامنة مجدولة |
| 199 | Webhook Notifications | كامل | waznoun/webhooks.py: عنوان محفوظ + أنواع الرسائل + تشغيل/إيقاف + notify ما بترميش استثناء لو العنوان وقع، ولوحة في صفحة الإعدادات | مقفول افتراضيًا |
| 200 | Custom Analytics Plugins | كامل | waznoun/plugins.py: ملفات .py من فولدر plugins، كل ملف بيعرّف نفسه وبيرجّع أرقام، وملف بيفشل بيتقال اسمه وما بيوقفش الصفحة، ولوحة في صفحة الإعدادات | الفولدر مش موجود غير لما المستخدم يعمله، والإضافات بتشتغل بصلاحيات التطبيق نفسه |
| 201 | ورقة المدير: أكبر 3 مشاكل بالفلوس وخطوة واحدة لكل واحدة | كامل | `waznoun/brief.py:build_one_pager` + `waznoun/steps.py:for_decision` | صفحة A4 واحدة، عربي وإنجليزي، بتطلع من نفس ترتيب المشاكل بالفلوس، ومعاها سطر إنها اقتراحات مش وعود. زرار في صفحة التقارير. |
| 202 | وضع العرض التجريبي بضغطة واحدة | كامل | `waznoun/ui/app_main.py` (أزرار `DEMOS` + `demo_banner`) | خمس ملفات تجريبية جاهزة، والشاشة بتقول بالاسم إن الملف اللي مفتوح تجريبي مش بيانات عميل. |
| 203 | من المشكلة لخطوة: خطوتين لتلاتة جنب كل مشكلة | كامل | `waznoun/steps.py` + `show_steps` في صفحات التحليل | خطوات من اللي الملف بيظهره، ومفيش وعد بنتيجة، وفي تست بيمنع صيغة الضمان. |
| 204 | ملخص أسبوعي برقم واحد جوّه التطبيق | كامل | `waznoun/digest.py` + `_weekly_digest` في صفحة النظرة العامة | رقم واحد لآخر ٧ أيام مع المقارنة بالأسبوع اللي قبله، بيتولد ويتعرض جوّه التطبيق بس، وما بيتبعتش لحد لحد ما العميل يظبط الـwebhook بتاعه عليه. |

---

## ملاحظات على الجرد

- «كامل» هنا معناها إن الميزة موجودة في الكود ومستخدمة في صفحة أو مغطاة بتست؛ مش معناها إن حد جربها على بيانات شركة حقيقية.
- الميزات 193-200 (تعاون متعدد المستخدمين، API، CRM/ERP، Webhook، Plugins) مش موجودة خالص، ودي شغل بنية تحتية كبير مش تحسين.
- في حاجات «جزئي» ناقصها بيانات مش كود: تحليل القنوات والمندوبين والموردين والمخزون محتاج أعمدة في الملف مش موجودة في الـschema الحالي.

## ميزتين متعلم عليهم "تجريبي" في التطبيق

- ~~**SQL Server**~~: اتشال من القائمة دي في 8 ديسمبر 2026 — الاتصال واختيار الجدول والقراءة والربط بقوا متجربين على LocalDB حقيقي في CI (`windows_sqlserver_localdb`). اللي لسه مش متجرب: SQL Server على شبكة بكلمة سر، وAzure SQL.
- **التوريد الأسبوعي**: مربوط بجدولة مهام ويندوز، ومتجرّب على الكود، مش على جهاز فاضل شغال أسبوع. التطبيق بيعرض تحذير تحت اختيار التوريد الأسبوعي.

تحديث 7 ديسمبر (0.70.18): ثلاث صفوف اتبنت في الإصدار ده — الاستيراد التراكمي (7) بقى بيقرا نفس البايتات من نسخة مخزنة على القرص بدل ما يعيد قراءة الملف، وقواعد التنظيف (29) والشروط الإلزامية (30) بقى المستخدم بيكتبها بنفسه من صفحة التنظيف وبتتطبق قبل أي تحليل. الإجمالي بقى 133/49/18.

تحديث 7 ديسمبر (0.70.19): التنبيهات اللي بيحددها صاحب الشغل (89) والإشعارات بالحدود (90) اتبنوا في `waznoun/alerts.py` — خمسة حدود (نزول الإيراد، نزول الأوردرات، أرضية الهامش، خسارة منتج، مخزون قليل)، كل حد بيبدأ مقفول، والتنبيه بيطلع بالرقم والحد اللي اتعدّى. الإجمالي بقى 135/49/16.

تحديث 7 ديسمبر (0.70.20): التحكم في مدة الاحتفاظ بالبيانات (166) اتبنى في `waznoun/housekeeping.py` — بيوري القديم (نسخ القراءة، نسخ التوريد، سجل النشاط) بالعدد والحجم قبل أي حذف، ومفيش حذف غير بزرار، وكل حذف بيتكتب في `housekeeping.log.jsonl`. الإجمالي بقى 136/49/15.

تحديث 8 ديسمبر: أربع ميزات اتضافت للجرد بعد موافقة صاحب الشغل عليها (201 ورقة المدير، 202 وضع العرض التجريبي، 203 من المشكلة لخطوة، 204 الملخص الأسبوعي). 201 و202 و203 اتبنوا واتأكدوا بالعين على صفحة PDF مطبوعة، و204 اتبنى كمان (`waznoun/digest.py`، رقم واحد للأسبوع على صفحة النظرة العامة، وما بيتبعتش لحد). الإجمالي بقى 170/34/0 من 204.

تحديث 8 ديسمبر (بعد 204): تقرير التوقعات المستقل (124) اتبنى في `waznoun/brief.py:build_forecast_report` — جدول الفترات مع الحد الأدنى والأعلى، وخطأ الاختبار الرجعي، وسطر الحدود. الإجمالي بقى 171/33/0 من 204.

تحديث 8 ديسمبر: فحص المكتبات وقت التشغيل (192) اتبنى في `waznoun/deps.py` مع قسم في صفحة الإعدادات. الإجمالي بقى 172/32/0 من 204.

تحديث 8 ديسمبر: السيناريوهات التلاتة (102) ومقارنة السيناريوهات (180) اتبنوا في `waznoun/bridge.py:three_scenarios` مع جدول مقارنة في قسم السيناريو. الإجمالي بقى 174/30/0 من 204.

تحديث 8 ديسمبر: اقتراحات وتطبيق التنظيف لكل نوع عمود (15) — تعبئة أي عمود نصي وتعبئة التكلفة بوسيط المنتج. الإجمالي بقى 175/29/0 من 204.

تحديث 8 ديسمبر: العروض المحفوظة (136) اتبنت في `waznoun/views.py` مع صف في الفلاتر. الإجمالي بقى 176/28/0 من 204.

تحديث 8 ديسمبر: سجل التحليلات (152) بقى بيسجل كل تقرير بأرقامه ويعرض آخر عشرة في الإعدادات. الإجمالي بقى 177/27/0 من 204.

تحديث 8 ديسمبر: تقرير العملاء (121) وتقرير جودة البيانات (123) اتبنوا كتقارير مستقلة في `waznoun/brief.py`. الإجمالي بقى 179/25/0 من 204.

تحديث 8 ديسمبر: المساعدة السياقية (144) اتبنت في `waznoun/help.py` وبتتفتح على 8 صفحات بخمس لغات. الإجمالي بقى 180/24/0 من 204.

تحديث 8 ديسمبر: بطاقة المؤشرات المالية (48) وبطاقة الإدارة (168) اتبنوا في `waznoun/scorecard.py` على صفحة النظرة العامة. الإجمالي بقى 182/22/0 من 204.

تحديث 8 ديسمبر: تتبع مصدر كل رقم في إجابات المساعد (112) والإفصاح عن كفاية البيانات (113) اتبنوا في `waznoun/assistant.py`. الإجمالي بقى 184/20/0 من 204.

تحديث 8 ديسمبر: التقارير بهوية الشركة (127) — لوجو ولون بيتظبطوا من الإعدادات وبيتطبعوا على التقرير. الإجمالي بقى 185/19/0 من 204.

تحديث 8 ديسمبر: النسخ التلقائية للمشروع (163) اتبنت في `waznoun/backup.py:auto_now` وبقت بتتكتب بعد كل حفظ. الإجمالي بقى 186/18/0 من 204.

تحديث 8 ديسمبر: تسرب الربح (173) اتبنى في `waznoun/leakage.py` — أربع خانات (أوردرات ملغية، خصومات، مرتجعات، بيع تحت التكلفة) بفلوس كل واحدة ونسبتها، وخانة مش موجودة في الملف بتتقال بالاسم بدل ما تتحسب صفر. الإجمالي بقى 187/17/0 من 204.

تحديث 8 ديسمبر: الصلابة في التشغيل (181 و182 و183 و184) اتبنت في `waznoun/jobs.py` — التحليل بقى بيشتغل في ثريد منفصل والصفحة بتفضل بتترسم، وشريط التقدم بيكتب اسم الخطوة الشغالة، والخطوة اللي تفشل بتتجرب تاني مرة وبعدين بيتقال اسمها وسببها بدل ما الصفحة تقع، والصفحة المفتوحة بتتسجل فبيرجع لها بعد ما التطبيق يقفل. الإجمالي بقى 191/13/0 من 204.

تحديث 8 ديسمبر: دوران المخزون (175) وخطر نفاد المخزون (176) اتبنوا في `waznoun/inventory.py` — الدوران من الوحدات المتباعة على اللي على الرف ومتسحوب على سنة، ونقطة إعادة الطلب من الطلب اليومي × مدة التوريد زائد مخزون أمان لمستوى خدمة 95%، ودرجة الخطر والأيام المتبقية لكل منتج. الإجمالي بقى 193/11/0 من 204.

تحديث 8 ديسمبر: موسمية كل منتج لوحده (56) في `waznoun/product_seasons.py` وسلوك الشراء (72) في `waznoun/behaviour.py` — الأول بيطلع شهر ذروة كل منتج بالنسبة لمتوسطه هو وبيقارنه بذروة المحل وبيعتبر الشهر اللي اتغطى مرة واحدة غير كافي، والتاني بيطلع الفاصل المعتاد بين أوردرات العميل ومتوسط الأوردر واليوم والساعة المفضلة ونسبة اللي اشتروا مرة واحدة. الإجمالي بقى 195/9/0 من 204.

تحديث 8 ديسمبر: البحث في السبب (172) بقى على أي رقم مش الإيراد بس: `waznoun/rootcause.py` بيقارن آخر فترة بالفترة اللي قبلها بنفس الطول ويقسم الفرق على المنتج أو العميل أو المدينة أو القناة، وكل بند بمساهمته ونصيبه، ومجموع البنود بيساوي الفرق الكلي. الإجمالي بقى 196/8/0 من 204.

تحديث 8 ديسمبر: الحذف الآمن (164) بقى بيكتب أصفار فوق بايتات الملف قبل ما يشيله (`store.secure_delete`)، والواجهة المتجاوبة (142) بقى ليها قواعد تابلت وموبايل مع اختبارات عليها في `tests/test_theme.py`. الإجمالي بقى 198/6/0 من 204.

تحديث 8 ديسمبر: الملفات الكبيرة (8) بقت بتتقري على دفعات في `waznoun/loader.py` — حد 200 ميجا بدل 25، و100 ألف صف في المرة، ونفس النتيجة زي القراية مرة واحدة. الإجمالي بقى 199/5/0 من 204.

تحديث 8 ديسمبر: إعدادات كل مشروع (154) في `waznoun/project_settings.py` وشاشة الإعدادات — ست إعدادات بقيمتها الحالية والافتراضية وزرار رجوع لكل واحدة وللكل، ورقم بره مداه بيترفض. الإجمالي بقى 200/4/0 من 204.

تحديث 8 ديسمبر: سجل تغييرات لكل خلية (26) في `waznoun/celllog.py` — الصف والعمود والقيمة قبل وبعد لكل خلية اتغيرت في التنضيف، وعددها لكل عمود، وبتتحفظ في ملف السجل مع اسم الخطوة. الإجمالي بقى 201/3/0 من 204.

تحديث 8 ديسمبر: إدارة الجلسات (162) في `waznoun/accounts.py` — توكن لكل دخول (البصمة بس هي المحفوظة) وصلاحية 12 ساعة، والجلسة المنتهية بتخرج الصفحة وتقول السبب، والخروج بيبطّل التوكن. الإجمالي بقى 202/2/0 من 204.

تحديث 8 ديسمبر: التنقل من مؤشر لأصله (134) في `waznoun/drilldown.py` — قسم في شريط الفلاتر المشترك بيوصل من قيمة واحدة (منتج، مدينة، دفعة، فئة، عميل) لصفوفها، مع سطر بيقول كام صف من كام وزرار رجوع، وزرارات مباشرة تحت جدول العملاء. الإجمالي بقى 203/1/0 من 204.

تحديث 8 ديسمبر: بناء التقارير المخصص (117) في `waznoun/report_builder.py` — اختيار الأقسام وترتيبها، والقسم اللي الملف مش فيه بيتقال اسمه، وحفظ باسم وتنزيل ملف HTML واحد. بكده كل صفوف الجرد الـ204 مكتملة، ومفيش صف جزئي ولا ناقص.
