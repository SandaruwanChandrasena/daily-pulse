import 'package:material_ui/material_ui.dart';

import 'app_icon_mark.dart';

/// The "Daily Pulse" logo: the app icon, then "Daily" in dark and "Pulse" in red.
/// Set [showIcon] to false where a bigger icon is already shown nearby.
class AppLogo extends StatelessWidget {
  final double fontSize;
  final bool showIcon;

  const AppLogo({super.key, this.fontSize = 24, this.showIcon = true});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final style = theme.textTheme.headlineSmall!.copyWith(
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.5,
      height: 1.2,
    );

    final text = Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'Daily',
            style: style.copyWith(color: colors.onSurface),
          ),
          TextSpan(
            text: 'Pulse',
            style: style.copyWith(color: colors.primary),
          ),
        ],
      ),
    );

    if (!showIcon) return text;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppIconMark(size: fontSize * 1.25),
        SizedBox(width: fontSize * 0.4),
        text,
      ],
    );
  }
}
