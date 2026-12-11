import 'package:material_ui/material_ui.dart';

/// The app icon (red square, white pulse line, live dot), drawn in code
/// so it stays sharp at any size and needs no image file.
class AppIconMark extends StatelessWidget {
  final double size;

  const AppIconMark({super.key, this.size = 32});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: const _IconPainter(),
    );
  }
}

class _IconPainter extends CustomPainter {
  const _IconPainter();

  static const List<Offset> _line = [
    Offset(187, 512),
    Offset(357, 512),
    Offset(417, 432),
    Offset(487, 632),
    Offset(572, 302),
    Offset(642, 572),
    Offset(687, 512),
    Offset(757, 512),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 1024;
    final rect = Offset.zero & size;

    final background = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFE53935), Color(0xFFB71C1C)],
      ).createShader(rect);
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(220 * s)),
      background,
    );

    final stroke = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 68 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final path = Path()..moveTo(_line.first.dx * s, _line.first.dy * s);
    for (final point in _line.skip(1)) {
      path.lineTo(point.dx * s, point.dy * s);
    }
    canvas.drawPath(path, stroke);

    canvas.drawCircle(
      Offset(827 * s, 512 * s),
      44 * s,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
