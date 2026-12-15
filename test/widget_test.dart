import 'package:flutter_test/flutter_test.dart';

import 'package:mashin_hesab/main.dart';
import 'package:mashin_hesab/widgets/keypad.dart';

/// تست دود رابط کاربری: فشار دکمه‌ها و بررسی نتیجه روی نمایشگر.
void main() {
  Finder keypadKey(String label) =>
      find.descendant(of: find.byType(Keypad), matching: find.text(label));

  testWidgets('۷ + ۳ = ۱۰ روی رابط کاربری', (WidgetTester tester) async {
    await tester.pumpWidget(const MashinHesabApp());
    await tester.pumpAndSettle();

    await tester.tap(keypadKey('۷'));
    await tester.pump();
    await tester.tap(keypadKey('+'));
    await tester.pump();
    await tester.tap(keypadKey('۳'));
    await tester.pump();
    await tester.tap(keypadKey('='));
    await tester.pump();

    expect(find.text('۱۰'), findsOneWidget);
  });

  testWidgets('تقسیم بر صفر پیام خطا نشان می‌دهد', (WidgetTester tester) async {
    await tester.pumpWidget(const MashinHesabApp());
    await tester.pumpAndSettle();

    await tester.tap(keypadKey('۹'));
    await tester.pump();
    await tester.tap(keypadKey('÷'));
    await tester.pump();
    await tester.tap(keypadKey('۰'));
    await tester.pump();
    await tester.tap(keypadKey('='));
    await tester.pump();

    expect(find.text('تقسیم بر صفر مجاز نیست'), findsOneWidget);
  });

  testWidgets('درصد نسبت به عملوند اول', (WidgetTester tester) async {
    await tester.pumpWidget(const MashinHesabApp());
    await tester.pumpAndSettle();

    for (final String label in <String>[
      '۲',
      '۰',
      '۰',
      '+',
      '۱',
      '۰',
      '%',
      '=',
    ]) {
      await tester.tap(keypadKey(label));
      await tester.pump();
    }

    expect(find.text('۲۲۰'), findsOneWidget);
  });
}
