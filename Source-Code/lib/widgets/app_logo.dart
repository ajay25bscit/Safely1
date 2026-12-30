import 'package:material_ui/material_ui.dart';

import '../themes/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 72, this.showWordmark = false});

  final double size;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    final logo = SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _ShieldLogoPainter()),
    );
    if (!showWordmark) return logo;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        logo,
        const SizedBox(height: 12),
        Text(
          'SAFELY',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.navy,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
        ),
      ],
    );
  }
}

class _ShieldLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final shieldPath = Path()
      ..moveTo(w * 0.5, h * 0.06)
      ..lineTo(w * 0.88, h * 0.22)
      ..lineTo(w * 0.88, h * 0.52)
      ..quadraticBezierTo(w * 0.86, h * 0.78, w * 0.5, h * 0.94)
      ..quadraticBezierTo(w * 0.14, h * 0.78, w * 0.12, h * 0.52)
      ..lineTo(w * 0.12, h * 0.22)
      ..close();

    final bgPaint = Paint()
      ..shader = const LinearGradient(
        colors: [AppColors.navy, AppColors.skyBlue],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Offset.zero & size);
    canvas.drawPath(shieldPath, bgPaint);

    final borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.035
      ..color = Colors.white.withValues(alpha: 0.9);
    canvas.drawPath(shieldPath, borderPaint);

    final checkPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.075
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = Colors.white;
    final check = Path()
      ..moveTo(w * 0.32, h * 0.50)
      ..lineTo(w * 0.45, h * 0.64)
      ..lineTo(w * 0.70, h * 0.36);
    canvas.drawPath(check, checkPaint);

    final dotPaint = Paint()..color = AppColors.skyLight;
    canvas.drawCircle(Offset(w * 0.72, h * 0.33), w * 0.045, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
