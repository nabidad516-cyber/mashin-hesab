/// موتور محاسبه ماشین حساب — منطق خالص و مستقل از UI.
///
/// نمای داخلی عدد به‌صورت رشته با ارقام لاتین ('0'..'9'، '.'، '-' پیش از عدد)
/// نگه داشته می‌شود و فقط هنگام نمایش به ارقام فارسی تبدیل می‌شود.
/// این منطق با مجموعه‌ای از تست‌ها (test/engine_test.dart) پوشش داده شده است.
library;

const int kMaxDigits = 15; // حداکثر تعداد رقم ورودی
const double kMaxAbs = 1e16; // بزرگ‌تر از این → خطای سرریز
const double kMinAbs =
    1e-15; // کوچک‌تر از این (و ناصفر) → صفر در نظر گرفته می‌شود

/// نماد نمایشی عملگرها.
const Map<String, String> kOpSymbols = <String, String>{
  '+': '+',
  '-': '−',
  '*': '×',
  '/': '÷',
};

const Map<String, String> _faDigits = <String, String>{
  '0': '۰',
  '1': '۱',
  '2': '۲',
  '3': '۳',
  '4': '۴',
  '5': '۵',
  '6': '۶',
  '7': '۷',
  '8': '۸',
  '9': '۹',
  '.': '٫',
  '-': '−',
};

/// تبدیل نمایشی رشته عدد به ارقام فارسی.
String toFa(String s) {
  final buffer = StringBuffer();
  for (final ch in s.split('')) {
    buffer.write(_faDigits[ch] ?? ch);
  }
  return buffer.toString();
}

/// تجزیه امن رشته ورودی (حالت‌هایی مثل '5.' یا '-' را هم می‌پذیرد).
double parseEntry(String s) {
  var t = s;
  if (t.endsWith('.')) t = t.substring(0, t.length - 1);
  if (t.isEmpty || t == '-') return 0;
  return double.parse(t);
}

/// قالب‌بندی نتیجه: حذف صفرهای انتهایی و جلوگیری از خطای اعشار شناور.
/// خروجی null یعنی «خارج از محدوده».
String? fmt(double x) {
  if (x.isNaN || x.isInfinite) return null;
  if (x == 0) return '0'; // صفر منفی هم پوشش داده می‌شود
  final double ax = x.abs();
  if (ax >= kMaxAbs) return null;
  if (ax < kMinAbs) return '0';

  String s = x.toStringAsPrecision(12);
  if (s.contains('e') || s.contains('E')) {
    final parts = s.toLowerCase().split('e');
    var mant = parts[0];
    final int exp = int.parse(parts[1]);
    var neg = false;
    if (mant.startsWith('-')) {
      neg = true;
      mant = mant.substring(1);
    }
    mant = mant.replaceAll('.', '');
    if (exp < 0) {
      if (exp < -15) return '0';
      s = '0.${'0' * (-exp - 1)}$mant';
    } else {
      final int intLen = exp + 1;
      if (intLen > 16) return null;
      if (mant.length <= intLen) {
        s = mant + '0' * (intLen - mant.length);
      } else {
        s = mant.substring(0, intLen) + '.' + mant.substring(intLen);
      }
    }
    if (neg) s = '-$s';
  }
  if (s.contains('.')) {
    s = s.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
  }
  return s;
}

/// وضعیت ماشین حساب. تمام تغییرات وضعیت از طریق متدهای عمومی انجام می‌شود.
class CalcEngine {
  /// مقدار فعلی نمایش داده‌شده (ارقام لاتین).
  String entry = '0';

  /// عملوند اول / انباشته.
  double? acc;

  /// عملگر در انتظار: '+', '-', '*', '/'
  String? op;

  /// کاربر در حال تایپ رقم جدید است.
  bool typing = false;

  /// آخرین حالت، نتیجه محاسبه است (رقم بعدی محاسبه تازه را آغاز می‌کند).
  bool evaluated = false;

  /// برای تکرار «مساوی»: آخرین عملگر و عملوند دوم.
  String? lastOp;
  double? lastSecond;

  /// پیام خطا (null یعنی بدون خطا).
  String? error;

  CalcEngine() {
    reset();
  }

  /// پاک‌سازی کامل (دکمه C).
  void reset() {
    entry = '0';
    acc = null;
    op = null;
    typing = false;
    evaluated = false;
    lastOp = null;
    lastSecond = null;
    error = null;
  }

  /// ورود به حالت خطا: کل وضعیت پاک و پیام نمایش داده می‌شود.
  void _fail(String msg) {
    entry = '0';
    acc = null;
    op = null;
    typing = false;
    evaluated = false;
    lastOp = null;
    lastSecond = null;
    error = msg;
  }

  /// اعمال عملگر دومَئی؛ خروجی null یعنی خطا (پیام در [error] ثبت شده).
  double? _apply(double a, String operation, double b) {
    double r;
    switch (operation) {
      case '+':
        r = a + b;
      case '-':
        r = a - b;
      case '*':
        r = a * b;
      case '/':
        if (b == 0) {
          _fail('تقسیم بر صفر مجاز نیست');
          return null;
        }
        r = a / b;
      default:
        _fail('خطای نامشخص');
        return null;
    }
    if (r.isNaN || r.isInfinite) {
      _fail('خارج از محدوده');
      return null;
    }
    // گرد کردن به ۱۲ رقم معنی‌دار برای جلوگیری از خطای اعشار شناور (0.1+0.2)
    r = double.parse(r.toStringAsPrecision(12));
    if (!r.isFinite || r.abs() >= kMaxAbs) {
      _fail('خارج از محدوده');
      return null;
    }
    return r;
  }

  void _startNewNumber() {
    if (evaluated) {
      entry = '0';
      acc = null;
      op = null;
      evaluated = false;
    }
    if (!typing) entry = '0';
  }

  /// ورود رقم: d یکی از '0'..'9' یا '00'.
  void inputDigit(String d) {
    if (error != null) reset();
    _startNewNumber();
    final int digits = entry.replaceAll(RegExp(r'[-.]'), '').length;
    if (d == '00') {
      if (entry == '0') return;
      if (digits + 2 > kMaxDigits) return;
      entry += '00';
    } else {
      if (entry == '0') {
        if (d == '0') {
          typing = true;
          return;
        }
        entry = d;
      } else if (digits + 1 > kMaxDigits) {
        return;
      } else {
        entry += d;
      }
    }
    typing = true;
  }

  /// ورود ممیز فارسی (٫).
  void inputDecimal() {
    if (error != null) reset();
    _startNewNumber();
    typing = true;
    if (!entry.contains('.')) entry += '.';
  }

  /// انتخاب عملگر: محاسبات زنجیره‌ای چپ‌به‌راست انجام می‌شود.
  void pressOperator(String newOp) {
    if (error != null) return;
    if (evaluated) {
      acc = parseEntry(entry);
      op = newOp;
      evaluated = false;
      typing = false;
      return;
    }
    if (typing) {
      final double v = parseEntry(entry);
      if (acc == null) {
        acc = v;
      } else if (op != null) {
        final double? r = _apply(acc!, op!, v);
        if (r == null) return;
        acc = r;
        final String? f = fmt(r);
        if (f == null) return;
        entry = f;
      }
      op = newOp;
      typing = false;
    } else {
      acc ??= parseEntry(entry);
      op = newOp;
    }
  }

  /// دکمه مساوی؛ فشردن مجدد، آخرین عمل را تکرار می‌کند.
  void pressEquals() {
    if (error != null) return;
    if (evaluated) {
      if (lastOp == null || lastSecond == null) return;
      final double? r = _apply(parseEntry(entry), lastOp!, lastSecond!);
      if (r == null) return;
      final String? f = fmt(r);
      if (f == null) return;
      entry = f;
      return;
    }
    if (op != null && acc != null) {
      final double second = parseEntry(entry);
      final double? r = _apply(acc!, op!, second);
      if (r == null) return;
      final String? f = fmt(r);
      if (f == null) {
        _fail('خارج از محدوده');
        return;
      }
      lastOp = op;
      lastSecond = second;
      entry = f;
      acc = null;
      op = null;
      evaluated = true;
      typing = false;
      return;
    }
    // بدون عملگر در انتظار: فقط نرمال‌سازی عدد فعلی
    final String? fv = fmt(parseEntry(entry));
    if (fv == null) return;
    entry = fv;
    evaluated = true;
    typing = false;
  }

  /// درصد: در جمع و تفریق نسبت به عملوند اول؛ در ضرب، تقسیم و حالت تنها v/100.
  void pressPercent() {
    if (error != null) return;
    double v = parseEntry(entry);
    if ((op == '+' || op == '-') && acc != null) {
      v = (acc! * v) / 100;
    } else {
      v = v / 100;
    }
    final String? f = fmt(v);
    if (f == null) {
      _fail('خارج از محدوده');
      return;
    }
    entry = f;
    typing = true;
    evaluated = false;
  }

  /// حذف آخرین رقم؛ در حالت نمایش نتیجه، نتیجه قابل ویرایش می‌شود.
  void pressBackspace() {
    if (error != null) {
      error = null;
      return;
    }
    evaluated = false;
    typing = true;
    var e = entry;
    if (e.length > 1) {
      e = e.substring(0, e.length - 1);
    } else {
      e = '0';
    }
    if (e.isEmpty || e == '-' || e == '-0') e = '0';
    entry = e;
  }
}
