import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/diagnosis_model.dart';
import '../models/scan_record_model.dart';
import '../utils/app_router.dart';

class DiagnosisScreen extends StatelessWidget {
  final DiagnosisModel diagnosis;
  const DiagnosisScreen({super.key, required this.diagnosis});

  @override
  Widget build(BuildContext context) {
    final d = diagnosis;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('AI Diagnosis Result'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.share_rounded), onPressed: () {}),
          IconButton(
              icon: const Icon(Icons.bookmark_border_rounded),
              onPressed: () {}),
          const SizedBox(width: 4),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ImageBanner(diagnosis: d),
            const SizedBox(height: 20),
            _ConfidenceBanner(confidence: d.confidence),
            const SizedBox(height: 20),
            _StatusCard(diagnosis: d),
            const SizedBox(height: 20),
            _DetectedIssueCard(diagnosis: d),
            const SizedBox(height: 20),
            _SymptomsCard(symptoms: d.symptoms),
            const SizedBox(height: 20),
            _IndicatorsCard(indicators: d.indicators),
            const SizedBox(height: 20),
            _TreatmentCard(steps: d.treatmentSteps),
            const SizedBox(height: 28),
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
                onPressed: () => AppRouter.goScan(context),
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
        ),
      ),
    );
  }
}

// ── Image banner ──────────────────────────────────────────────────────────────

class _ImageBanner extends StatelessWidget {
  final DiagnosisModel diagnosis;
  const _ImageBanner({required this.diagnosis});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF558B2F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.25),
              blurRadius: 16,
              offset: const Offset(0, 6))
        ],
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(Icons.local_florist_rounded,
                size: 80,
                color: Colors.white.withValues(alpha: 0.15)),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.local_florist_rounded,
                    size: 52, color: Colors.white),
                const SizedBox(height: 8),
                Text(diagnosis.imagePlantLabel,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 16)),
                const SizedBox(height: 4),
                Text(diagnosis.imageScanLabel,
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.75),
                        fontSize: 12)),
              ],
            ),
          ),
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.40),
                  borderRadius: BorderRadius.circular(20)),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.auto_awesome_rounded,
                      color: Colors.white, size: 13),
                  SizedBox(width: 4),
                  Text('AI Analysed',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Confidence banner ─────────────────────────────────────────────────────────

class _ConfidenceBanner extends StatelessWidget {
  final double confidence;
  const _ConfidenceBanner({required this.confidence});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
          color: AppColors.primary, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          const Icon(Icons.auto_awesome_rounded,
              color: Colors.white, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('AI Confidence Score',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 13)),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: confidence,
                    minHeight: 6,
                    backgroundColor:
                        Colors.white.withValues(alpha: 0.25),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Text('${(confidence * 100).round()}%',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

// ── Status card ───────────────────────────────────────────────────────────────

class _StatusCard extends StatelessWidget {
  final DiagnosisModel diagnosis;
  const _StatusCard({required this.diagnosis});

  @override
  Widget build(BuildContext context) {
    final statusColor = diagnosis.healthStatus.color;
    final statusBg = diagnosis.healthStatus.bgColor;
    return _InfoCard(
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
                color: statusBg, borderRadius: BorderRadius.circular(16)),
            child: Icon(diagnosis.healthStatus.icon,
                color: statusColor, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(diagnosis.plantName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary)),
                const SizedBox(height: 4),
                Text('Health Status',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: AppColors.textMuted)),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                      color: statusBg,
                      borderRadius: BorderRadius.circular(20)),
                  child: Text(diagnosis.healthLabel,
                      style: TextStyle(
                          color: statusColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Detected issue card ───────────────────────────────────────────────────────

class _DetectedIssueCard extends StatelessWidget {
  final DiagnosisModel diagnosis;
  const _DetectedIssueCard({required this.diagnosis});

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      title: 'Detected Issue',
      titleIcon: Icons.biotech_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.chipDiseased,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: AppColors.diseased.withValues(alpha: 0.20)),
            ),
            child: Row(
              children: [
                const Icon(Icons.coronavirus_rounded,
                    color: AppColors.diseased, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(diagnosis.diseaseName,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.diseased)),
                      const SizedBox(height: 2),
                      Text(diagnosis.diseaseScientific,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.diseased
                                  .withValues(alpha: 0.75))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _KVRow(
              label: 'Severity',
              value: diagnosis.severity,
              valueColor: AppColors.warning),
          const SizedBox(height: 8),
          _KVRow(label: 'Affected Area', value: diagnosis.affectedArea),
          const SizedBox(height: 8),
          _KVRow(label: 'Stage', value: diagnosis.stage),
        ],
      ),
    );
  }
}

// ── Symptoms card ─────────────────────────────────────────────────────────────

class _SymptomsCard extends StatelessWidget {
  final List<String> symptoms;
  const _SymptomsCard({required this.symptoms});

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      title: 'Symptoms Detected',
      titleIcon: Icons.search_rounded,
      child: Column(
        children: symptoms
            .map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.lens_rounded,
                          size: 8, color: AppColors.diseased),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(s,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(height: 1.4)),
                      ),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }
}

// ── Indicators card ───────────────────────────────────────────────────────────

class _IndicatorsCard extends StatelessWidget {
  final List<HealthIndicator> indicators;
  const _IndicatorsCard({required this.indicators});

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      title: 'Plant Health Indicators',
      titleIcon: Icons.monitor_heart_rounded,
      child: Row(
        children: indicators.asMap().entries.map((e) {
          final ind = e.value;
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                  left: e.key == 0 ? 0 : 6,
                  right: e.key == indicators.length - 1 ? 0 : 6),
              child: Container(
                padding: const EdgeInsets.symmetric(
                    vertical: 14, horizontal: 8),
                decoration: BoxDecoration(
                  color: ind.iconColor.withValues(alpha: 0.07),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                      color: ind.iconColor.withValues(alpha: 0.18)),
                ),
                child: Column(
                  children: [
                    Icon(ind.icon, color: ind.iconColor, size: 24),
                    const SizedBox(height: 8),
                    Text(ind.value,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: ind.iconColor)),
                    const SizedBox(height: 4),
                    Text(ind.label,
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(
                                color: AppColors.textMuted, height: 1.3)),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ── Treatment card ────────────────────────────────────────────────────────────

class _TreatmentCard extends StatelessWidget {
  final List<TreatmentStep> steps;
  const _TreatmentCard({required this.steps});

  @override
  Widget build(BuildContext context) {
    return _InfoCard(
      title: 'Recommended Treatment',
      titleIcon: Icons.healing_rounded,
      child: Column(
        children: steps.asMap().entries.map((e) {
          final step = e.value;
          return Padding(
            padding: EdgeInsets.only(
                bottom: e.key < steps.length - 1 ? 14 : 0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 36,
                  height: 36,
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

// ── Shared card wrappers ──────────────────────────────────────────────────────

class _InfoCard extends StatelessWidget {
  final Widget child;
  final String? title;
  final IconData? titleIcon;
  const _InfoCard({required this.child, this.title, this.titleIcon});

  @override
  Widget build(BuildContext context) {
    return Container(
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
}

class _KVRow extends StatelessWidget {
  final String label, value;
  final Color? valueColor;
  const _KVRow({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.textMuted)),
        Text(value,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: valueColor ?? AppColors.textPrimary)),
      ],
    );
  }
}
