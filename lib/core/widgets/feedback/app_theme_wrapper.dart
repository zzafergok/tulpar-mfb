import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Tema geçişini animasyonlu biçimde sarmalayan yardımcı widget'tır.
///
/// Uygulama kökünde veya preview/sandbox ekranlarında kullanılması hedeflenir.
/// ThemeMode bir `ValueNotifier` üzerinden beslendiğinde yumuşak geçiş sağlar.
class AppThemeWrapper extends StatefulWidget {
  const AppThemeWrapper({
    required this.themeModeListenable,
    required this.lightTheme,
    required this.darkTheme,
    required this.child,
    super.key,
    this.duration = const Duration(milliseconds: 250),
  });

  final ValueListenable<ThemeMode> themeModeListenable;
  final ThemeData lightTheme;
  final ThemeData darkTheme;
  final Widget child;
  final Duration duration;

  static ThemeMode toggleMode(ThemeMode currentMode) {
    return currentMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }

  @override
  State<AppThemeWrapper> createState() => _AppThemeWrapperState();
}

class _AppThemeWrapperState extends State<AppThemeWrapper> {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: widget.themeModeListenable,
      builder: (context, mode, _) {
        final theme = mode == ThemeMode.dark
            ? widget.darkTheme
            : widget.lightTheme;

        return AnimatedTheme(
          data: theme,
          duration: widget.duration,
          child: widget.child,
        );
      },
    );
  }
}
