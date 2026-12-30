import 'package:url_launcher/url_launcher.dart';

typedef LaunchUrlCallback = Future<bool> Function(Uri uri, {LaunchMode mode});

class DialerService {
  DialerService({LaunchUrlCallback? launcher}) : _launcher = launcher ?? _defaultLaunch;

  final LaunchUrlCallback _launcher;

  static Future<bool> _defaultLaunch(Uri uri, {LaunchMode mode = LaunchMode.platformDefault}) {
    return launchUrl(uri, mode: mode);
  }

  Future<bool> dialNumber(String number) async {
    final normalized = number.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri(scheme: 'tel', path: normalized);
    // Use platform default (ACTION_DIAL on Android) - no direct call permission.
    return _launcher(uri, mode: LaunchMode.platformDefault);
  }

  Future<bool> openUrl(String url) async {
    final uri = Uri.parse(url);
    return _launcher(uri, mode: LaunchMode.externalApplication);
  }
}
