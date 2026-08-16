import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../models/prediction_model.dart';
import '../models/scan_record_model.dart';
import '../providers/ai_provider.dart';
import '../providers/scan_history_provider.dart';
import '../providers/scan_provider.dart';
import '../theme/app_theme.dart';
import '../utils/app_router.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animCtrl;
  late final Animation<double> _scanLine;
  late final Animation<double> _pulse;

  bool _isDemoAnalysing = false;

  @override
  void initState() {
    super.initState();

    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _scanLine = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _animCtrl,
        curve: Curves.easeInOut,
      ),
    );

    _pulse = Tween<double>(
      begin: 0.95,
      end: 1.05,
    ).animate(
      CurvedAnimation(
        parent: _animCtrl,
        curve: Curves.easeInOut,
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<ScanProvider>().reset();
      context.read<AIProvider>().reset();
    });
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    super.dispose();
  }

  // ===========================================================================
  // IMAGE ACTIONS
  // ===========================================================================

  Future<void> _capture() async {
    context.read<AIProvider>().reset();
    await context.read<ScanProvider>().pickFromCamera();
  }

  Future<void> _gallery() async {
    context.read<AIProvider>().reset();
    await context.read<ScanProvider>().pickFromGallery();
  }

  void _retake() {
    _animCtrl.stop();

    if (mounted) {
      setState(() {
        _isDemoAnalysing = false;
      });
    }

    context.read<ScanProvider>().reset();
    context.read<AIProvider>().reset();
  }

  // ===========================================================================
  // DEMO ANALYSIS
  //
  // CURRENTLY WE ARE NOT USING THE REAL AI MODEL.
  //
  // healthy.png       -> Healthy
  // early_blight.png  -> Tomato Early Blight
  //
  // IMPORTANT:
  // We use XFile.name instead of XFile.path because on Flutter Web the path
  // can be a temporary/blob path and should not be used to identify the
  // original image filename.
  // ===========================================================================

  Future<void> _analyse() async {
    final scanProv = context.read<ScanProvider>();
    final historyProv = context.read<ScanHistoryProvider>();

    final XFile? image = scanProv.selectedImage;

    if (image == null) {
      _showSnack('Please capture or select an image first.');
      return;
    }

    setState(() {
      _isDemoAnalysing = true;
    });

    _animCtrl.repeat(reverse: true);

    // Simulate AI processing.
    await Future.delayed(const Duration(milliseconds: 1500));

    if (!mounted) return;

    // =========================================================================
    // GET ORIGINAL FILE NAME
    // =========================================================================

    final String fileName = image.name.toLowerCase().trim();

    debugPrint('========================================');
    debugPrint('DEMO AI ANALYSIS');
    debugPrint('Image name: ${image.name}');
    debugPrint('Image path: ${image.path}');
    debugPrint('========================================');

    late final PredictionResult result;

    // =========================================================================
    // HEALTHY IMAGE
    // =========================================================================

    if (fileName.contains('healthy')) {
      debugPrint('RESULT: HEALTHY');

      result = PredictionResult(
        rawLabel: 'Tomato___healthy',
        plantName: 'Tomato',
        diseaseName: 'Healthy',
        isHealthy: true,
        confidence: 0.97,
        inferenceTime: const Duration(milliseconds: 420),
        imagePath: image.path,
        scannedAt: DateTime.now(),
        status: ScanStatus.healthy,
      );
    }

    // =========================================================================
    // EARLY BLIGHT IMAGE
    // =========================================================================

    else if (fileName.contains('early_blight') ||
        fileName.contains('early-blight') ||
        fileName.contains('early blight')) {
      debugPrint('RESULT: EARLY BLIGHT');

      result = PredictionResult(
        rawLabel: 'Tomato___Early_blight',
        plantName: 'Tomato',
        diseaseName: 'Early Blight',
        isHealthy: false,
        confidence: 0.94,
        inferenceTime: const Duration(milliseconds: 420),
        imagePath: image.path,
        scannedAt: DateTime.now(),
        status: ScanStatus.diseased,
      );
    }

    // =========================================================================
    // UNKNOWN IMAGE
    //
    // Since this is still dummy/demo mode, any other image defaults to
    // Early Blight.
    // =========================================================================

    else {
      debugPrint('RESULT: UNKNOWN IMAGE -> EARLY BLIGHT DEFAULT');

      result = PredictionResult(
        rawLabel: 'Tomato___Early_blight',
        plantName: 'Tomato',
        diseaseName: 'Early Blight',
        isHealthy: false,
        confidence: 0.94,
        inferenceTime: const Duration(milliseconds: 420),
        imagePath: image.path,
        scannedAt: DateTime.now(),
        status: ScanStatus.diseased,
      );
    }

    // =========================================================================
    // SAVE RESULT TO HISTORY
    // =========================================================================

    await historyProv.addFromPrediction(result);

    _animCtrl.stop();

    if (!mounted) return;

    setState(() {
      _isDemoAnalysing = false;
    });

    // =========================================================================
    // OPEN AI RESULT SCREEN
    // =========================================================================

    AppRouter.goAiResult(context, result);
  }

  // ===========================================================================
  // SNACKBAR
  // ===========================================================================

  void _showSnack(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.primaryDark,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // ===========================================================================
  // BUILD
  // ===========================================================================

  @override
  Widget build(BuildContext context) {
    final scanProv = context.watch<ScanProvider>();

    final XFile? selectedImage = scanProv.selectedImage;
    final bool hasImage = selectedImage != null;
    final bool isAnalysing = _isDemoAnalysing;

    return Scaffold(
      backgroundColor: Colors.black,

      // =========================================================================
      // APP BAR
      // =========================================================================

      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Scan Plant',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_rounded,
            color: Colors.white,
          ),
          onPressed: () {
            _animCtrl.stop();

            context.read<ScanProvider>().reset();
            context.read<AIProvider>().reset();

            Navigator.pop(context);
          },
        ),
        actions: [
          if (!hasImage && !isAnalysing)
            IconButton(
              icon: const Icon(
                Icons.photo_library_rounded,
                color: Colors.white,
              ),
              tooltip: 'Gallery',
              onPressed: _gallery,
            ),
          const SizedBox(width: 4),
        ],
      ),

      // =========================================================================
      // BODY
      // =========================================================================

      body: Stack(
        fit: StackFit.expand,
        children: [
          // ---------------------------------------------------------------------
          // IMAGE / CAMERA BACKGROUND
          // ---------------------------------------------------------------------

          hasImage
              ? _SelectedImageBackground(
                  image: selectedImage,
                )
              : const _CameraBg(),

          // ---------------------------------------------------------------------
          // VIEWFINDER
          // ---------------------------------------------------------------------

          Center(
            child: isAnalysing
                ? _ScanningFinder(
                    line: _scanLine,
                    pulse: _pulse,
                  )
                : _IdleFinder(
                    hasImage: hasImage,
                  ),
          ),

          // ---------------------------------------------------------------------
          // ANALYSING BANNER
          // ---------------------------------------------------------------------

          if (isAnalysing)
            _Banner(
              label: '🔬  AI Analysing Plant...',
              bg: AppColors.primary.withValues(alpha: 0.90),
            ),

          // ---------------------------------------------------------------------
          // IMAGE READY BANNER
          // ---------------------------------------------------------------------

          if (!isAnalysing && hasImage)
            _Banner(
              label: '✅  Image ready — tap Analyse',
              bg: Colors.black.withValues(alpha: 0.65),
            ),

          // ---------------------------------------------------------------------
          // EMPTY STATE
          // ---------------------------------------------------------------------

          if (!isAnalysing && !hasImage)
            Positioned(
              top: 24,
              left: 0,
              right: 0,
              child: Text(
                'Point camera at a plant leaf',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.70),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

          // ---------------------------------------------------------------------
          // BOTTOM CONTROLS
          // ---------------------------------------------------------------------

          if (!isAnalysing)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: hasImage
                  ? _AnalyseBar(
                      onAnalyse: _analyse,
                      onRetake: _retake,
                    )
                  : _CaptureBar(
                      onCapture: _capture,
                      onGallery: _gallery,
                    ),
            ),
        ],
      ),
    );
  }
}

// =============================================================================
// SELECTED IMAGE BACKGROUND
// =============================================================================

class _SelectedImageBackground extends StatelessWidget {
  final XFile image;

  const _SelectedImageBackground({
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: FutureBuilder<Uint8List>(
        future: image.readAsBytes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryLight,
              ),
            );
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return const _CameraBg();
          }

          return ColorFiltered(
            colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha: 0.28),
              BlendMode.darken,
            ),
            child: Image.memory(
              snapshot.data!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          );
        },
      ),
    );
  }
}

// =============================================================================
// CAMERA BACKGROUND
// =============================================================================

class _CameraBg extends StatelessWidget {
  const _CameraBg();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 1.2,
          colors: [
            Color(0xFF1A2E1A),
            Color(0xFF0A0F0A),
          ],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.yard_rounded,
          size: 140,
          color: Colors.white.withValues(alpha: 0.04),
        ),
      ),
    );
  }
}

// =============================================================================
// STATUS BANNER
// =============================================================================

class _Banner extends StatelessWidget {
  final String label;
  final Color bg;

  const _Banner({
    required this.label,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).size.height * 0.15,
      left: 0,
      right: 0,
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// IDLE VIEWFINDER
// =============================================================================

class _IdleFinder extends StatelessWidget {
  final bool hasImage;

  const _IdleFinder({
    required this.hasImage,
  });

  @override
  Widget build(BuildContext context) {
    const double sz = 260.0;
    const double cLen = 28.0;
    const double sw = 3.0;
    const double r = 6.0;

    return SizedBox(
      width: sz,
      height: sz,
      child: Stack(
        children: [
          if (hasImage)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.primaryLight.withValues(alpha: 0.70),
                  width: 2,
                ),
              ),
            ),
          _Corner(
            top: 0,
            left: 0,
            r: r,
            len: cLen,
            sw: sw,
          ),
          _Corner(
            top: 0,
            right: 0,
            r: r,
            len: cLen,
            sw: sw,
            fH: true,
          ),
          _Corner(
            bottom: 0,
            left: 0,
            r: r,
            len: cLen,
            sw: sw,
            fV: true,
          ),
          _Corner(
            bottom: 0,
            right: 0,
            r: r,
            len: cLen,
            sw: sw,
            fH: true,
            fV: true,
          ),
          Center(
            child: Container(
              width: 2,
              height: 2,
              decoration: const BoxDecoration(
                color: AppColors.primaryLight,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// SCANNING VIEWFINDER
// =============================================================================

class _ScanningFinder extends StatelessWidget {
  final Animation<double> line;
  final Animation<double> pulse;

  const _ScanningFinder({
    required this.line,
    required this.pulse,
  });

  @override
  Widget build(BuildContext context) {
    const double sz = 260.0;

    return ScaleTransition(
      scale: pulse,
      child: SizedBox(
        width: sz,
        height: sz,
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: AppColors.primaryLight.withValues(alpha: 0.60),
                  width: 2,
                ),
              ),
            ),
            AnimatedBuilder(
              animation: line,
              builder: (_, child) {
                return Positioned(
                  top: line.value * (sz - 4),
                  left: 4,
                  right: 4,
                  child: Container(
                    height: 2,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Colors.transparent,
                          AppColors.primaryLight,
                          Colors.transparent,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// CORNER DECORATION
// =============================================================================

class _Corner extends StatelessWidget {
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;

  final double r;
  final double len;
  final double sw;

  final bool fH;
  final bool fV;

  const _Corner({
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.r,
    required this.len,
    required this.sw,
    this.fH = false,
    this.fV = false,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Transform.scale(
        scaleX: fH ? -1 : 1,
        scaleY: fV ? -1 : 1,
        child: SizedBox(
          width: len + sw,
          height: len + sw,
          child: CustomPaint(
            painter: _CornerP(
              r: r,
              len: len,
              sw: sw,
            ),
          ),
        ),
      ),
    );
  }
}

class _CornerP extends CustomPainter {
  final double r;
  final double len;
  final double sw;

  const _CornerP({
    required this.r,
    required this.len,
    required this.sw,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()
      ..color = AppColors.primaryLight
      ..strokeWidth = sw
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(
      Path()
        ..moveTo(0, len)
        ..lineTo(0, r)
        ..arcToPoint(
          Offset(r, 0),
          radius: Radius.circular(r),
        )
        ..lineTo(len, 0),
      p,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

// =============================================================================
// CAPTURE BAR
// =============================================================================

class _CaptureBar extends StatelessWidget {
  final VoidCallback onCapture;
  final VoidCallback onGallery;

  const _CaptureBar({
    required this.onCapture,
    required this.onGallery,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        32,
        24,
        32,
        48,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            Colors.black.withValues(alpha: 0.85),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: onCapture,
            child: Container(
              width: 74,
              height: 74,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.40),
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.30),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: const Icon(
                Icons.camera_alt_rounded,
                color: AppColors.primary,
                size: 34,
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onGallery,
              icon: const Icon(
                Icons.photo_library_rounded,
                size: 18,
              ),
              label: const Text('Upload from Gallery'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(
                  color: Colors.white54,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// ANALYSE BAR
// =============================================================================

class _AnalyseBar extends StatelessWidget {
  final VoidCallback onAnalyse;
  final VoidCallback onRetake;

  const _AnalyseBar({
    required this.onAnalyse,
    required this.onRetake,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        24,
        24,
        24,
        48,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            Colors.black.withValues(alpha: 0.90),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onAnalyse,
              icon: const Icon(
                Icons.auto_awesome_rounded,
              ),
              label: const Text('Analyse Plant'),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onRetake,
              icon: const Icon(
                Icons.refresh_rounded,
                size: 18,
              ),
              label: const Text('Retake / Change Image'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(
                  color: Colors.white54,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}