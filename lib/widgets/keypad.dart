import 'package:flutter/material.dart';

import '../engine/calculator_engine.dart';
import 'neon_button.dart';

/// تعریف یک کلید: برچسب، برچسب دسترس‌پذیری، نقش و عملکرد.
class _KeyDef {
  const _KeyDef(
    this.label,
    this.semanticLabel,
    this.role,
    this.action, {
    this.icon,
  });

  final String label;
  final String semanticLabel;
  final KeyRole role;
  final void Function(CalcEngine engine) action;
  final IconData? icon;
}

/// صفحه‌کلید ۴×۵ — چیدمان بصری استاندارد ماشین حساب:
///
/// ```text
/// C   ⌫   %   ÷
/// ۷   ۸   ۹   ×
/// ۴   ۵   ۶   −
/// ۱   ۲   ۳   +
/// ۰۰  ۰   ٫   =
/// ```
///
/// اندازه دکمه‌ها از فضای موجود محاسبه می‌شود؛ هیچ‌گاه سرریز یا فشردگی رخ نمی‌دهد.
class Keypad extends StatelessWidget {
  const Keypad({super.key, required this.engine, required this.onChanged});

  final CalcEngine engine;

  /// بعد از هر فشار کلید صدا زده می‌شود تا UI بازسازی شود.
  final VoidCallback onChanged;

  static final List<List<_KeyDef>> _rows = <List<_KeyDef>>[
    <_KeyDef>[
      _KeyDef(
        'C',
        'پاک کردن کامل',
        KeyRole.function,
        (CalcEngine e) => e.reset(),
      ),
      _KeyDef(
        '⌫',
        'پاک کردن رقم آخر',
        KeyRole.function,
        (CalcEngine e) => e.pressBackspace(),
        icon: Icons.backspace_outlined,
      ),
      _KeyDef(
        '%',
        'درصد',
        KeyRole.function,
        (CalcEngine e) => e.pressPercent(),
      ),
      _KeyDef(
        '÷',
        'تقسیم',
        KeyRole.operator,
        (CalcEngine e) => e.pressOperator('/'),
      ),
    ],
    <_KeyDef>[
      _KeyDef('۷', 'هفت', KeyRole.digit, (CalcEngine e) => e.inputDigit('7')),
      _KeyDef('۸', 'هشت', KeyRole.digit, (CalcEngine e) => e.inputDigit('8')),
      _KeyDef('۹', 'نه', KeyRole.digit, (CalcEngine e) => e.inputDigit('9')),
      _KeyDef(
        '×',
        'ضرب',
        KeyRole.operator,
        (CalcEngine e) => e.pressOperator('*'),
      ),
    ],
    <_KeyDef>[
      _KeyDef('۴', 'چهار', KeyRole.digit, (CalcEngine e) => e.inputDigit('4')),
      _KeyDef('۵', 'پنج', KeyRole.digit, (CalcEngine e) => e.inputDigit('5')),
      _KeyDef('۶', 'شش', KeyRole.digit, (CalcEngine e) => e.inputDigit('6')),
      _KeyDef(
        '−',
        'تفریق',
        KeyRole.operator,
        (CalcEngine e) => e.pressOperator('-'),
      ),
    ],
    <_KeyDef>[
      _KeyDef('۱', 'یک', KeyRole.digit, (CalcEngine e) => e.inputDigit('1')),
      _KeyDef('۲', 'دو', KeyRole.digit, (CalcEngine e) => e.inputDigit('2')),
      _KeyDef('۳', 'سه', KeyRole.digit, (CalcEngine e) => e.inputDigit('3')),
      _KeyDef(
        '+',
        'جمع',
        KeyRole.operator,
        (CalcEngine e) => e.pressOperator('+'),
      ),
    ],
    <_KeyDef>[
      _KeyDef(
        '۰۰',
        'دو صفر',
        KeyRole.digit,
        (CalcEngine e) => e.inputDigit('00'),
      ),
      _KeyDef('۰', 'صفر', KeyRole.digit, (CalcEngine e) => e.inputDigit('0')),
      _KeyDef('٫', 'ممیز', KeyRole.digit, (CalcEngine e) => e.inputDecimal()),
      _KeyDef('=', 'مساوی', KeyRole.equals, (CalcEngine e) => e.pressEquals()),
    ],
  ];

  void _press(_KeyDef key) {
    key.action(engine);
    onChanged();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double maxW = constraints.maxWidth;
        final double maxH = constraints.maxHeight;
        // فاصله بین دکمه‌ها متناسب با اندازه صفحه
        final double gap = (maxW * 0.03).clamp(8.0, 14.0).toDouble();
        final double bw = (maxW - 3 * gap) / 4;
        final double bh = (maxH - 4 * gap) / 5;

        final List<Widget> rowWidgets = <Widget>[];
        for (final List<_KeyDef> row in _rows) {
          final List<Widget> cells = <Widget>[];
          for (final _KeyDef k in row) {
            cells.add(
              SizedBox(
                width: bw,
                height: bh,
                child: NeonButton(
                  label: k.label,
                  semanticLabel: k.semanticLabel,
                  role: k.role,
                  icon: k.icon,
                  size: Size(bw, bh),
                  onTap: () => _press(k),
                ),
              ),
            );
          }
          rowWidgets.add(Row(children: cells));
        }

        // شبکه با ترتیب بصری چپ‌به‌راست (استاندارد ماشین حساب)،
        // مستقل از جهت راست‌به‌چپ کل اپ.
        return Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: SizedBox(
              width: bw * 4 + 3 * gap,
              height: bh * 5 + 4 * gap,
              child: Column(children: rowWidgets),
            ),
          ),
        );
      },
    );
  }
}
