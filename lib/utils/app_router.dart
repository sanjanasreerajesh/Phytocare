import 'package:flutter/material.dart';
import '../models/diagnosis_model.dart';
import '../models/prediction_model.dart';
import '../models/scan_record_model.dart';
import '../screens/ai_result_screen.dart';
import '../screens/care_screen.dart';
import '../screens/chat_screen.dart';
import '../screens/diagnosis_screen.dart';
import '../screens/history_screen.dart';
import '../screens/main_shell.dart';
import '../screens/plants_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/scan_screen.dart';
import '../screens/splash_screen.dart';

// ── Route name constants ──────────────────────────────────────────────────────

class AppRoutes {
  AppRoutes._();
  static const splash   = '/';
  static const home     = '/home';
  static const scan     = '/scan';
  static const aiResult = '/ai_result';   // ← new: TFLite prediction result
  static const diagnosis = '/diagnosis';  // ← legacy: static diagnosis model
  static const plants   = '/plants';
  static const history  = '/history';
  static const care     = '/care';
  static const chat     = '/chat';
  static const profile  = '/profile';
}

// ── Central router ────────────────────────────────────────────────────────────

class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _fade(const SplashScreen());

      case AppRoutes.home:
        return _fade(const MainShell());

      case AppRoutes.scan:
        return _slideUp(const ScanScreen());

      case AppRoutes.aiResult:
        final result = settings.arguments as PredictionResult;
        return _slideRight(AIResultScreen(result: result));

      case AppRoutes.diagnosis:
        final diag = settings.arguments as DiagnosisModel;
        return _slideRight(DiagnosisScreen(diagnosis: diag));

      case AppRoutes.plants:
        return _slideRight(const PlantsScreen());

      case AppRoutes.history:
        return _slideRight(const HistoryScreen());

      case AppRoutes.care:
        return _slideRight(const CareScreen());

      case AppRoutes.chat:
        return _slideRight(const ChatScreen());

      case AppRoutes.profile:
        return _slideRight(const ProfileScreen());

      default:
        return _fade(const MainShell());
    }
  }

  // ── Page transition helpers ───────────────────────────────────────────────

  static PageRoute<T> _fade<T>(Widget page) => PageRouteBuilder<T>(
        pageBuilder:        (_, _, _) => page,
        transitionDuration: const Duration(milliseconds: 500),
        reverseTransitionDuration: const Duration(milliseconds: 350),
        transitionsBuilder: (_, anim, _, child) =>
            FadeTransition(opacity: anim, child: child),
      );

  static PageRoute<T> _slideRight<T>(Widget page) => PageRouteBuilder<T>(
        pageBuilder:        (_, _, _) => page,
        transitionDuration: const Duration(milliseconds: 320),
        reverseTransitionDuration: const Duration(milliseconds: 280),
        transitionsBuilder: (_, anim, _, child) {
          final tween = Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOutCubic));
          return SlideTransition(
              position: anim.drive(tween), child: child);
        },
      );

  static PageRoute<T> _slideUp<T>(Widget page) => PageRouteBuilder<T>(
        pageBuilder:        (_, _, _) => page,
        transitionDuration: const Duration(milliseconds: 380),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        transitionsBuilder: (_, anim, _, child) {
          final tween = Tween<Offset>(
            begin: const Offset(0.0, 1.0),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOutCubic));
          return SlideTransition(
              position: anim.drive(tween), child: child);
        },
      );

  // ── Convenience push helpers ──────────────────────────────────────────────

  static Future<void> goScan(BuildContext ctx) =>
      Navigator.pushNamed(ctx, AppRoutes.scan);

  static Future<void> goAiResult(BuildContext ctx, PredictionResult r) =>
      Navigator.pushNamed(ctx, AppRoutes.aiResult, arguments: r);

  static Future<void> goDiagnosis(BuildContext ctx, DiagnosisModel d) =>
      Navigator.pushNamed(ctx, AppRoutes.diagnosis, arguments: d);

  static Future<void> goPlants(BuildContext ctx)  =>
      Navigator.pushNamed(ctx, AppRoutes.plants);

  static Future<void> goHistory(BuildContext ctx) =>
      Navigator.pushNamed(ctx, AppRoutes.history);

  static Future<void> goCare(BuildContext ctx)    =>
      Navigator.pushNamed(ctx, AppRoutes.care);

  static Future<void> goChat(BuildContext ctx)    =>
      Navigator.pushNamed(ctx, AppRoutes.chat);

  static Future<void> goProfile(BuildContext ctx) =>
      Navigator.pushNamed(ctx, AppRoutes.profile);

  static void pop(BuildContext ctx) => Navigator.pop(ctx);

  static Future<void> goHomeReplace(BuildContext ctx) =>
      Navigator.pushReplacementNamed(ctx, AppRoutes.home);

  // Kept for legacy scan history taps that still have a diagnosisId
  static Future<void> goDiagnosisForScan(
          BuildContext ctx, ScanRecordModel _, DiagnosisModel d) =>
      Navigator.pushNamed(ctx, AppRoutes.diagnosis, arguments: d);
}
