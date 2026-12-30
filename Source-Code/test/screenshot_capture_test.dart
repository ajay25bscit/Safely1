
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:safely/database/app_database.dart';
import 'package:safely/database/safety_repository.dart';
import 'package:safely/localization/app_localizations.dart';
import 'package:safely/providers/content_provider.dart';
import 'package:safely/providers/settings_provider.dart';
import 'package:safely/screens/emergency_screen.dart';
import 'package:safely/screens/home_screen.dart';
import 'package:safely/screens/learn_screen.dart';
import 'package:safely/screens/quiz_screen.dart';
import 'package:safely/services/dialer_service.dart';
import 'package:safely/services/notification_service.dart';
import 'package:safely/services/settings_service.dart';
import 'package:safely/themes/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

Future<void> _save(WidgetTester tester, Finder boundaryFinder, String name) async {
  await tester.pumpAndSettle(const Duration(milliseconds: 500));
  final boundary = tester.renderObject<RenderRepaintBoundary>(boundaryFinder);
  final image = await boundary.toImage(pixelRatio: 2.0);
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
  final bytes = byteData!.buffer.asUint8List();
  final file = File('C:/safely/assets/screenshots/$name');
  file.createSync(recursive: true);
  file.writeAsBytesSync(bytes);
}

Widget _wrap(Widget child, {required ContentProvider content, required SettingsProvider settings, required SafetyRepository repo, Locale locale = const Locale('en')}) {
  return MultiProvider(
    providers: [
      Provider<SafetyRepository>.value(value: repo),
      Provider<DialerService>(create: (_) => DialerService()),
      Provider<NotificationService>(create: (_) => NotificationService()),
      ChangeNotifierProvider<ContentProvider>.value(value: content),
      ChangeNotifierProvider<SettingsProvider>.value(value: settings),
    ],
    child: MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppTheme.light,
      home: RepaintBoundary(key: const ValueKey('shot'), child: child),
    ),
  );
}

Future<void> _loadFonts() async {
  // Load Noto fonts for real rendering
  Future<void> load(String family, String path) async {
    final data = File(path).readAsBytesSync();
    final loader = FontLoader(family);
    loader.addFont(Future.value(ByteData.view(data.buffer)));
    await loader.load();
  }
  for (final f in [
    ['NotoSans', 'assets/fonts/NotoSans-Regular.ttf'],
    ['NotoSansTamil', 'assets/fonts/NotoSansTamil-Regular.ttf'],
  ]) {
    try { await load(f[0], f[1]); } catch (_) {}
  }
  // Material icons
  try {
    final loader = FontLoader('MaterialIcons');
    final data = File(r'C:/src/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf').readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(data.buffer)));
    await loader.load();
  } catch (_) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  final factory = databaseFactoryFfi;

  testWidgets('capture screenshots', (tester) async {
    await _loadFonts();
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final settingsService = SettingsService(prefs);
    final settings = SettingsProvider(settingsService, NotificationService());
    await settings.load();

    final dir = await Directory.systemTemp.createTemp('safely_shots_');
    final db = AppDatabase(databaseFactoryOverride: factory, databasePathOverride: '${dir.path}/shots.db');
    final repo = SafetyRepository(database: db);
    final content = ContentProvider(repo);
    await content.loadHome();

    await tester.pumpWidget(_wrap(const HomeScreen(), content: content, settings: settings, repo: repo));
    await tester.pumpAndSettle(const Duration(seconds: 1));
    await _save(tester, find.byKey(const ValueKey('shot')), '01_home.png');

    await tester.pumpWidget(_wrap(const LearnScreen(), content: content, settings: settings, repo: repo));
    await tester.pumpAndSettle(const Duration(seconds: 1));
    await _save(tester, find.byKey(const ValueKey('shot')), '02_learn.png');

    await tester.pumpWidget(_wrap(const QuizScreen(), content: content, settings: settings, repo: repo));
    await tester.pumpAndSettle(const Duration(seconds: 1));
    await _save(tester, find.byKey(const ValueKey('shot')), '03_quiz.png');

    await tester.pumpWidget(_wrap(const EmergencyScreen(), content: content, settings: settings, repo: repo));
    await tester.pumpAndSettle(const Duration(seconds: 1));
    await _save(tester, find.byKey(const ValueKey('shot')), '04_emergency.png');

    await settings.setLocale(const Locale('ta'));
    await content.loadHome();
    await tester.pumpWidget(_wrap(const HomeScreen(), content: content, settings: settings, repo: repo, locale: const Locale('ta')));
    await tester.pumpAndSettle(const Duration(seconds: 1));
    await _save(tester, find.byKey(const ValueKey('shot')), '05_home_tamil.png');

    await db.close();
    if (await dir.exists()) await dir.delete(recursive: true);
  });
}
