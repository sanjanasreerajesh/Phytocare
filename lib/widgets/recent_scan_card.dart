import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Status of a plant scan result.
enum ScanStatus { healthy, diseased, warning }

/// Card displaying a single past plant scan with status chip.
class RecentScanCard extends StatelessWidget {
  final String plantName;
  final String scanDate;
  final String result;
  final ScanStatus status;
  final IconData plantIcon;

  const RecentScanCard({
    super.key,
    required this.plantName,
    required this.scanDate,
    required this.result,
    required this.status,
    this.plantIcon = Icons.local_florist_rounded,
  });

  Color get _statusColor => switch (status) {
        ScanStatus.healthy  => AppColors.healthy,
        ScanStatus.diseased => AppColors.diseased,
        ScanStatus.warning  => AppColors.warning,
      };

  String get _statusLabel => switch (status) {
        ScanStatus.healthy  => 'Healthy',
        ScanStatus.diseased => 'Diseased',
        ScanStatus.warning  => 'Needs Care',
      };

  IconData get _statusIcon => switch (status) {
        ScanStatus.healthy  => Icons.check_circle_rounded,
        ScanStatus.diseased => Icons.cancel_rounded,
        ScanStatus.warning  => Icons.warning_amber_rounded,
      };

  Color get _iconBg => switch (status) {
        ScanStatus.healthy  => AppColors.chipHealthy,
        ScanStatus.diseased => AppColors.chipDiseased,
        ScanStatus.warning  => AppColors.chipWarning,
      };

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.divider,
              width: 1.0,
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Plant icon badge
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: _iconBg,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(plantIcon, color: _statusColor, size: 28),
              ),
              const SizedBox(width: 14),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plantName,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      result,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      scanDate,
                      style: textTheme.labelSmall,
                    ),
                  ],
                ),
              ),

              // Status chip
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _statusColor.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(_statusIcon, color: _statusColor, size: 13),
                    const SizedBox(width: 4),
                    Text(
                      _statusLabel,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _statusColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
