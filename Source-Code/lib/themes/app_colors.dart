import 'package:material_ui/material_ui.dart';

/// SAFELY brand palette: navy, sky blue, and white.
abstract final class AppColors {
  static const Color navy = Color(0xFF0B2545);
  static const Color navyMid = Color(0xFF13315C);
  static const Color skyBlue = Color(0xFF0288D1);
  static const Color skyLight = Color(0xFF38BDF8);
  static const Color skySoft = Color(0xFFDFF2FE);

  static const Color lightBackground = Color(0xFFF5F9FD);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color darkBackground = Color(0xFF091528);
  static const Color darkSurface = Color(0xFF10233E);
  static const Color darkSurfaceElevated = Color(0xFF17304F);

  static const Color success = Color(0xFF1B7F4D);
  static const Color warning = Color(0xFFB26A00);
  static const Color danger = Color(0xFFC62828);

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [navy, Color(0xFF164E7E), skyBlue],
  );

  static Color fromHex(String hex) {
    final cleaned = hex.replaceAll('#', '').trim();
    return Color(int.parse('FF$cleaned', radix: 16));
  }
}
