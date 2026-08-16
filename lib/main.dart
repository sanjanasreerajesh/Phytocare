import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'models/stored_plant.dart';
import 'models/stored_scan_record.dart';
import 'providers/ai_provider.dart';
import 'providers/plant_provider.dart';
import 'providers/scan_history_provider.dart';
import 'providers/scan_provider.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'utils/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ── Hive local storage ───────────────────────────────────────────────────
  await Hive.initFlutter();
  Hive.registerAdapter(StoredPlantAdapter());
  Hive.registerAdapter(StoredScanRecordAdapter());

  final plantBox   = await Hive.openBox<StoredPlant>(PlantProvider.boxKey);
  final historyBox = await Hive.openBox<StoredScanRecord>(ScanHistoryProvider.boxKey);

  // ── System chrome ────────────────────────────────────────────────────────
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(
    MultiProvider(
      providers: [
        // ── Persistent data ──────────────────────────────────────────────
        ChangeNotifierProvider(
          create: (_) => PlantProvider(plantBox),
        ),
        ChangeNotifierProvider(
          create: (_) => ScanHistoryProvider(historyBox),
        ),

        // ── Scan session (image picker, state machine) ───────────────────
        ChangeNotifierProvider(
          create: (_) => ScanProvider(),
        ),

        // ── TFLite AI — init triggered in SplashScreen ───────────────────
        ChangeNotifierProvider(
          create: (_) => AIProvider(),
        ),
      ],
      child: const PhytoCareApp(),
    ),
  );
}

class PhytoCareApp extends StatelessWidget {
  const PhytoCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PhytoCare',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRouter.onGenerateRoute,
      home: const SplashScreen(),
    );
  }
}
