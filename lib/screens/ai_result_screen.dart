import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/prediction_model.dart';
import '../models/scan_record_model.dart';
import '../providers/ai_provider.dart';
import '../providers/scan_provider.dart';
import '../theme/app_theme.dart';
import '../utils/app_router.dart';

/// Displays the full AI prediction result for a single scan.
/// Receives [PredictionResult] via route arguments.
class AIResultScreen extends StatelessWidget {
  final PredictionResult result;
  const AIResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('AI Diagnosis Result'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded),
            onPressed: () {},
            tooltip: 'Share',
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Scanned image ─────────────────────────────────────────
            _ScannedImageCard(result: result),
            const SizedBox(height: 20),

            // ── Low-confidence warning ────────────────────────────────
            if (result.isLowConfidence) ...[
              _LowConfidenceWarning(confidence: result.confidence),
              const SizedBox(height: 20),
            ],

            // ── Confidence banner ─────────────────────────────────────
            _ConfidenceBanner(result: result),
            const SizedBox(height: 20),

            // ── Core result card ──────────────────────────────────────
            _ResultCard(result: result),
            const SizedBox(height: 20),

            // ── Performance card ──────────────────────────────────────
            _PerformanceCard(result: result),
            const SizedBox(height: 20),

            // ── Treatment recommendations ─────────────────────────────
            if (!result.isHealthy) ...[
              _TreatmentCard(result: result),
              const SizedBox(height: 20),
            ],

            // ── Actions ───────────────────────────────────────────────
            _ActionButtons(result: result),
          ],
        ),
      ),
    );
  }
}

// ── Scanned image card ────────────────────────────────────────────────────────

class _ScannedImageCard extends StatelessWidget {
  final PredictionResult result;
  const _ScannedImageCard({required this.result});

  @override
  Widget build(BuildContext context) {
    final imageFile = File(result.imagePath);
    final exists    = !kIsWeb && imageFile.existsSync();

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: 220,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Image or gradient placeholder
            exists
                ? Image.file(imageFile, fit: BoxFit.cover)
                : Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF1B5E20), Color(0xFF558B2F)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Center(
                      child: Icon(Icons.local_florist_rounded,
                          size: 72,
                          color: Colors.white.withValues(alpha: 0.40)),
                    ),
                  ),
            // Dark scrim at bottom for legibility
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.65),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            result.plantName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            result.isHealthy
                                ? 'Healthy Plant'
                                : result.diseaseName,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.80),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: result.status.color.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(result.status.icon,
                              color: Colors.white, size: 13),
                          const SizedBox(width: 4),
                          Text(
                            result.status.label,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // AI badge
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_awesome_rounded,
                        color: Colors.white, size: 13),
                    SizedBox(width: 4),
                    Text(
                      'TFLite AI',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Low-confidence warning ────────────────────────────────────────────────────

class _LowConfidenceWarning extends StatelessWidget {
  final double confidence;
  const _LowConfidenceWarning({required this.confidence});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8E1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.orange.shade300, width: 1.2),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.warning_amber_rounded,
                color: Colors.orange.shade700, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Low Confidence — ${(confidence * 100).toStringAsFixed(1)}%',
                    style: TextStyle(
                      color: Colors.orange.shade800,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Prediction confidence is low. Please capture another image with better lighting and a clearer view of the affected leaf.',
                    style: TextStyle(
                      color: Colors.orange.shade700,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

// ── Confidence banner ─────────────────────────────────────────────────────────

class _ConfidenceBanner extends StatelessWidget {
  final PredictionResult result;
  const _ConfidenceBanner({required this.result});

  @override
  Widget build(BuildContext context) {
    final color = result.isLowConfidence
        ? Colors.orange.shade700
        : AppColors.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.auto_awesome_rounded,
              color: Colors.white, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'AI Confidence Score',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13),
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: result.confidence,
                    minHeight: 6,
                    backgroundColor: Colors.white.withValues(alpha: 0.25),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text(
            result.confidenceLabel,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

// ── Core result card ──────────────────────────────────────────────────────────

class _ResultCard extends StatelessWidget {
  final PredictionResult result;
  const _ResultCard({required this.result});

  @override
  Widget build(BuildContext context) {
    final sc  = result.status.color;
    final scB = result.status.bgColor;

    return _InfoCard(
      title: 'Detection Result',
      titleIcon: Icons.biotech_rounded,
      child: Column(
        children: [
          // Plant + status row
          Row(
            children: [
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(
                    color: scB, borderRadius: BorderRadius.circular(16)),
                child: Icon(result.status.icon, color: sc, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(result.plantName,
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text('Detected Disease',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: AppColors.textMuted)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                          color: scB,
                          borderRadius: BorderRadius.circular(20)),
                      child: Text(
                        result.isHealthy ? 'Healthy' : result.diseaseName,
                        style: TextStyle(
                            color: sc,
                            fontSize: 12,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 12),
          _KV(label: 'Plant Name',   value: result.plantName),
          const SizedBox(height: 8),
          _KV(
            label: 'AI Status',
            value: result.isHealthy ? 'Healthy' : 'Disease Detected',
            valueColor: sc,
          ),
          const SizedBox(height: 8),
          _KV(label: 'Disease',    value: result.diseaseName),
          const SizedBox(height: 8),
          _KV(
            label: 'Confidence',
            value: result.confidenceLabel,
            valueColor: result.isLowConfidence
                ? Colors.orange.shade700
                : AppColors.primary,
          ),
          const SizedBox(height: 8),
          _KV(
            label: 'Raw Label',
            value: result.rawLabel,
          ),
        ],
      ),
    );
  }
}

// ── Performance card ──────────────────────────────────────────────────────────

class _PerformanceCard extends StatelessWidget {
  final PredictionResult result;
  const _PerformanceCard({required this.result});

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      title: 'Performance',
      titleIcon: Icons.speed_rounded,
      child: Row(
        children: [
          Expanded(
            child: _MetricTile(
              icon: Icons.timer_outlined,
              iconColor: AppColors.accent,
              label: 'Detection Time',
              value: result.inferenceTimeLabel,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _MetricTile(
              icon: Icons.memory_rounded,
              iconColor: AppColors.primary,
              label: 'Processing',
              value: 'On-device',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _MetricTile(
              icon: Icons.wifi_off_rounded,
              iconColor: const Color(0xFF558B2F),
              label: 'Mode',
              value: 'Offline',
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final IconData icon;
  final Color    iconColor;
  final String   label, value;
  const _MetricTile({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) => Container(
        padding:
            const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: iconColor.withValues(alpha: 0.18)),
        ),
        child: Column(
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(height: 8),
            Text(value,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: iconColor)),
            const SizedBox(height: 4),
            Text(label,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: AppColors.textMuted, height: 1.3)),
          ],
        ),
      );
}

// ── Treatment recommendations ─────────────────────────────────────────────────

class _TreatmentCard extends StatelessWidget {
  final PredictionResult result;
  const _TreatmentCard({required this.result});

  static const Map<String, List<_Step>> _treatments = {
    'Early Blight': [
      _Step(Icons.content_cut_rounded,  Color(0xFFC62828), 'Remove Infected Leaves',    'Cut off all visibly infected leaves to stop fungal spread.'),
      _Step(Icons.sanitizer_rounded,    Color(0xFF00897B), 'Apply Organic Fungicide',    'Spray neem oil or copper-based fungicide every 7–10 days.'),
      _Step(Icons.air_rounded,          Color(0xFF2E7D32), 'Improve Air Circulation',    'Space plants apart; prune dense inner branches.'),
      _Step(Icons.water_drop_rounded,   Color(0xFF1565C0), 'Adjust Watering',            'Water at the base only; avoid wetting leaves.'),
    ],
    'Late Blight': [
      _Step(Icons.content_cut_rounded,  Color(0xFFC62828), 'Remove All Infected Parts',  'Immediately remove and dispose of infected leaves and stems.'),
      _Step(Icons.sanitizer_rounded,    Color(0xFF00897B), 'Apply Copper Fungicide',     'Use copper hydroxide spray every 5–7 days in wet conditions.'),
      _Step(Icons.water_drop_rounded,   Color(0xFF1565C0), 'Reduce Humidity',            'Avoid overhead irrigation; water early morning.'),
    ],
    'Bacterial Spot': [
      _Step(Icons.sanitizer_rounded,    Color(0xFF00897B), 'Copper-Based Bactericide',   'Apply every 7 days, especially after rain.'),
      _Step(Icons.content_cut_rounded,  Color(0xFFC62828), 'Remove Affected Tissue',     'Prune all visibly spotted leaves and stems.'),
      _Step(Icons.science_rounded,      Color(0xFF558B2F), 'Avoid Nitrogen Excess',      'Reduce nitrogen fertiliser to limit susceptibility.'),
    ],
    'Nitrogen Deficiency': [
      _Step(Icons.science_rounded,      Color(0xFF00897B), 'Apply Nitrogen Fertiliser',  'Use urea or ammonium nitrate every 14 days.'),
      _Step(Icons.water_drop_rounded,   Color(0xFF1565C0), 'Consistent Watering',        'Steady moisture improves nutrient uptake.'),
      _Step(Icons.eco_rounded,          Color(0xFF2E7D32), 'Add Compost',                'Enrich soil with organic compost to boost nitrogen.'),
    ],
    'Powdery Mildew': [
      _Step(Icons.sanitizer_rounded,    Color(0xFF00897B), 'Apply Sulphur Spray',        'Spray sulphur-based fungicide every 7 days.'),
      _Step(Icons.air_rounded,          Color(0xFF2E7D32), 'Improve Airflow',            'Prune crowded branches and space plants adequately.'),
      _Step(Icons.wb_sunny_rounded,     Color(0xFFF9A825), 'Increase Sun Exposure',      'Powdery mildew thrives in shade; improve light access.'),
    ],
  };

  List<_Step> get _steps {
    for (final key in _treatments.keys) {
      if (result.diseaseName.toLowerCase().contains(key.toLowerCase())) {
        return _treatments[key]!;
      }
    }
    // Generic fallback
    return const [
      _Step(Icons.content_cut_rounded,  Color(0xFFC62828), 'Remove Infected Parts',     'Prune affected leaves and stems immediately.'),
      _Step(Icons.sanitizer_rounded,    Color(0xFF00897B), 'Apply Appropriate Treatment','Use a suitable fungicide or pesticide for the detected condition.'),
      _Step(Icons.eco_rounded,          Color(0xFF2E7D32), 'Monitor Recovery',           'Check the plant daily and reapply treatment as needed.'),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      title: 'Recommended Treatment',
      titleIcon: Icons.healing_rounded,
      child: Column(
        children: _steps.asMap().entries.map((e) {
          final step = e.value;
          final isLast = e.key == _steps.length - 1;
          return Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(
                      color: step.color.withValues(alpha: 0.10),
                      shape: BoxShape.circle),
                  child: Icon(step.icon, color: step.color, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(step.title,
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 3),
                      Text(step.detail,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(height: 1.4)),
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _Step {
  final IconData icon;
  final Color color;
  final String title, detail;
  const _Step(this.icon, this.color, this.title, this.detail);
}

// ── Action buttons ────────────────────────────────────────────────────────────

class _ActionButtons extends StatelessWidget {
  final PredictionResult result;
  const _ActionButtons({required this.result});

  @override
  Widget build(BuildContext context) => Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => AppRouter.goCare(context),
              icon: const Icon(Icons.eco_rounded),
              label: const Text('View Care Recommendations'),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                context.read<ScanProvider>().reset();
                context.read<AIProvider>().reset();
                AppRouter.goScan(context);
              },
              icon: const Icon(Icons.camera_alt_rounded),
              label: const Text('Scan Another Plant'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
        ],
      );
}

// ── Shared helpers ────────────────────────────────────────────────────────────

class _InfoCard extends StatelessWidget {
  final String? title;
  final IconData? titleIcon;
  final Widget child;
  const _InfoCard({required this.child, this.title, this.titleIcon});

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 12,
                offset: const Offset(0, 3))
          ],
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null) ...[
              Row(
                children: [
                  if (titleIcon != null) ...[
                    Icon(titleIcon, color: AppColors.primary, size: 18),
                    const SizedBox(width: 8),
                  ],
                  Text(title!,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 14),
              const Divider(height: 1),
              const SizedBox(height: 14),
            ],
            child,
          ],
        ),
      );
}

class _KV extends StatelessWidget {
  final String label, value;
  final Color? valueColor;
  const _KV({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.textMuted)),
          Flexible(
            child: Text(value,
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: valueColor ?? AppColors.textPrimary)),
          ),
        ],
      );
}
