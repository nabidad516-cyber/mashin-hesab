import 'package:flutter/material.dart';

import '../core/app_theme.dart';

/// نقش دکمه برای انتخاب استایل.
enum KeyRole { digit, function, operator, equals }

/// دکمه نئونی: سطح تیره با حاشیه بنفش و درخشش ملایم؛
/// در حالت فشرده کوچک می‌شود و درخشش بیشتر می‌شود.
class NeonButton extends StatefulWidget {
  const NeonButton({
    super.key,
    required this.label,
    required this.semanticLabel,
    required this.onTap,
    required this.size,
    this.role = KeyRole.digit,
    this.icon,
  });

  /// برچسب نمایشی (ارقام فارسی یا نماد عملگر).
  final String label;

  /// برچسب فارسی برای TalkBack (دسترس‌پذیری).
  final String semanticLabel;

  final VoidCallback onTap;

  /// اندازه نهایی دکمه — توسط Keypad بر اساس فضای موجود محاسبه می‌شود.
  final Size size;

  final KeyRole role;
  final IconData? icon;

  @override
  State<NeonButton> createState() => _NeonButtonState();
}

class _NeonButtonState extends State<NeonButton> {
  bool _pressed = false;

  static const Duration _animDuration = Duration(milliseconds: 110);

  double get _fontSize {
    final double base = widget.size.width * 0.34;
    if (widget.role == KeyRole.equals) return base.clamp(20.0, 32.0).toDouble();
    return base.clamp(17.0, 30.0).toDouble();
  }

  double get _radius => (widget.size.width * 0.30).clamp(12.0, 26.0).toDouble();

  BoxDecoration _decoration() {
    switch (widget.role) {
      case KeyRole.equals:
        return BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: _pressed
                ? [const Color(0xFFE070FF), AppColors.equalsTop]
                : [AppColors.equalsTop, AppColors.equalsBottom],
          ),
          border: Border.all(color: AppColors.equalsBorder, width: 1.5),
          borderRadius: BorderRadius.circular(_radius),
          boxShadow: [
            BoxShadow(
              color: const Color(0x8CBF00FF),
              blurRadius: _pressed ? 30 : 22,
            ),
            const BoxShadow(color: Color(0x1FFFFFFF), blurRadius: 2),
          ],
        );
      case KeyRole.operator:
      case KeyRole.function:
      case KeyRole.digit:
        return BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: _pressed
                ? [AppColors.buttonTopPressed, AppColors.buttonBottomPressed]
                : [AppColors.buttonTop, AppColors.buttonBottom],
          ),
          border: Border.all(
            color: _pressed
                ? AppColors.buttonBorderPressed
                : AppColors.buttonBorder,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(_radius),
          boxShadow: [
            BoxShadow(
              color: _pressed
                  ? const Color(0x80BF00FF)
                  : const Color(0x38BF00FF),
              blurRadius: _pressed ? 22 : 12,
            ),
          ],
        );
    }
  }

  Widget _child() {
    final IconData? icon = widget.icon;
    if (icon != null) {
      return Icon(icon, size: _fontSize * 1.05, color: AppColors.textPrimary);
    }
    return Text(
      widget.label,
      maxLines: 1,
      style: TextStyle(
        fontSize: _fontSize,
        fontWeight: FontWeight.w700,
        color: Colors.white,
        fontFamily: 'Vazirmatn',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.semanticLabel,
      button: true,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _pressed = true),
        onTapCancel: () => setState(() => _pressed = false),
        onTapUp: (_) => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _pressed ? 0.93 : 1.0,
          duration: _animDuration,
          curve: Curves.easeOut,
          child: AnimatedContainer(
            duration: _animDuration,
            curve: Curves.easeOut,
            alignment: Alignment.center,
            decoration: _decoration(),
            child: _child(),
          ),
        ),
      ),
    );
  }
}
