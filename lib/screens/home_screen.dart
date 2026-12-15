import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_theme.dart';
import '../engine/calculator_engine.dart';
import '../widgets/calc_display.dart';
import '../widgets/keypad.dart';

/// صفحه اصلی: عنوان درخشان + نمایشگر نئونی + صفحه‌کلید.
/// در حالت عمودی چیدمان ستونی و در حالت افقی نمایشگر و کیبورد کنار هم قرار می‌گیرند.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CalcEngine _engine = CalcEngine();

  void _onChanged() {
    setState(() {});
    HapticFeedback.selectionClick();
  }

  Widget _header({double fontSize = 30}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'ماشین حساب',
          style: AppTextStyles.title.copyWith(fontSize: fontSize),
        ),
        const SizedBox(height: 10),
        Container(
          height: 2,
          width: 190,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.accent.withOpacity(0),
                AppColors.accent,
                AppColors.accent.withOpacity(0),
              ],
            ),
            borderRadius: BorderRadius.circular(2),
            boxShadow: const [
              BoxShadow(color: AppColors.accent, blurRadius: 10),
            ],
          ),
        ),
      ],
    );
  }

  Widget _portraitLayout(BoxConstraints constraints) {
    final double maxW = constraints.maxWidth;
    return Column(
      children: [
        const SizedBox(height: 6),
        _header(fontSize: (maxW * 0.075).clamp(24.0, 34.0).toDouble()),
        Expanded(
          flex: 4,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: CalcDisplay(engine: _engine),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 8,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 14),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Keypad(engine: _engine, onChanged: _onChanged),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _landscapeLayout() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 920),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _header(fontSize: 24),
                      const SizedBox(height: 14),
                      CalcDisplay(engine: _engine),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 5,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 480),
                    child: Keypad(engine: _engine, onChanged: _onChanged),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: AppColors.background,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              // حالت افقی: عرض زیاد + کوتاه‌تر بودن ارتفاع از عرض
              final bool landscape =
                  constraints.maxWidth >= 600 &&
                  constraints.maxWidth > constraints.maxHeight;
              if (landscape) return _landscapeLayout();
              return _portraitLayout(constraints);
            },
          ),
        ),
      ),
    );
  }
}
