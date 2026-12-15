# -*- coding: utf-8 -*-
"""
آماده‌سازی پیکربندی اندروید برای انتشار — بعد از «flutter create» اجرا شود:

    python tool/prepare_android.py

کارهایی که انجام می‌دهد:
  ۱) نام نمایشی اپ در AndroidManifest.xml → «ماشین حساب»
  ۲) افزودن android:supportsRtl="true"
  ۳) زمینه‌ی لانچ و تم اصلی → مشکی عمیق (#0A0A0F) تا فلش سفید هنگام باز شدن اپ دیده نشود

اسکریپت idempotent است؛ چند بار اجرایش مشکلی ندارد.
"""
import os
import re
import sys

PROJECT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ANDROID = os.path.join(PROJECT, "android")

APP_LABEL = "ماشین حساب"
DARK_HEX = "#0A0A0F"

changed = []


def read(path):
    with open(path, "r", encoding="utf-8") as f:
        return f.read()


def write(path, content):
    with open(path, "w", encoding="utf-8", newline="") as f:
        f.write(content)


def patch_manifest():
    path = os.path.join(ANDROID, "app", "src", "main", "AndroidManifest.xml")
    if not os.path.exists(path):
        print("!! AndroidManifest.xml پیدا نشد — اول flutter create را اجرا کنید.")
        sys.exit(1)
    xml = read(path)

    # نام نمایشی اپ
    xml, n = re.subn(r'android:label="[^"]*"', 'android:label="%s"' % APP_LABEL, xml, count=1)
    if n:
        changed.append("نام اپ → %s" % APP_LABEL)

    # RTL
    if "android:supportsRtl" not in xml:
        xml, n = re.subn(r"<application\b", '<application\n        android:supportsRtl="true"', xml, count=1)
        if n:
            changed.append("افزودن android:supportsRtl=\"true\"")

    write(path, xml)


DARK_LAUNCH = """<?xml version="1.0" encoding="utf-8"?>
<!-- زمینه لانچ: مشکی عمیق (بدون فلش سفید هنگام شروع اپ) -->
<layer-list xmlns:android="http://schemas.android.com/apk/res/android">
    <item>
        <color android:color="%s" />
    </item>
</layer-list>
""" % DARK_HEX


def patch_launch_background(res_root):
    drawable_dir = os.path.join(res_root, "drawable")
    if not os.path.isdir(drawable_dir):
        return
    path = os.path.join(drawable_dir, "launch_background.xml")
    if os.path.exists(path):
        write(path, DARK_LAUNCH)
        changed.append("زمینه لانچ تیره → %s" % os.path.relpath(path, PROJECT))


def patch_styles(values_dir):
    """تم Light → Black تا پس‌زمینه‌ی پنجره قبل از رندر فلاتر تیره باشد."""
    path = os.path.join(values_dir, "styles.xml")
    if not os.path.exists(path):
        return
    xml = read(path)
    xml2 = xml.replace("Theme.Light.NoTitleBar", "Theme.Black.NoTitleBar")
    if xml2 != xml:
        write(path, xml2)
        changed.append("تم تیره → %s" % os.path.relpath(path, PROJECT))


def patch_v31_splash(res_root):
    """اندروید ۱۲+: رنگ پس‌زمینه اسپلش سیستم را تیره کن (اگر فایل موجود باشد)."""
    path = os.path.join(res_root, "values-v31", "styles.xml")
    if not os.path.exists(path):
        return
    xml = read(path)
    if "windowSplashScreenBackground" in xml:
        xml2 = re.sub(
            r'android:windowSplashScreenBackground="[^"]*"',
            'android:windowSplashScreenBackground="%s"' % DARK_HEX,
            xml,
        )
        if xml2 != xml:
            write(path, xml2)
            changed.append("رنگ اسپلش اندروید ۱۲+ → %s" % os.path.relpath(path, PROJECT))
    else:
        # درج در اولین استایل LaunchTheme
        xml2 = re.sub(
            r'(<style name="LaunchTheme"[^>]*>)',
            r'\1\n        <item name="android:windowSplashScreenBackground">%s</item>' % DARK_HEX,
            xml,
            count=1,
        )
        if xml2 != xml:
            write(path, xml2)
            changed.append("درج رنگ اسپلش اندروید ۱۲+ → %s" % os.path.relpath(path, PROJECT))


def main():
    if not os.path.isdir(ANDROID):
        print("=" * 60)
        print("پوشه android/ پیدا نشد!")
        print("اول این دستور را داخل پوشه پروژه اجرا کنید:")
        print("  flutter create --org ir.YOURDOMAIN --project-name mashin_hesab --platforms android .")
        print("(به‌جای ir.YOURDOMAIN دامنه/نام خودتان را بگذارید)")
        print("=" * 60)
        sys.exit(1)

    main_res = os.path.join(ANDROID, "app", "src", "main", "res")

    patch_manifest()
    patch_launch_background(main_res)
    patch_styles(os.path.join(main_res, "values"))
    patch_styles(os.path.join(main_res, "values-night"))  # اگر موجود باشد
    patch_styles(os.path.join(main_res, "values-v31"))    # اگر موجود باشد
    patch_v31_splash(main_res)

    print("=" * 60)
    if changed:
        print("تغییرات اعمال‌شده:")
        for c in changed:
            print("  ✓ " + c)
    else:
        print("همه‌چیز از قبل درست بود؛ تغییری لازم نبود.")
    print("=" * 60)
    print("قدم بعدی:")
    print("  flutter pub get")
    print("  dart run flutter_launcher_icons   ← ساخت آیکون‌ها از assets/icon/app_icon.png")
    print("  flutter run                       ← اجرای آزمایشی")


if __name__ == "__main__":
    main()
