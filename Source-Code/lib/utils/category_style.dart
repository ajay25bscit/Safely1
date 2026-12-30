import 'package:material_ui/material_ui.dart';

import '../themes/app_colors.dart';

/// Maps category slugs and icon keys to icons and accent colours.
IconData categoryIcon(String iconKeyOrSlug) {
  switch (iconKeyOrSlug) {
    case 'personal':
    case 'person_shield':
      return Icons.privacy_tip_outlined;
    case 'women':
    case 'women_shield':
      return Icons.female_outlined;
    case 'children':
    case 'child_care':
      return Icons.child_care_outlined;
    case 'seniors':
    case 'elderly':
      return Icons.elderly_outlined;
    case 'workplace':
    case 'work':
      return Icons.work_outline;
    case 'cyber':
    case 'cyber_security':
      return Icons.security_outlined;
    case 'public':
    case 'public_safety':
      return Icons.groups_outlined;
    case 'consumer':
    case 'shopping_bag':
      return Icons.shopping_bag_outlined;
    case 'road':
    case 'traffic':
      return Icons.traffic_outlined;
    case 'emergency':
    case 'sos':
      return Icons.emergency_outlined;
    default:
      return Icons.shield_outlined;
  }
}

Color categoryAccent(String slug) {
  switch (slug) {
    case 'personal':
      return const Color(0xFF0B5CAD);
    case 'women':
      return const Color(0xFFAD1457);
    case 'children':
      return const Color(0xFF00838F);
    case 'seniors':
      return const Color(0xFF6A4C9C);
    case 'workplace':
      return const Color(0xFF3D5A80);
    case 'cyber':
      return const Color(0xFF0277BD);
    case 'public':
      return const Color(0xFF2E7D32);
    case 'consumer':
      return const Color(0xFFD84315);
    case 'road':
      return const Color(0xFFE65100);
    case 'emergency':
      return AppColors.danger;
    default:
      return AppColors.navy;
  }
}


Color hexToColor(String hex) => AppColors.fromHex(hex);
