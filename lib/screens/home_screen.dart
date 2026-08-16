import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/scan_record_model.dart'; // provides ScanStatusX extension
import '../providers/plant_provider.dart';
import '../providers/scan_history_provider.dart';
import '../services/dummy_data_service.dart';
import '../theme/app_theme.dart';
import '../utils/app_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── Collapsing App Bar ────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 180,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.primary,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,
              background: _HeaderBanner(),
            ),
            title: Row(
              children: [
                const Icon(Icons.eco_rounded, color: Colors.white, size: 22),
                const SizedBox(width: 8),
                Text('PhytoCare',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8)),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_none_rounded,
                    color: Colors.white),
                onPressed: () {},
                tooltip: 'Notifications',
              ),
              const SizedBox(width: 4),
            ],
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const _HealthSummaryCard(),
                const SizedBox(height: 28),

                // ── Scan Plant button ──────────────────────────────────
                _ScanButton(onTap: () => AppRouter.goScan(context)),
                const SizedBox(height: 28),

                // ── Quick Actions ──────────────────────────────────────
                _SectionHeader(title: 'Quick Actions', actionLabel: ''),
                const SizedBox(height: 14),
                _QuickActionsGrid(),
                const SizedBox(height: 28),

                // ── Today's Reminder ───────────────────────────────────
                _SectionHeader(
                  title: "Today's Reminder",
                  actionLabel: 'View All',
                  onAction: () => AppRouter.goCare(context),
                ),
                const SizedBox(height: 12),
                _ReminderCard(),
                const SizedBox(height: 28),

                // ── Recent Scans (live from Hive) ──────────────────────
                _SectionHeader(
                  title: 'Recent Scans',
                  actionLabel: 'See All',
                  onAction: () => AppRouter.goHistory(context),
                ),
                const SizedBox(height: 12),
                _RecentScansSection(),
                const SizedBox(height: 28),

                // ── Tip of the Day ─────────────────────────────────────
                const _TipCard(),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Header banner ─────────────────────────────────────────────────────────────

class _HeaderBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final h = DateTime.now().hour;
    final greeting = h < 12
        ? 'Good Morning!'
        : h < 17
            ? 'Good Afternoon!'
            : 'Good Evening!';
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF43A047)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 56, 20, 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(greeting,
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.80),
                        fontSize: 14,
                        fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                const Text('Welcome to PhytoCare',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2)),
                const SizedBox(height: 6),
                Text('Keep your plants healthy with AI.',
                    style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.75),
                        fontSize: 13)),
              ],
            ),
          ),
          Container(
            width: 68, height: 68,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.15),
              border: Border.all(
                  color: Colors.white.withValues(alpha: 0.30), width: 1.5),
            ),
            child: const Icon(Icons.eco_rounded, size: 38, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

// ── Health summary card ───────────────────────────────────────────────────────

class _HealthSummaryCard extends StatelessWidget {
  const _HealthSummaryCard();

  @override
  Widget build(BuildContext context) {
    final plantProv = context.watch<PlantProvider>();
    final total     = plantProv.totalCount;
    final healthy   = plantProv.healthyCount;
    final atRisk    = plantProv.atRiskCount;
    final diseased  = plantProv.diseasedCount;
    final pct       = total == 0 ? 0.0 : healthy / total;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 16,
              offset: const Offset(0, 4))
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36, height: 36,
                decoration: const BoxDecoration(
                    color: AppColors.chipHealthy, shape: BoxShape.circle),
                child: const Icon(Icons.favorite_rounded,
                    color: AppColors.healthy, size: 20),
              ),
              const SizedBox(width: 12),
              Text('Plant Health Summary',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700)),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                    color: AppColors.chipHealthy,
                    borderRadius: BorderRadius.circular(20)),
                child: const Text('Good',
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.healthy)),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _Stat(value: '$total',   label: 'Plants'),
              _Stat(value: '$healthy', label: 'Healthy',  color: AppColors.healthy),
              _Stat(value: '$atRisk',  label: 'At Risk',  color: AppColors.warning),
              _Stat(value: '$diseased',label: 'Diseased', color: AppColors.diseased),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Overall Health',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.textMuted)),
              Text('${(pct * 100).round()}%',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.primary, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 8,
              backgroundColor: AppColors.surfaceVariant,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String value, label;
  final Color color;
  const _Stat(
      {required this.value,
      required this.label,
      this.color = AppColors.textPrimary});

  @override
  Widget build(BuildContext context) => Expanded(
        child: Column(
          children: [
            Text(value,
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: color)),
            const SizedBox(height: 2),
            Text(label,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: AppColors.textMuted)),
          ],
        ),
      );
}

// ── Large Scan button ─────────────────────────────────────────────────────────

class _ScanButton extends StatelessWidget {
  final VoidCallback onTap;
  const _ScanButton({required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
        borderRadius: BorderRadius.circular(22),
        elevation: 4,
        shadowColor: AppColors.primary.withValues(alpha: 0.30),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          child: Container(
            height: 130,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF43A047)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                const SizedBox(width: 28),
                Container(
                  width: 64, height: 64,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withValues(alpha: 0.18)),
                  child: const Icon(Icons.camera_alt_rounded,
                      size: 34, color: Colors.white),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Scan Plant',
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 0.3)),
                      const SizedBox(height: 6),
                      Text('Detect disease & get instant AI diagnosis',
                          style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withValues(alpha: 0.80),
                              height: 1.4)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_rounded,
                    color: Colors.white54, size: 16),
                const SizedBox(width: 20),
              ],
            ),
          ),
        ),
      );
}

// ── Quick actions grid ────────────────────────────────────────────────────────

class _QuickActionsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final actions = [
      _QA(icon: Icons.yard_rounded,               label: 'My Plants',        color: AppColors.primary,             onTap: () => AppRouter.goPlants(context)),
      _QA(icon: Icons.history_rounded,             label: 'Disease\nHistory', color: AppColors.accent,              onTap: () => AppRouter.goHistory(context)),
      _QA(icon: Icons.tips_and_updates_rounded,    label: 'Plant Care\nTips', color: const Color(0xFF558B2F),       onTap: () => AppRouter.goCare(context)),
      _QA(icon: Icons.chat_bubble_outline_rounded, label: 'AI Chat',          color: const Color(0xFF6A1B9A),       onTap: () => AppRouter.goChat(context)),
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: actions.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.82,
      ),
      itemBuilder: (ctx, i) {
        final a = actions[i];
        return Material(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(18),
          elevation: 2,
          shadowColor: a.color.withValues(alpha: 0.12),
          child: InkWell(
            onTap: a.onTap,
            borderRadius: BorderRadius.circular(18),
            splashColor: a.color.withValues(alpha: 0.10),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                        color: a.color.withValues(alpha: 0.10),
                        shape: BoxShape.circle),
                    child: Icon(a.icon, color: a.color, size: 24),
                  ),
                  const SizedBox(height: 8),
                  Text(a.label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                          height: 1.3)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _QA {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _QA(
      {required this.icon,
      required this.label,
      required this.color,
      required this.onTap});
}

// ── Section header ────────────────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  final String title, actionLabel;
  final VoidCallback? onAction;
  const _SectionHeader(
      {required this.title, required this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700)),
          if (actionLabel.isNotEmpty)
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(actionLabel,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600)),
            ),
        ],
      );
}

// ── Reminder card ─────────────────────────────────────────────────────────────

class _ReminderCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final reminders = DummyDataService.reminders;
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
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 4),
        itemCount: reminders.length,
        separatorBuilder: (_, _) =>
            const Divider(height: 1, indent: 56),
        itemBuilder: (_, i) {
          final r = reminders[i];
          return ListTile(
            leading: Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                  color: r.color.withValues(alpha: 0.12),
                  shape: BoxShape.circle),
              child: Icon(r.icon, color: r.color, size: 18),
            ),
            title: Text(r.text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500)),
            trailing: const Icon(Icons.chevron_right_rounded,
                color: Colors.grey),
            dense: true,
            onTap: () => AppRouter.goCare(context),
          );
        },
      ),
    );
  }
}

// ── Recent scan row ───────────────────────────────────────────────────────────

class _RecentScanRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor, iconBg, statusColor;
  final String plant, result, date, statusLabel;
  final VoidCallback onTap;

  const _RecentScanRow({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.plant,
    required this.result,
    required this.date,
    required this.statusLabel,
    required this.statusColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        elevation: 1,
        shadowColor: Colors.black.withValues(alpha: 0.06),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 50, height: 50,
                  decoration: BoxDecoration(
                      color: iconBg,
                      borderRadius: BorderRadius.circular(14)),
                  child: Icon(icon, color: iconColor, size: 26),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(plant,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 3),
                      Text(result,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall),
                      const SizedBox(height: 4),
                      Text(date,
                          style: Theme.of(context).textTheme.labelSmall),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(20)),
                  child: Text(statusLabel,
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: statusColor)),
                ),
              ],
            ),
          ),
        ),
      );
}

// ── Recent scans section (live from ScanHistoryProvider) ─────────────────────

class _RecentScansSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final models = context.watch<ScanHistoryProvider>().recentModels(2);
    if (models.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2))
          ],
        ),
        child: Center(
          child: Text('No scans yet — tap Scan Plant to start!',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.textMuted)),
        ),
      );
    }
    return Column(
      children: models.map((r) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: _RecentScanRow(
          icon: r.plantIcon,
          iconColor: r.status.color,
          iconBg: r.status.bgColor,
          plant: r.plantName,
          result: r.issueSummary,
          date: r.date,
          statusLabel: r.status.label,
          statusColor: r.status.color,
          onTap: () {
            if (r.diagnosisId != null &&
                DummyDataService.diagnoses.containsKey(r.diagnosisId)) {
              AppRouter.goDiagnosis(
                  context, DummyDataService.diagnoses[r.diagnosisId]!);
            }
          },
        ),
      )).toList(),
    );
  }
}

// ── Tip of the Day ────────────────────────────────────────────────────────────

class _TipCard extends StatelessWidget {
  const _TipCard();

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF9FBE7),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2))
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 46, height: 46,
              decoration: BoxDecoration(
                  color: const Color(0xFFFFEE58).withValues(alpha: 0.35),
                  shape: BoxShape.circle),
              child: const Icon(Icons.tips_and_updates_rounded,
                  color: Color(0xFFF9A825), size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tip of the Day',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(
                    'Water your plants early in the morning to reduce '
                    'evaporation and prevent fungal growth on leaves.',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(
                            color: AppColors.textSecondary, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}
