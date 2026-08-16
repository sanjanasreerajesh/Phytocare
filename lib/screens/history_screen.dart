import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/scan_record_model.dart';
import '../models/stored_scan_record.dart';
import '../providers/scan_history_provider.dart';
import '../services/dummy_data_service.dart';
import '../theme/app_theme.dart';
import '../utils/app_router.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ScanHistoryProvider>(
      builder: (context, histProv, _) {
        final records = histProv.records;

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            title: const Text('Disease History'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_rounded),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.delete_sweep_rounded),
                tooltip: 'Clear history',
                onPressed: records.isEmpty
                    ? null
                    : () => _confirmClear(context, histProv),
              ),
              const SizedBox(width: 4),
            ],
          ),
          body: Column(
            children: [
              // ── Summary strip ──────────────────────────────────────────
              Container(
                color: AppColors.primary,
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                child: Row(
                  children: [
                    _Chip(
                      label: 'Total Scans',
                      value: '${histProv.totalCount}',
                      icon: Icons.qr_code_scanner_rounded,
                    ),
                    const SizedBox(width: 10),
                    _Chip(
                      label: 'Healthy',
                      value: '${histProv.healthyCount}',
                      icon: Icons.check_circle_outline_rounded,
                    ),
                    const SizedBox(width: 10),
                    _Chip(
                      label: 'Issues',
                      value: '${histProv.issueCount}',
                      icon: Icons.warning_amber_rounded,
                    ),
                  ],
                ),
              ),

              // ── Timeline ───────────────────────────────────────────────
              Expanded(
                child: records.isEmpty
                    ? _EmptyState()
                    : ListView.builder(
                        padding:
                            const EdgeInsets.fromLTRB(20, 20, 20, 32),
                        itemCount: records.length,
                        itemBuilder: (ctx, i) => _TimelineItem(
                          stored: records[i],
                          isLast: i == records.length - 1,
                          onTap: () => _openDetail(ctx, records[i]),
                          onDelete: () =>
                              histProv.deleteScan(records[i].id),
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openDetail(BuildContext ctx, StoredScanRecord r) {
    // If record has a diagnosisId we can show the static diagnosis page
    if (r.diagnosisId != null &&
        DummyDataService.diagnoses.containsKey(r.diagnosisId)) {
      AppRouter.goDiagnosis(
          ctx, DummyDataService.diagnoses[r.diagnosisId]!);
    } else {
      // Show a lightweight detail bottom-sheet for AI-generated records
      _showDetailSheet(ctx, r);
    }
  }

  void _showDetailSheet(BuildContext ctx, StoredScanRecord r) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => _DetailSheet(record: r),
    );
  }

  void _confirmClear(
      BuildContext ctx, ScanHistoryProvider histProv) {
    showDialog<void>(
      context: ctx,
      builder: (_) => AlertDialog(
        title: const Text('Clear History'),
        content: const Text(
            'This will permanently delete all scan records. Continue?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(
                foregroundColor: AppColors.diseased),
            onPressed: () {
              histProv.clearAll();
              Navigator.pop(ctx);
            },
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }
}

// ── Empty state ───────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.history_rounded,
                size: 72,
                color: AppColors.textMuted.withValues(alpha: 0.40)),
            const SizedBox(height: 16),
            Text('No scans yet',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: AppColors.textMuted)),
            const SizedBox(height: 8),
            Text('Scan a plant to start building your history.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.textMuted)),
          ],
        ),
      );
}

// ── Summary chip ──────────────────────────────────────────────────────────────

class _Chip extends StatelessWidget {
  final String label, value;
  final IconData icon;
  const _Chip(
      {required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: Colors.white.withValues(alpha: 0.25), width: 1),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(height: 4),
              Text(value,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800)),
              Text(label,
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.75),
                      fontSize: 10,
                      fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      );
}

// ── Timeline item ─────────────────────────────────────────────────────────────

class _TimelineItem extends StatelessWidget {
  final StoredScanRecord stored;
  final bool isLast;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _TimelineItem({
    required this.stored,
    required this.isLast,
    required this.onTap,
    required this.onDelete,
  });

  ScanStatus get _status =>
      ScanStatusIndex.fromIdx(stored.statusIndex);

  @override
  Widget build(BuildContext context) {
    final sc = _status.color;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Spine ────────────────────────────────────────────────────
          SizedBox(
            width: 32,
            child: Column(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  margin: const EdgeInsets.only(top: 16),
                  decoration: BoxDecoration(
                    color: sc,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                          color: sc.withValues(alpha: 0.35), blurRadius: 6)
                    ],
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                          color: AppColors.border,
                          borderRadius: BorderRadius.circular(2)),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          // ── Card ──────────────────────────────────────────────────────
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Material(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                elevation: 1,
                shadowColor: Colors.black.withValues(alpha: 0.06),
                child: InkWell(
                  onTap: onTap,
                  onLongPress: onDelete,
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        // Thumbnail or icon
                        _Thumbnail(stored: stored, statusColor: sc),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(stored.plantName,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleSmall
                                            ?.copyWith(
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.textPrimary)),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                        color: sc.withValues(alpha: 0.10),
                                        borderRadius:
                                            BorderRadius.circular(16)),
                                    child: Text(_status.label,
                                        style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w700,
                                            color: sc)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(stored.issueSummary,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(height: 1.3)),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Icon(Icons.access_time_rounded,
                                      size: 11, color: AppColors.textMuted),
                                  const SizedBox(width: 4),
                                  Text(
                                    ScanHistoryProvider.formatDateStatic(
                                        DateTime.tryParse(stored.dateIso) ??
                                            DateTime.now()),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelSmall,
                                  ),
                                  const Spacer(),
                                  Icon(Icons.auto_awesome_rounded,
                                      size: 11, color: AppColors.primary),
                                  const SizedBox(width: 3),
                                  Text(stored.confidence,
                                      style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primary)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_right_rounded,
                            color: Colors.grey, size: 18),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Image thumbnail ───────────────────────────────────────────────────────────

class _Thumbnail extends StatelessWidget {
  final StoredScanRecord stored;
  final Color statusColor;
  const _Thumbnail({required this.stored, required this.statusColor});

  @override
  Widget build(BuildContext context) {
    final path = stored.imagePath;
    // File I/O is not available on web; fall back to icon thumbnail there.
    final hasFile = !kIsWeb && path != null && File(path).existsSync();

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 50,
        height: 50,
        child: hasFile
            ? Image.file(File(path), fit: BoxFit.cover)
            : Container(
                color: statusColor.withValues(alpha: 0.10),
                child: Icon(
                  // ignore: non_const_argument_for_const_parameter
                  IconData(stored.iconCodePoint, fontFamily: 'MaterialIcons'),
                  color: statusColor,
                  size: 26,
                ),
              ),
      ),
    );
  }
}

// ── Detail bottom-sheet (for AI-generated records without diagnosisId) ─────────

class _DetailSheet extends StatelessWidget {
  final StoredScanRecord record;
  const _DetailSheet({required this.record});

  ScanStatus get _status => ScanStatusIndex.fromIdx(record.statusIndex);

  @override
  Widget build(BuildContext context) {
    final sc     = _status.color;
    final path   = record.imagePath;
    final hasImg = !kIsWeb && path != null && File(path).existsSync();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40, height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(4)),
            ),
          ),
          // Image
          if (hasImg) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(File(path),
                  height: 180, width: double.infinity, fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
          ],
          Text(record.plantName,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
                color: sc.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(20)),
            child: Text(_status.label,
                style: TextStyle(
                    color: sc,
                    fontSize: 13,
                    fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 12),
          Text(record.issueSummary,
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 12),
          _Row(label: 'Confidence', value: record.confidence),
          _Row(
            label: 'Date',
            value: ScanHistoryProvider.formatDateStatic(
                DateTime.tryParse(record.dateIso) ?? DateTime.now()),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label, value;
  const _Row({required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.textMuted)),
            Text(value,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(fontWeight: FontWeight.w700)),
          ],
        ),
      );
}
