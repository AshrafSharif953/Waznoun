# قائمة البنود قيد الاستكمال

آخر تحديث: 8 ديسمبر 2026 — الإصدار 0.70.30.

## يعني إيه «مكتمل»

البند بيتحسب **مكتمل** لما التلاتة دول يكونوا موجودين: (١) الكود اللي بيعمل الشغل موجود وبيتنفّذ فعلاً، (٢) فيه اختبار بيتأكد من النتيجة ومش بس من وجود الدالة، (٣) الشاشة اللي بتعرض النتيجة بتفتح بالعربي والإنجليزي.

وبيتحسب **قيد الاستكمال** لو واحد من التلاتة ناقص، أو لو الميزة محتاجة بيانات أو خدمة من برّه التطبيق (زي مصاريف تشغيل أو ربط بحساب خارجي) ولسه مش موجودة. وبيتحسب **ناقص** لو مفيش كود خالص.

ممنوع في الجرد إن بند يتحول لمكتمل بسبب تغيير كلمة: كل تحويل بيتكتب جنبه إيه اللي اتعمل بالظبط، واللي محتاج عمود ناقص بيتكتب اسم العمود.

## الأرقام

- إجمالي البنود: **204**
- مكتمل: **187**
- قيد الاستكمال: **17**
- ناقص: **0** (البند 204 اتبنى: رقم الأسبوع على صفحة النظرة العامة)
- ناقص: **0**

## البنود قيد الاستكمال بالأسماء

| # | البند | إيه اللي موجود دلوقتي | إيه اللي ناقص |
|---|---|---|---|
| 8 | Large File Processing | waznoun/loader.py: MAX_BYTES + قراءة كاملة في الذاكرة | في حد أقصى للحجم ومفيش قراءة على دفعات |
| 15 | Smart Missing Data Suggestions | cleaning: Issue + apply_cleaning (fill_cost_with_median) | فيه اقتراح وتطبيق بموافقة، بس مش لكل نوع عمود |
| 26 | Data Change Log | audit.record + cleaning log (fix_negative:col:n) + reconcile.changed_not_removed | السجل بيسجل الخطوات، مش كل خلية اتغيرت |
| 48 | Financial Performance Scorecard | waznoun/health.py: health_score (كل نقطة مشروحة) | درجة صحة عامة، مش بطاقة مؤشرات مالية كاملة |
| 56 | Product Seasonality Analysis | waznoun/seasons.py (رمضان والعيدين) + weekday_pattern | موسمية لكل منتج لوحده مش موجودة |
| 72 | Customer Purchase Behavior | customers.customer_table | ملف لكل عميل، مفيش تحليل سلوك (توقيت، سلة، تكرار) |
| 102 | Optimistic/Realistic/Conservative | bridge.scenario (سلايدرز) | سيناريو واحد كل مرة، مفيش الثلاثة مع بعض |
| 112 | Source-Aware AI | الإجابة بتذكر الأرقام والأعمدة | مفيش تتبع مصدر لكل رقم (صفوف/ملف/وقت) |
| 113 | AI Confidence Disclosure | assistant بيرجع إجابة محدودة لما السؤال مش مفهوم | مفيش إفصاح صريح عن عدم كفاية البيانات |
| 117 | Custom Report Builder | dashboards.py (widgets) + اختيار أقسام | بناء تقرير مخصص بالكامل مش موجود |
| 121 | Customer Analytics Report | PDF فيه قسم عملاء | تقرير عملاء مستقل مش موجود |
| 123 | Data Quality Report | reconcile + quality_report + ملف Excel منظف | تقرير جودة مستقل مش موجود |
| 124 | Forecast Report | قسم التوقع في الـPDF | تقرير توقعات مستقل مش موجود |
| 127 | Branded Reports | اسم النشاط في الـPDF (biz) | مفيش لوجو ولا ألوان للشركة |
| 134 | Drill-Down Analytics | تفاصيل منتج (drill) + CSV بكل الصفوف | مفيش تنقل من مؤشر لأصله في كل الصفحات |
| 136 | Saved Views | dashboards محفوظة لكل مستخدم | الفلاتر نفسها مش بتتحفظ كـview |
| 142 | Responsive Interface | theme.py: 3 قواعد @media | مفيش اختبار على أحجام شاشات |
| 144 | Contextual Help | captions وشرح تحت كل قسم | مفيش مساعدة سياقية قابلة للفتح |
| 152 | Analysis History | audit.events (سجل عمليات) | مفيش سجل تحليلات بنتائجها |
| 154 | Project-Level Settings | إعدادات المشروع محفوظة جوه المشروع | مفيش شاشة إعدادات لكل مشروع |
| 162 | Session Management | accounts.login/locked_for + خروج | مفيش إدارة جلسات متعددة/انتهاء صلاحية |
| 163 | Automatic Backup | imports بيحفظ نسخة لكل استيراد أسبوعي | مفيش نسخة تلقائية للمشروع نفسه |
| 164 | Secure Data Deletion | store.delete_project | حذف الملفات من القرص بدون مسح آمن |
| 168 | Management Scorecard | health.health_score (0-100 بشرح) | مش بطاقة إدارة بمؤشرات متعددة |
| 172 | Root Cause Investigation | bridge + insights (العوامل المرتبطة) | على الإيراد بس، مش على أي مؤشر |
| 173 | Profit Leakage Analysis | products.losing_money + insights | بيحدد المنتجات الخاسرة، مش تسرب الربح بالكامل |
| 175 | Inventory Turnover Analysis | shop.stock_tools (حركة مخزون لمتجر) | مفيش تحليل دوران مخزون حقيقي |
| 176 | Stockout Risk Analysis | shop.stock_tools (قائمة إعادة طلب) | تقدير مبني على معدل بيع بسيط |
| 180 | Decision Scenario Comparison | bridge.scenario (سيناريو واحد) | مفيش مقارنة سيناريوهات جنب بعض |
| 181 | Automatic Error Recovery | try/except حول القراءة والتحليل + المشروع محفوظ | مفيش استرجاع تلقائي لخطوة فشلت |
| 182 | Crash Recovery | المشروع والتنظيف محفوظين على القرص | مفيش استعادة تلقائية لحالة الجلسة |
| 183 | Processing Progress Indicator | شريط تقدم في رفع/فحص الجودة | مفيش تقدم لمراحل التحليل الطويلة |
| 184 | Background Processing | خيوط في عدّاد الفتح وفتح المتصفح | التحليل نفسه متزامن |
| 192 | Dependency Health Checks | scripts/check_bundle.py في CI + requirements | فحص وقت البناء، مش وقت التشغيل |
