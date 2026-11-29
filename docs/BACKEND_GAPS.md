# مراجعة الباك إند مقابل الموبايل — دليل مصر

مراجعة التطبيق (Flutter) مقابل الباك إند الحقيقي في
`/Users/tarekfouda/Documents/Dalel-masterBE`.

> **النتيجة الأهم:** الباك إند فيه **أكتر بكتير** من اللي التطبيق بيستخدمه.
> أغلب اللي كان شكله "ناقص من الباك إند" موجود فعلاً وبس **مش موصّل في الموبايل**.
> القسم (١) هو أهم قسم في الملف ده.

---

## 1) موجود في الباك إند ومش مستخدم في الموبايل

كل اللي تحت ده **endpoints جاهزة وشغّالة** في
`AdminPanelWithApi/Controllers/Api/` ومفيش لها أي كود في التطبيق.

| الـ Endpoint | الحالة | ملاحظات |
|---|---|---|
| **المنتجات (بيع وشراء)** | | |
| `POST AddProductWithMedias` | ✅ اتوصل في الشغل ده | |
| `PUT UpdateProductWithMedias` | ✅ اتوصل | |
| `GET GetProductsByFilters` | ✅ اتوصل | `DepartmentId` / `PlaceId` / `Name` / `PriceFrom` / `PriceTo` / pagination |
| `GET GetProductsByUserId` | ✅ اتوصل | "منتجاتي" |
| `GET GetProductDetails/{id}` | ✅ اتوصل | |
| `DELETE DeleteProduct/{id}` | ✅ اتوصل | soft delete |
| `POST AddMediasByProductId` | ⬜️ متاح | إضافة صور لمنتج موجود |
| `DELETE DeleteProductMedia` | ✅ اتوصل | |
| `GET GetProductsByPlaceId/{id}` | ⬜️ الـ data layer جاهز | ده اللي تاب "المنتجات" جوّه المكان المفروض ياخد منه |
| `GET GetProductsByMainCatId` / `BySubCatId` | ⬜️ متاح | `GetProductsByFilters` بيغطّيهم |
| `POST SetCommentsStatus` / `SetAuctionCommentsStatus` | ⬜️ متاح | فتح/غلق التعليقات والمزايدة |
| **تعليقات المنتجات** | | |
| `AddProductComment` / `Update` / `Remove` / `Get` / `List` | ⬜️ **كلها متاحة** | فيتشر كاملة مش موجودة في التطبيق |
| **الأقسام (Departments)** | | |
| `POST ListDepartmentWithTree` | ✅ اتوصل | شجرة أقسام المنتجات، وكل قسم فيه `Img` |
| `ListDepartmentWithoutTree` / `ListAllDepartment` / `GetDepartmentWithTree` | ⬜️ متاح | |
| **الإشعارات** | | |
| `POST MarkAsRead` | ✅ اتوصل | |
| `POST MarkAllAsRead` | ✅ اتوصل | |
| `POST ChangeNotify` | ✅ اتوصل | التطبيق كان بينادي `SwitchNotify` **وهو اسم مش موجود** |
| `RemoveNotiyByIdAsync` / `RemoveAllNotiy` | ⬜️ متاح | حذف إشعار |
| **الشات** | | |
| `ListChatUsers` / `ListMessagesUser` / `UploadNewFile` | ⬜️ **فيتشر شات كاملة** | صفر كود في التطبيق |
| **المحفظة والنقاط** | | |
| `GetUserWallet` / `UploadWalletReceipt` / `HistoryWallet` | ⬜️ متاح | صفر كود في التطبيق |
| `ConvertloyaltytoWallet` | ⬜️ متاح | تحويل نقاط لرصيد |
| **الكوبونات** | `CoponController` | ⬜️ متاح | صفر كود في التطبيق |
| **متابعة الأقسام** | | |
| `SetSubscribeJob` / `RemoveSubscribeJob` / `GetSubscribeJob` | ⬜️ متاح | التطبيق بيتابع الأقسام بس |
| `SetSubscribeRealState` / `Remove` / `Get` | ⬜️ متاح | |
| **تأكيد الحساب (OTP)** | | |
| `POST ConfirmCodeRegister` | ⬜️ متاح | شاشة `active_account` موجودة ومش مربوطة |
| `POST ResendCode` | ⬜️ متاح | |
| **متفرقات** | | |
| `GET GetJob` | ⬜️ متاح | تفاصيل وظيفة واحدة |
| `POST AddAdsToMain` / `AddAdsToDepartnment` | ⬜️ متاح | إضافة إعلان من التطبيق |
| `SetPlaceSpecialStatus` | ⬜️ متاح | |
| `ListSocialMedia` / `ListQuestions` / `GetRegoin` | ⬜️ متاح | |
| `ChangeReciveOrder` | ⬜️ متاح | |

**الخلاصة:** 7 فيتشرز كاملة (شات، محفظة، نقاط، كوبونات، تعليقات منتجات،
متابعة الوظائف، متابعة العقارات) + OTP، كل حاجة فيهم جاهزة على السيرفر
ومحتاجة شغل موبايل بس.

---

## 2) اللي اتعمل في الشغل ده

### 2.1 البانرات — من الداشبورد بالكامل

**قبل:** البانرين اللي في الهوم (الشريط الرفيع + كاروسيل البوسترات) كانوا
**ثابتين في الكود** — 5 ملفات `webp` محليّة + **صورتين من Unsplash بـ URL
مكتوب في الكود** + نصوص عربية مكتوبة جوّه الـ widget. أي تغيير في إعلان =
ريليز جديد على الستورز.

**الباك إند (`Advertisment`)** كان أصلاً فيه كل اللي محتاجينه:
`TitleAr` / `TitleEn` / `Type` (رئيسية / أقسام) / `Img` / `Url` / `PlaceId` /
`StartDate` / `EndDate` / `IsActive`. بس `AdsHomeDto` كان بيرجّع
`{ id, img, url, place }` وبس.

**اللي اتعمل:**

| الجزء | التغيير |
|---|---|
| `AdsHomeDto` | اتزاد `Title` (باللغة المطلوبة) + `Type` + `PlaceId` + `StartDate` + `EndDate`. **إضافة بس** — الحقول القديمة زي ما هي، فمفيش كلاينت قديم بيتأثر |
| `NewLogic.ListAds` | بقى بياخد `lang` و `type` (الاتنين optional) |
| `NewListAds` | `GET NewListAds?lang=ar&type=0` — بدون باراميترات بيرجّع كل حاجة زي الأول |
| 🐞 **إصلاح** | `ListAds` كان بيفلتر على `EndDate` بس ومش بيبص على `StartDate`، فإعلان مجدول لشهر جاي كان بيظهر في التطبيق في نفس اللحظة. بقى `StartDate <= today <= EndDate` |
| 🐞 **إصلاح** | `PlaceId` بيترجّع بس لو المكان لسه `IsActive`، فالتطبيق يقدر يثق فيه |
| 🐞 **إصلاح** | اسم القسم جوّه الـ `Place` كان متحوّل لـ `"ar"` دايماً؛ بقى بياخد `lang` |
| الداشبورد | حقل **المكان** كان `Required` في فورم الإضافة والتعديل، فمكنتش تقدر تعمل بانر بلينك بس من غير مكان. بقى اختياري، ومعاه توضيح في الليبل. حقل **الرابط** كان موجود أصلاً |

**في الموبايل:**

- `AdModel` اتزاد فيه `title` / `type` / `placeId` + `AdAction` (place / link / none).
- `HomePromoSection` اتكتب من أول وجديد: البانرين بقوا من `NewListAds`، والتوزيع
  بالـ `Type` — **"رئيسية" = الكاروسيل**، **"أقسام" = الشريط الرفيع**.
- السلوت بيختفي خالص لو مفيش إعلانات مجدولة دلوقتي (مش بيسيب فراغ).
- الملفات المحليّة (`assets/images/ads/*.webp`) اتشالت، و `AdsSliderWidget`
  القديم اتشال لأنه بقى بيكرّر نفس الإعلانات تحت في الصفحة.

**سلوك الضغط على البانر** (`AdActions`) — زي المطلوب بالظبط:

```
بانر مربوط بمكان  →  يفتح صفحة تفاصيل المكان جوّه التطبيق
بانر فيه لينك      →  bottom sheet معاينة: صورة البانر + عنوانه + الدومين
                      (example.com) + زرّ "فتح الرابط" + "إلغاء"
بانر مفيهوش الاتنين →  يفتح الصورة full screen
```

المكان بياخد الأولوية على اللينك: فتح المكان جوّه التطبيق أفضل من إننا
نطلّع المستخدم على موقع بره. والمعاينة بتوضّح الدومين قبل الخروج من التطبيق،
فالمستخدم عارف هو رايح فين.

### 2.2 البيع والشراء (Marketplace)

العميل قال إن فيه فيتشر "تقدر تضيف / تعرض برودكت، بيع وشراء" مش موجودة في
الديزاين. **هي موجودة في الباك إند بالكامل** (مع **مزادات** كمان —
`IsAuction`)، والموجود كان في التطبيق 3 بقايا مش مربوطة بأي حاجة:

- زرّ "بيع وشراء بكل سهولة" بيطلّع توست `"قريباً"` و**مش مستخدم في أي شاشة**.
- تاب "المنتجات" جوّه تفاصيل المكان بنص ثابت `"جميع المنتجات (54 منتج) 🔥"`
  و10 كروت وهمية (`"سندوتش شاورما — 15 ج.م"`)، **ومش مربوط** في الصفحة.
- صفحة تفاصيل منتج كاملة بمحتوى ثابت.

التلاتة اتشالوا، واتعمل فيتشر `lib/features/marketplace/` كاملة على نمط
المشروع (clean architecture: data / domain / presentation، نفس `Requester`
و `ObsValue` و `GenericHttp`) وموصّلة بالـ API الحقيقي:

| الشاشة | الوصف |
|---|---|
| **مدخل الهوم** | كارت "بيع وشراء" بين الكاتيجوريز والمكان المقترح، فيه زرّين: الكارت كله = تصفّح، والـ pill = أضف منتج |
| **السوق** | سيرش + شيبس الأقسام + فلتر (نطاق سعر) + شبكة كروت عمودين + pull-to-refresh |
| **تفاصيل المنتج** | سلايدر صور بـ dots، السعر، شارة مزاد، الحالة والمشاهدات، الوصف، كارت البايع (ولو الإعلان من متجر بيوديك لصفحته)، وبار ثابت تحت: واتساب + اتصال، أو تعديل + حذف لو الإعلان بتاعك |
| **أضف / عدّل منتج** | صور (8 كحد أقصى) + قسم + عنوان + وصف + سعر + مزاد + تعليقات + الموقع على الخريطة + تليفون |
| **منتجاتي** | قائمة إعلاناتي + منيو تعديل / حذف، ومدخل كمان من "حسابي" |

كله بستايل الهوم: نفس `AppRadius` ونفس `SectionHeader` ونفس الشيبس ونفس
`PressableScale` ونفس الـ skeletons، ودارك مود كامل.

**نقطة مهمة في الكاتيجوريز:** أقسام المنتجات (`Departments`) بيرجع معاها
`Img` من السيرفر، والـ UI بيرسم **الصورة دي** مباشرة — مفيش جدول أيقونات
محليّة. أي قسم جديد الأدمن يضيفه بصورة، بيظهر صح من غير ريليز.

### 2.3 الإشعارات

`GetUserNotificationDto` كان بيرجّع `IsRead` و `Type` و `ProductId` و
`PlaceId` من الأول، والتطبيق كان بيقرأ `{ id, fkUser, text, date }` وبس —
يعني بيرمي البيانات اللي موجودة.

- `NotifyModel` اتزاد فيه `isRead` / `type` / `productId` / `placeId`.
- الإشعار غير المقروء بقى ليه شكل مختلف (خلفية بلون البراند + خط أعرض + نقطة).
- الضغط على الإشعار بيفتح المكان أو المنتج، وبيعلّمه مقروء (optimistic:
  بيتغيّر فوراً وبيرجع بس لو الريكوست فشل).
- زرّ **"تحديد الكل كمقروء"** في الـ app bar، بيظهر بس لما يكون فيه غير مقروء.
- التاريخ كان بيتعرض خام (`2026-11-20T10:12:00.000Z`)؛ بقى نص نسبي
  ("منذ 3 ساعة").
- **سويتش الإشعارات** في الإعدادات — `ChangeNotify` كان موجود على السيرفر
  من الأول ومفيش أي زرّ في التطبيق بينادي عليه. (اسم القديم في
  `api_names.dart` كان `SwitchNotify` وهو endpoint **مش موجود** أصلاً.)

### 2.4 حذف الحساب 🔴

زرّ "حذف الحساب" كان بيفتح ديالوج تأكيد وبعد "تأكيد" **بينادي `logout()`** —
الحساب مش بيتحذف. دي سياسة إجبارية في App Store (Guideline 5.1.1(v)) و
Google Play، ويترفض بسببها الريليز.

مكانش فيه endpoint للحذف في الباك إند، فاتعمل:

```
DELETE api/v1/DeleteAccount?lang=ar&deviceId=...&reason=...
```

**soft delete** بشكل مقصود: الحساب بيتعطّل (`IsDeleted` / `IsActive`)
وبياناته الشخصية بتتمسح (إيميل، تليفون، صورة، سوشيال توكن)، والـ `UserName`
بيتغيّر لـ `deleted_{id}` — ده بيفضّي الرقم/الإيميل لتسجيل جديد. وكل اللي
المستخدم نشره (أماكن، عقارات، وظائف، منتجات) بيتعطّل فيختفي من التطبيق،
والـ device tokens بتتشال فمفيش إشعار يوصله تاني. الصف نفسه بيفضل موجود
عشان الـ foreign keys من التقييمات والأوردرات متتكسرش.

والتطبيق بقى بينادي الـ endpoint فعلاً وبعدها بيفضّي الـ session.

### 2.5 🐞 باگ في منيو الحساب

`more_controller.dart`: `case MoreTabs.subscriptions` كانت ناقصة `break`،
و `case jobs` / `case userJob` كانوا متداخلين جوّه جسمها. الضغط على
"الأقسام المتابَعة" كان بيفتح **3 صفحات فوق بعض**. اتصلّح.

---

## 3) اللي لسه ناقص فعلاً من الباك إند

دي الحاجات اللي **مش موجودة** على السيرفر ومحتاجة شغل.

### 3.1 🟠 الكاتيجوريز (أقسام الأماكن) — طلب العميل

`Category` و `SubCategory` فيهم `Img` بالفعل، و `CategoryDto` بيرجّعه:

```json
{ "id": 3, "type": 1, "name": "مطاعم", "img": "...", "IsFollow": false }
```

**بس التطبيق بيتجاهل `img`** ويحلّ محله أيقونة SVG محليّة مربوطة **باسم
القسم** في [`CategoryIcons`](../lib/core/widgets/app_icon.dart#L82) — جدول
فيه 27 قاعدة بتطابق كلمات زي `"مطعم"` و `"بنك"` و `"عقار"`. وده بيحصل في
3 أماكن: شبكة الأقسام، شيبس الهوم، وهيدر تفاصيل المكان.

النتيجة: أي قسم جديد الأدمن يضيفه بصورة بيظهر بأيقونة عامة أو بأيقونة غلط
لو اسمه فيه كلمة بتطابق قاعدة تانية، والأدمن معندوش أي تحكّم في شكل القسم.

**المطلوب من الباك إند:**

1. **`img` يبقى مضمون** — `[Required]` موجودة على الـ entity بس العمود
   `string?` nullable، فالداتا الحالية فيها أقسام بصورة فاضية. محتاج صورة
   افتراضية من السيرفر، مش fallback من التطبيق.
2. **URL كامل** (absolute) بصيغة `webp`/`png` بخلفية شفافة، ومقاس موحّد
   `512×512`، ومعاه `imgThumb` بـ `128`.
3. **`color`** — لون الخلفية الناعمة للقسم، بدل جدول الألوان الثابت في
   [`_tints`](../lib/core/widgets/app_icon.dart#L146).
4. **`sortOrder`** — ترتيب العرض من الداشبورد بدل ترتيب الـ `id`.
5. نفس الحقول بالظبط في `ListSubCategories`.

وبعدها في الفرونت: نشيل `CategoryIcons.artFor` / `tintFor` من التلات ملفات
وتبقى `CachedImage(url: cat.img)` هي الأساس، والأيقونة المحليّة placeholder
وقت التحميل بس. (ده شغل جاهز للتنفيذ ومستنّي الحقول دي.)

### 3.2 🟠 تتبّع الإعلانات

مفيش `AdImpression` ولا `AdClick`. من غيرهم مفيش إثبات للمعلن إن إعلانه
اتشاف، وبالتالي مفيش منتج إعلاني ينفع يتبيع.

```
POST AdImpression { adId }
POST AdClick      { adId }
```

ويا دوب كمان: `imgDark` (التطبيق فيه دارك مود كامل والبوسترات البيضا
بتضرب فيه)، و `catId` / `governorateId` للاستهداف (إعلان مطعم في بورسعيد
ميظهرش لحد في أسوان).

### 3.3 🟠 فلترة وبحث الأماكن على السيرفر

`NewSearchInPlaces` بيرجّع نتايج والتطبيق بيفلترها **محلياً**. التعليق في
[`filter_controller.dart`](../lib/features/home/presentation/pages/filter/filter_controller.dart)
صريح: *"distance → API, the rest applied locally"*. يعني مع 5000 مكان الفلتر
شغّال على أول صفحة بس.

```
POST NewSearchInPlaces {
  q, lang, lat, lng, catId, subCatId, governorateId,
  minRate, maxDistanceKm, priceLevel, openNow, hasOffers, isSpecial,
  sortBy: "distance|rate|newest|price", page, pageSize
}  →  { data: [...], meta: { total, page, pages } }
```

### 3.4 🟠 Pagination في قوائم الأماكن

الـ Product و Job و RealState endpoints فيهم `PaginationRequest` بالفعل
(`PageNumber` / `PageSize` + `PaginationResponse` بـ `TotalCount` و
`HasNext`). **بس endpoints الأماكن مفيهاش:**

`ListPlaces`, `NewListOffer`, `ListFavourite`, `NewListMyPlaces`,
`NewGetCommentListByPlaceId`

كلهم محتاجين نفس الـ `PaginationRequest` اللي مستخدم في الباقي. (وفي
التطبيق فيه `PagingController` معمول في
[`main_screen_controller.dart:21`](../lib/features/home/presentation/pages/home/tabs/main_screen/main_screen_controller.dart#L21)
ومش مربوط بحاجة.)

### 3.5 🟠 توكن الإشعارات

`DeviceId` بيتسجّل في اللوجين، و `FCMService` شغّال. بس `ApiNames.savePublicKey`
في التطبيق مش مستخدم، فلازم نتأكد إن الـ FCM token بيتحدّث لما Firebase
يعمله refresh (مش في اللوجين بس) — وإلا الإشعار الموجّه لمستخدم معيّن يفضل
واصل لتوكن قديم.

### 3.6 🟡 الإبلاغ عن محتوى (Report)

مفيش أي endpoint للإبلاغ عن مكان أو تعليق أو منتج. ده شرط على الستورز لأي
تطبيق فيه محتوى من المستخدمين (UGC) — وبقى عندنا سوق مفتوح، فبقى ألزم.

```
POST ReportContent { targetType: "place|comment|job|realState|product",
                     targetId, reason, note? }
POST BlockUser     { userId }
```

### 3.7 🟡 المفضلة

`AddFavourite` / `ListFavourite` بيشتغلوا على `placeId` بس. لازم يبقوا
polymorphic عشان المنتجات والوظائف والعقارات:

```
POST AddFavourite      { targetType: "place|job|realState|product", targetId }
GET  ListFavourite?targetType=&lang=&page=
```

> دلوقتي قلب المفضلة مش ظاهر على كروت المنتجات بالمرة، لأن إضافته من غير
> الـ endpoint معناها إننا نكدب على المستخدم.

### 3.8 🟡 المنتجات — حقول ناقصة

`ProductDto` فيه `Name` / `Price` / `IsAuction` / `Description` /
`MainImage` / `Lat` / `Lng` / `Address` / `Phone` / `CountView`. الناقص:

- **`Condition`** (جديد / مستعمل) — أول حاجة بيسأل عنها أي حد بيشتري مستعمل.
- **`IsNegotiable`** (قابل للتفاوض) و **`Currency`**.
- **`IsSold`** + `POST MarkProductSold { productId }` — إعلان مبيوع يتعلّم
  بدل ما يتحذف.
- **`Type`** (للبيع / مطلوب) — إعلانات "مطلوب" مش ممكنة حالياً.
- **`CreatedAt`** — مفيش تاريخ نشر خالص، فمينفعش ترتّب بالأحدث ولا تعرض
  "منشور منذ".
- **`SortBy`** في `GetProductsByFilters` — مفيش ترتيب خالص (الأحدث / الأرخص
  / الأقرب).
- **`moderationStatus`** (`pending` / `approved` / `rejected`) +
  `rejectionReason` — سوق مفتوح من غير مراجعة بيتملّي سبام في أسبوع.
- **`expiresAt`** + `POST RenewProduct { productId }` — صلاحية الإعلان.
- **المسافة** — `Lat` / `Lng` موجودين بس الـ DTO مش بيحسب `Distance` زي
  ما `PlaceDto` بتعمل، فمينفعش نعرض "على بعد 2 كم".

### 3.9 🟡 مواعيد العمل

`PlaceModel.time` نص حرّ واحد. مينفع تعمل بيه "مفتوح الآن" وهي من أهم
فلاتر أي دليل.

```json
"workingHours": [
  { "day": 0, "from": "09:00", "to": "23:00", "isClosed": false },
  { "day": 5, "isClosed": true }
],
"isOpenNow": true
```

### 3.10 🟡 تعليقات الأماكن

`AddComment` موجود، بس مفيش `UpdateComment` ولا `RemoveComment` ولا
**`ReplyToComment`** — صاحب المكان مش قادر يردّ على تقييم سلبي، وده بيفرق
جداً في دليل تجاري. (يلاحظ إن تعليقات **المنتجات** فيها `Update` و `Remove`
بالفعل — الأماكن بس اللي ناقصة.)

### 3.11 🟡 إعدادات التطبيق

`GetSetting` مستخدم، بس من المفروض يحمل كمان:

```json
{ "minAppVersionAndroid": "1.1.38", "minAppVersionIos": "1.1.38",
  "forceUpdate": false, "maintenanceMode": false, "maintenanceMessageAr": "",
  "marketplaceEnabled": true, "chatEnabled": false, "walletEnabled": false }
```

فيه [`update_app_dialog.dart`](../lib/features/home/presentation/widgets/update_app_dialog.dart)
جاهز ومستنّي الأرقام دي. والـ feature flags مهمة عشان نقدر نقفل السوق أو
الشات من السيرفر لو حصلت مشكلة، من غير ريليز.

### 3.12 ⚪️ الوظائف والعقارات — حقول ناقصة

**`JobModel`**: مفيش `catId` ولا نوع الوظيفة (دوام كامل/جزئي/عن بعد) ولا
`companyName`/`logo` ولا **`phone`/`whatsapp`** — يعني مفيش طريقة المستخدم
يتقدّم للوظيفة أصلاً. ومفيش `ApplyToJob` ولا `ListJobApplicants`.

**`RealStateModel`**: **مفيش `price` خالص** — إعلان عقار من غير سعر. ومفيش
`area` ولا `rooms` ولا `bathrooms` ولا `floor`، و `isFurnishedApartment`
بوليان واحد بدل `propertyType` (شقة / فيلا / أرض / محل / إداري).

---

## 4) ملخّص الأولويات

### شغل موبايل بس (الباك إند جاهز)

| # | البند | الأهمية |
|---|---|---|
| 1 | OTP: `ConfirmCodeRegister` + `ResendCode` (الشاشة موجودة) | 🔴 |
| 2 | تعليقات المنتجات (5 endpoints جاهزة) | 🟠 |
| 3 | `GetProductsByPlaceId` في تاب منتجات المكان | 🟠 |
| 4 | متابعة الوظائف والعقارات | 🟡 |
| 5 | المحفظة والنقاط والكوبونات | 🟡 |
| 6 | الشات | 🟡 |

### شغل باك إند

| # | البند | الأهمية |
|---|---|---|
| 1 | الكاتيجوريز: `img` مضمون + `color` + `sortOrder` | 🟠 طلب العميل |
| 2 | `AdImpression` / `AdClick` + `imgDark` + استهداف | 🟠 |
| 3 | فلترة وبحث الأماكن على السيرفر | 🟠 |
| 4 | Pagination في endpoints الأماكن | 🟠 |
| 5 | تحديث FCM token بعد الـ refresh | 🟠 |
| 6 | حقول المنتجات (الحالة، مبيوع، ترتيب، تاريخ، مراجعة) | 🟠 |
| 7 | `ReportContent` + `BlockUser` | 🟡 شرط ستورز |
| 8 | المفضلة polymorphic | 🟡 |
| 9 | مواعيد عمل منظّمة + "مفتوح الآن" | 🟡 |
| 10 | ردّ صاحب المكان على التقييم | 🟡 |
| 11 | `GetSetting`: إصدار أدنى + feature flags | 🟡 |
| 12 | `price` للعقارات + حقول الوظائف | ⚪️ |

### اتخلص ✅

حذف الحساب (باك إند + موبايل) · البانرات من الداشبورد + معاينة اللينك +
فتح المكان · السوق كامل · الإشعارات (مقروء / توجيه / سويتش) · إصلاح جدولة
الإعلانات · إصلاح منيو الحساب
