import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../engine/calculator_engine.dart';

/// متن خط عبارت (بالای عدد) — مثل «۲۰۰ ×» یا «۵ =».
String expressionText(CalcEngine e) {
  if (e.error != null) return '';
  if (e.op != null && e.acc != null) {
    final String? a = fmt(e.acc!);
    return '${toFa(a ?? e.acc.toString())} ${kOpSymbols[e.op] ?? ''}';
  }
  if (e.evaluated && e.lastOp != null) {
    return '${toFa(e.entry)} =';
  }
  return '';
}

/// نمایشگر نئونی: حاشیه بنفش درخشان، عدد بزرگ سفید و خط عبارت کم‌رنگ.
class CalcDisplay extends StatelessWidget {
  const CalcDisplay({super.key, required this.engine});

  final CalcEngine engine;

  @override
  Widget build(BuildContext context) {
    final bool hasError = engine.error != null;
    final String expr = expressionText(engine);
    final String value = hasError ? engine.error! : toFa(engine.entry);

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 96),
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.displayTop, AppColors.displayBottom],
        ),
        border: Border.all(color: AppColors.displayBorder, width: 2),
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [BoxShadow(color: Color(0x4DBF00FF), blurRadius: 22)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // خط عبارت — ارتفاع ثابت تا جای عدد جابه‌جا نشود
          SizedBox(
            height: 22,
            child: Text(
              expr,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.expression,
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.right,
            ),
          ),
          const SizedBox(height: 2),
          // عدد اصلی — در RTL داخل متن با جهت LTR نمایش داده می‌شود تا
          // علامت منفی و ممیز در جای درست بمانند
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Text(
              value,
              maxLines: 1,
              style: hasError
                  ? AppTextStyles.resultError
                  : AppTextStyles.result,
              textDirection: hasError ? TextDirection.rtl : TextDirection.ltr,
            ),
          ),
        ],
      ),
    );
  }
}
