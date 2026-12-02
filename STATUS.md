# دليل مدينتك — وقفنا فين

> الملف ده بيتحدّث مع كل طلب جديد. لو فتحت حساب تاني أو جلسة جديدة، اقرأه
> الأول وهتعرف إيه اللي خلص وإيه اللي لسه وإيه اللي محتاج قرار منك.

آخر تحديث: **٢ ديسمبر ٢٠٢٦**

---

## ١. المشروع بيتكوّن من إيه

| | المسار | الريبو |
|---|---|---|
| تطبيق الموبايل (Flutter) | `~/Documents/daliel-eg-new` | [daliel-eg-mobile](https://github.com/elsayed235/daliel-eg-mobile) |
| الباك إند + الداشبورد (.NET 8) | `~/Documents/Dalel-masterBE` | [daliel-eg-BE](https://github.com/elsayed235/daliel-eg-BE) |

---

## ٢. أهم حاجة لازم تعرفها قبل أي شغل

**الداشبورد اللي بتشغّلها على جهازك بتكلّم داتابيز البرودكشن مباشرة**
(`db24699.public.databaseasp.net`). الكود هو اللي لوكال، **مش الداتا**.

يعني أي استيراد أو نشر أو إظهار/إخفاء من اللوكال بيأثر على التطبيق الحي
على طول. مفيش بيئة تجربة منفصلة لحد دلوقتي (شوف القسم ٦).

---

## ٣. حالة النشر

### الموبايل

- آخر كوميت: `2156359` — عرض المكان اللي من غير صورة من غير مساحة فاضية.
- **مرفوع على GitHub.**
- **مش منشور على المتاجر.** سكرينات المتاجر جاهزة في `store_screenshots/`
  (٤ لقطات لكل متجر بالمقاسات المظبوطة).

### الباك إند

- آخر كوميت: `c0c937a` — تخطّي المكرر عند الاستيراد ونشر الباقي تحت "أخرى".
- **مش مرفوع على GitHub** — كوميتين متأخرين عن `origin/master`
  (`3ae2823` و `c0c937a`). محتاج `git push`.
- **مش منشور على السيرفر.** السيرفر الحي لسه شغّال بالنسخة القديمة —
  يعني الماركت بليس والبنرات وصفحة الاستيراد مش موجودين عند الناس.
- تفاصيل اللي هيترفع: `Dalel-masterBE/TO-DEPLOY.md`

### الداتابيز

كل الميجريشنز **اتطبّقت على البرودكشن**:
`AddCategoryColorSortOrderAndAdSections`,
`AddModerationAdTrackingProductFieldsAndAppSettings`,
`AddWorkingHoursFavouritesReviewReplyAndListingFields`,
`AddAdvertismentDescription`, `AddImportedPlaces`.

كلها إضافة بس — صفر `DROP` وصفر `ALTER` على عمود قديم.

---

## ٤. استيراد الأماكن — فين وصلنا

المصدر: **Overture Maps** إصدار `2026-11-18.0` (ترخيص CDLA-Permissive 2.0
و Apache 2.0 — تجاري مسموح). **مش جوجل**، لأن شروط جوجل بتمنع تخزين بيانات
الأماكن عندك.

### الموجود دلوقتي في جدول `ImportedPlaces`

دفعة `NewDamietta-RasElBar` — دمياط الجديدة ورأس البر:

| | العدد |
|---|---|
| صفوف في الانتظار | **1,525** |
| **منشور في التطبيق** | **0** |
| محتاج قسم | 809 |
| مكرر اتشال عند الرفع | 360 |

85% منهم بأرقام تليفونات، 99% بصفحات فيسبوك.

### السلوك المتفق عليه

- **المكرر مش بيتستورد أصلًا** (مقارنة بالتليفون، أو بالاسم في أقل من 150 متر).
- **اللي من غير قسم بيتنشر تحت قسم "أخرى"** (بيتعمل أول مرة يحتاجه)، وتقدر
  تنقله لقسم مناسب بعدين.
- **النشر بيضيف الأماكن مخفية** افتراضيًا. التفعيل خطوة منفصلة من صفحة الأماكن.
- **الصور:** المصدر مفيهوش صور. المكان بيتنشر من غير صورة، والتطبيق بيخفي
  مساحة الصورة خالص بدل ما يحط بديل. الصور بتتضاف يدوي من صفحة الاستيراد.

### إزاي تستخرج محافظة تانية

```bash
cd ~/Documents/Dalel-masterBE/tools/places-import
node extract.mjs --governorate <الاسم> --bbox <s,w,n,e> --duckdb <مسار duckdb>
```

محتاج DuckDB (مش متنصّب على الجهاز — كان بينزّل في مجلد مؤقت).
التصنيفات في `category-map.json`، وحدود المدن في `governorates.json`.

---

## ٤-ب. فيديو الأونبوردنج (٢ ديسمبر)

أول فتح للتطبيق بيشغّل فيلم ٣١ ثانية بصوت مسجّل بدل صفحات الأونبوردنج القديمة.

- **مشروع الفيديو:** `onboarding-video/` (Remotion). المشاهد في `src/scenes.tsx`،
  والتوقيتات في `src/Composition.tsx` متظبطة على `public/voice.mp3`.
- **الريندر:** لازم Chrome المتنصّب و`--concurrency=2`:
  `npx remotion render Onboarding out/onboarding-1080.mp4 --concurrency=2 --browser-executable="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --chrome-mode=chrome-for-testing`
  وبعدها نسخة التطبيق 720p بـffmpeg (crf 26، faststart) → `assets/videos/onboarding.mp4` (1.3 ميجا).
- **في التطبيق:** `lib/features/auth/presentation/pages/onboarding/onboarding_video.dart`.
  زرار تخطّي من أول ثانية، زرار كتم، شريط تقدّم، وزرار "يلا نبدأ" لما يخلص.
  السبلاش بيجهّز الفيديو قبل ما الصفحة تفتح (`OnboardingVideo.warmUp`).
  لو الجهاز معرفش يشغّله بيرجع لصفحات `Onboarding` القديمة.
- **لسه:** مفيش موسيقى. الخصومات في مشهد العروض توضيحية مش حقيقية.
  متجرّبش على iOS.

---

## ٥. شغل لسه مكمّلش

### في الباك إند

كل حاجة متكوميتة. **بس مش مرفوعة على GitHub** — شوف القسم ٣.

### في الموبايل (تعديلات مش بتاعتي)

٥ ملفات متعدّلة في `main_screen` و `offers` — دي تعديلات إنت عملتها،
سايبها زي ما هي.

---

## ٦. المحاولة اللي وقفت: SQL Server محلي على دوكر

> **القرار (٢ ديسمبر): مؤجّلة.** مش بنكمّل فيها دلوقتي. الشغل كله لسه
> بيتم على داتابيز البرودكشن مباشرة (القسم ٢).

الهدف كان بيئة تجربة منفصلة عن البرودكشن.

**اللي حصل:** صورة `mssql/server:2022` **بتفشل على جهازك** بالخطأ
`PAL initialization failed. Error: 101` — دي مشكلة معروفة في تشغيل SQL Server
بالمحاكاة على معالج Apple Silicon.

**اللي جرّبته:** فعّلت `UseVirtualizationFramework` و
`UseVirtualizationFrameworkRosetta` في إعدادات Docker Desktop وعملت restart —
**ولسه بيفشل**.

> نسخة احتياطية من الإعدادات قبل التعديل:
> `/private/tmp/claude-501/.../scratchpad/settings-store.backup.json`
> (المسار مؤقت وممكن يتمسح). لو عايز ترجّعها، شيل المفتاحين دول من
> `~/Library/Group Containers/group.com.docker/settings-store.json`.

**البديل اللي كنا هنجرّبه ووقف:** `mcr.microsoft.com/azure-sql-edge` —
نسخة بتشتغل على معالج آبل أصلًا من غير محاكاة.

**لو كمّلت:** بعد ما الكونتينر يشتغل، تحط الاتصال في
`appsettings.Development.json` على `localhost,1433` وتعمل
`dotnet ef database update` فتتبني الجداول من الميجريشنز.

وللواجهة: `docker run -d --name cloudbeaver -p 8978:8978 dbeaver/cloudbeaver:latest`
وتفتح `http://localhost:8978`. أو DBeaver على الجهاز مباشرة.

---

## ٧. قرارات مستنّية منك

1. **مكاتب العقارات (٥٠ مكان).** مفيش قسم فرعي للعقارات في الـ154 الحاليين.
   نعمل قسم جديد ولا نرفضهم؟
2. **نشر الباك إند على السيرفر.** كل الفيتشرز الجديدة مستنّياه.
3. **شهادة HTTPS للبرودكشن.** `https://tarekfouda-002-site2.atempurl.com`
   بيرفض الاتصال خالص (مفيش شهادة على بورت 443)، و`prod.json` في التطبيق
   مظبوط على https. **لازم تتحل قبل نشر التطبيق على المتاجر.**
4. **سكرينات "حسابي"** اتشالت من سكرينات المتاجر لأن فيها صورة وموبايل
   حقيقيين. لو عايزها، نعمل حساب تجريبي.

---

## ٨. حاجات معروفة لسه متعملتش

- `ShowPassword`: الباسوردات متخزّنة plaintext في عمود منفصل.
- قوائم الأماكن فيها pagination من غير إجمالي عدد الصفحات.
- `RealStatesController.Edit` متعلّق عليه كومنت بالكامل من قبل الشغل ده.
- الـSMS في وضع الاختبار (`Settings.SenderName = "test"`) — الكود بيرجع 1234
  في الـresponse. أول ما تحط بيانات 4jawaly الحقيقية بيتحوّل أوتوماتيك
  للوضع الآمن.
- حساب أدمن مؤقت `dashboard.admin@dalel.local` — امسحه أو غيّر باسوردهـ.

---

## ٩. حاجات مفيدة

```bash
# تشغيل الداشبورد محليًا
cd ~/Documents/Dalel-masterBE
DOTNET_ROOT=$HOME/.dotnet PATH=$PATH:$HOME/.dotnet:$HOME/.dotnet/tools \
  dotnet run --project AdminPanelWithApi/AdminPanelWithApi.csproj --urls http://localhost:5199
```

```bash
# بناء التطبيق على السيرفر الحي (http لأن الـhttps مكسور)
cd ~/Documents/daliel-eg-new
flutter build apk --debug --flavor dev --dart-define-from-file=.run/json/prod_http.json
```

ملفات مرجعية تانية:
- `Dalel-masterBE/DEPLOY.md` — خطوات النشر وفحص التوافق مع النسخة القديمة
- `Dalel-masterBE/TO-DEPLOY.md` — اللي هيترفع بالظبط
