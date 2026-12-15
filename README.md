# ماشین حساب نئونی 💜

ماشین حساب فارسی، تیره و نئونی با دکمه‌های بنفش درخشان — ساخته‌شده با **Flutter**، کاملاً **راست‌به‌چپ** با ارقام فارسی (۰–۹)، آماده انتشار در **کافه‌بازار** و **Google Play**.

![رنگ‌ها](https://img.shields.io/badge/پس‌زمینه-#0A0A0F-black) ![اکسنت](https://img.shields.io/badge/اکسنت-#BF00FF-purple)

> 💡 **پیش‌نمایش سریع بدون نصب:** فایل `preview.html` را در مرورگر باز کنید — همان طراحی و منطق محاسبه به‌صورت صفحه تک‌فایلی.

---

## ✨ امکانات

- طراحی دقیقاً مطابق مرجع بصری: پس‌زمینه مشکی عمیق، بنفش نئونی `#BF00FF`، درخشش ملایم روی دکمه‌ها و عنوان
- چیدمان استاندارد ماشین حساب با کلیدهای: `C` `⌫` `%` `÷` | `۷ ۸ ۹ ×` | `۴ ۵ ۶ −` | `۱ ۲ ۳ +` | `۰۰ ۰ ٫ =`
- دکمه `=` بنفش توپر و انیمیشن نرم فشردن + لرزش لمسی (Haptic)
- نمایشگر با حاشیه نئونی، خط عبارت کم‌رنگ بالای عدد و کوچک‌سازی خودکار اعداد طولانی
- منطق محاسبه دقیق:
  - محاسبات زنجیره‌ای چپ‌به‌راست (`۲ × ۳ + ۴ × ۵ = ۵۰`)
  - درصد: در جمع/تفریق نسبت به عملوند اول (`۲۰۰ + ۱۰٪ = ۲۲۰`)، در ضرب/تقسیم و حالت تنها `v ÷ ۱۰۰`
  - تکرار مساوی (`۵ + ۳ = = =` → ۸، ۱۱، ۱۴)، جایگزینی عملگر، `۵ + =` → ۱۰
  - جلوگیری از تقسیم بر صفر با پیام «تقسیم بر صفر مجاز نیست»
  - گرد کردن به ۱۲ رقم معنی‌دار → `۰٫۱ + ۰٫۲ = ۰٫۳` (بدون `0.30000000000000004`)
  - حذف صفرهای انتهایی، سقف ۱۵ رقم، خطای «خارج از محدوده» برای نتایج بزرگ‌تر از ۱e16
  - `C` پاک‌سازی کامل، `⌫` حذف رقم آخر (روی نتیجه هم کار می‌کند)
- ریسپانسیو کامل: تلفن کوچک تا بزرگ، تبلت (چیدمان وسط‌چین با حداکثر عرض) و چرخش عمودی/افقی (در افقی، نمایشگر و کیبورد کنار هم)
- دسترس‌پذیری: برچسب فارسی برای همه دکمه‌ها (TalkBack)
- **بدون هیچ مجوزی** — مانیفست release هیچ `uses-permission` ندارد
- فونت **وزیرمتن** (لایسنس آزاد OFL — فایل `assets/fonts/OFL.txt`) برای نمایش یکدست فارسی

## 📁 ساختار پروژه

```text
mashin_hesab/
├── lib/
│   ├── main.dart                    # نقطه شروع اپ + تم + راست‌به‌چپ سراسری
│   ├── core/app_theme.dart          # پالت رنگ و استایل‌های متنی
│   ├── engine/calculator_engine.dart# موتور محاسبه (منطق خالص، بدون UI)
│   ├── screens/home_screen.dart     # صفحه اصلی (عمودی/افقی)
│   └── widgets/
│       ├── calc_display.dart        # نمایشگر نئونی
│       ├── keypad.dart              # صفحه‌کلید ۴×۵ تطبیقی
│       └── neon_button.dart         # دکمه نئونی با انیمیشن فشردن
├── test/engine_test.dart            # تست کامل موتور محاسبه (flutter test)
├── tool/prepare_android.py          # تنظیم خودکار اندروید بعد از flutter create
├── assets/
│   ├── icon/app_icon.png            # آیکون رسمی اپ (۱۰۲۴×۱۰۲۴)
│   ├── icon/app_icon_foreground.png # لایه جلوی آیکون تطبیقی اندروید
│   └── fonts/…                      # وزیرمتن (Regular/Bold) + لایسنس OFL
└── pubspec.yaml
```

## 🚀 اجرا در ۵ قدم

پیش‌نیاز: [Flutter SDK](https://docs.flutter.dev/get-started/install) (نسخه ۳٫۱۰ به بالا) + Android SDK.

```bash
# ۱) ورود به پوشه پروژه
cd mashin_hesab

# ۲) تولید پوشه‌های پلتفرم (اندروید) — نام پکیج خودتان را بگذارید
flutter create --org ir.YOURDOMAIN --project-name mashin_hesab --platforms android .

# ۳) پیکربندی اندروید: نام اپ، RTL و اسپلش تیره
python tool/prepare_android.py          # ویندوز: python tool\prepare_android.py

# ۴) نصب وابستگی‌ها و ساخت آیکون‌ها از تصویر مرجع
flutter pub get
dart run flutter_launcher_icons

# ۵) اجرا روی دستگاه/شبیه‌ساز
flutter run
```

> ⚠️ در قدم ۲ به‌جای `ir.YOURDOMAIN` یک شناسه یکتا بگذارید (مثلاً بر پایه دامنه یا نام توسعه‌دهنده‌تان)، چون `applicationId` باید روی کافه‌بازار و گوگل‌پلی یکتا باشد. بعداً هم قابل تغییر است (قدم بعدی).

## 📦 تغییر نام پکیج (Application ID)

اگر بعد از `flutter create` خواستید پکیج را عوض کنید، در فایل `android/app/build.gradle` (یا `build.gradle.kts` در نسخه‌های جدید) مقدار `applicationId` را تغییر دهید؛ مسیر فایل کاتلین `android/app/src/main/kotlin/...` هم باید هم‌نام شود. ساده‌ترین راه: همان دستور قدم ۲ را از اول با `--org` درست اجرا کنید.

## 🔨 ساخت خروجی انتشار

### کافه‌بازار (فایل APK)

```bash
flutter build apk --release
# خروجی: build/app/outputs/flutter-apk/app-release.apk
```

### Google Play (فایل AAB — اجباری)

```bash
flutter build appbundle --release
# خروجی: build/app/outputs/bundle/release/app-release.aab
```

### امضای خروجی (Release Signing)

۱) ساخت کلید با `keytool` (یک بار برای همیشه — فایل کلید را گم نکنید و منتشر نکنید):

```bash
keytool -genkey -v -keystore upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

فایل `upload-keystore.jks` را در `android/app/` قرار دهید (یا مسیرش را در قدم بعد بنویسید).

۲) فایل `android/key.properties` بسازید (این فایل را کامیت/منتشر نکنید — در `.gitignore` هست):

```properties
storePassword=رمزفروشگاه
keyPassword=رمزکلید
keyAlias=upload
storeFile=upload-keystore.jks
```

۳) در `android/app/build.gradle` (Groovy) بالای `android {` و داخل بلوک اضافه کنید:

```gradle
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

android {
    // ...
    signingConfigs {
        release {
            keyAlias = keystoreProperties['keyAlias']
            keyPassword = keystoreProperties['keyPassword']
            storeFile = keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword = keystoreProperties['storePassword']
        }
    }
    buildTypes {
        release {
            signingConfig = signingConfigs.release
        }
    }
}
```

اگر پروژه شما `build.gradle.kts` (Kotlin DSL) دارد، معادل آن:

```kotlin
import java.util.Properties
import java.io.FileInputStream

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String?
            keyPassword = keystoreProperties["keyPassword"] as String?
            storeFile = keystoreProperties["storeFile"]?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String?
        }
    }
    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}
```

بدون امضا، خروجی release با کلید دیباگ امضای می‌شود که برای استورها قابل قبول نیست.

## 🛒 چک‌لیست انتشار در کافه‌بازار

- [ ] فایل APK امضاشده (`app-release.apk`)
- [ ] نام اپ: «ماشین حساب» و نام پکیج یکتا
- [ ] آیکون ۵۱۲×۵۱۲: فایل `app-icon-512.png` (در ریشه همین پروژه)
- [ ] حداقل ۲ اسکرین‌شات موبایل (از `flutter run` روی دستگاه واقعی بگیرید؛ اپ را در حالت افقی هم امتحان کنید)
- [ ] بنر/توضیحات فارسی؛ نسخه در `pubspec.yaml` → `version: 1.0.0+1` (قبل از هر به‌روزرسانی افزایش دهید)
- [ ] دسته‌بندی «ابزارها» و محتوای رتبه‌بندی سنی پایین

## 🛒 چک‌لیست انتشار در Google Play

- [ ] فایل AAB امضاشده (`app-release.aab`)
- [ ] در Play Console آپلود در مسیر Production/Testing؛ امضای اپ Play را فعال کنید (App signing by Google Play)
- [ ] آیکون ۵۱۲×۵۱۲ + اسکرین‌شات‌ها + Feature Graphic (۱۰۲۴×۵۰۰)
- [ ] فرم «Permissions»: اپ هیچ مجوز حساسی ندارد — همه گزینه‌ها را «نه» علامت بزنید
- [ ] Data safety: هیچ داده‌ای جمع‌آوری/اشتراک‌گذاری نمی‌شود (این اپ کاملاً آفلاین است)

## 🧪 تست

تست‌ها (بدون نیاز به دستگاه):

```bash
flutter test
```

- `test/engine_test.dart` — بیش از ۴۰ مورد: عملیات پایه، زنجیره عملگرها، درصد (همه حالت‌ها)، تقسیم بر صفر، سرریز، سقف رقم، بک‌اسپیس روی همه حالت‌ها، قالب‌بندی و تبدیل ارقام فارسی.
- `test/widget_test.dart` — تست دود رابط کاربری: فشار واقعی دکمه‌ها (جمع، تقسیم بر صفر، درصد) و بررسی خروجی نمایشگر.

## 🔧 نکات فنی

- چیدمان شبکه از `LayoutBuilder` اندازه هر دکمه را از فضای موجود حساب می‌کند → در هیچ سایز صفحه‌ای سرریز یا فشردگی نداریم؛ در تبلت کل مجموعه وسط‌چین با حداکثر عرض ۵۲۰px (افقی: ۹۲۰px) می‌ماند.
- اعداد در نمایشگر با `TextDirection.ltr` داخل چیدمان RTL رندر می‌شوند تا علامت منفی و ممیز همیشه سر جایشان باشند.
- تغییرات مهم آینده را از `version` در `pubspec.yaml` شروع کنید (فرمت `name+code`: هر انتشار، `+1` افزایش یابد).
- اگر خواستید iOS هم بسازید: `flutter create --platforms ios .` و سپس `dart run flutter_launcher_icons` آیکون‌ها را آنجا هم می‌سازد.

## 📄 مجوزها

- کد این پروژه متعلق به شماست.
- فونت [وزیرمتن](https://github.com/rastikerdar/vazirmatn) با لایسنس SIL OFL 1.1 (`assets/fonts/OFL.txt`).
