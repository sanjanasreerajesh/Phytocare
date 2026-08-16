import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/care_tip_model.dart';
import '../services/dummy_data_service.dart';

class CareScreen extends StatefulWidget {
  const CareScreen({super.key});
  @override
  State<CareScreen> createState() => _CareScreenState();
}

class _CareScreenState extends State<CareScreen> {
  int _selectedIndex = 0;

  PlantCareModel get _current =>
      DummyDataService.plantCareData[_selectedIndex];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Plant Care Tips'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PlantSelector(
              plants: DummyDataService.plantCareData
                  .map((p) => p.plantName)
                  .toList(),
              selected: _selectedIndex,
              onSelect: (i) => setState(() => _selectedIndex = i),
            ),
            const SizedBox(height: 24),
            _SectionTitle(
                title: 'Care Schedule',
                icon: Icons.calendar_month_rounded),
            const SizedBox(height: 14),
            _CareScheduleCard(model: _current),
            const SizedBox(height: 24),
            _SectionTitle(
                title: 'Water Schedule', icon: Icons.water_drop_rounded),
            const SizedBox(height: 14),
            _WaterCard(model: _current),
            const SizedBox(height: 24),
            _SectionTitle(
                title: 'Fertiliser Suggestions',
                icon: Icons.science_rounded),
            const SizedBox(height: 14),
            _FertiliserCard(model: _current),
            const SizedBox(height: 24),
            _SectionTitle(
                title: 'Sunlight Requirement',
                icon: Icons.wb_sunny_rounded),
            const SizedBox(height: 14),
            _SunlightCard(model: _current),
            const SizedBox(height: 24),
            _SectionTitle(
                title: 'Growth Tracking',
                icon: Icons.trending_up_rounded),
            const SizedBox(height: 14),
            _GrowthCard(model: _current),
          ],
        ),
      ),
    );
  }
}

// ── Plant selector chips ──────────────────────────────────────────────────────

class _PlantSelector extends StatelessWidget {
  final List<String> plants;
  final int selected;
  final ValueChanged<int> onSelect;
  const _PlantSelector(
      {required this.plants,
      required this.selected,
      required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: plants.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final isSel = i == selected;
          return GestureDetector(
            onTap: () => onSelect(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: isSel ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: isSel ? AppColors.primary : AppColors.border,
                    width: 1.5),
              ),
              child: Text(
                plants[i],
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isSel ? Colors.white : AppColors.textMuted,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Section title ─────────────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String title;
  final IconData icon;
  const _SectionTitle({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 8),
          Text(title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
        ],
      );
}

// ── Care schedule card ────────────────────────────────────────────────────────

class _CareScheduleCard extends StatelessWidget {
  final PlantCareModel model;
  const _CareScheduleCard({required this.model});

  @override
  Widget build(BuildContext context) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final today = DateTime.now().weekday - 1;

    return _InfoBox(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: days.asMap().entries.map((e) {
              final i = e.key;
              final isToday    = i == today;
              final hasWater   = model.waterDays.contains(i);
              final hasFertil  = model.fertiliserDays.contains(i);
              return Column(
                children: [
                  Text(e.value,
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isToday
                              ? AppColors.primary
                              : AppColors.textMuted)),
                  const SizedBox(height: 8),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isToday
                          ? AppColors.primary
                          : AppColors.surfaceVariant,
                    ),
                    child: Icon(
                      hasWater
                          ? Icons.water_drop_rounded
                          : hasFertil
                              ? Icons.science_rounded
                              : Icons.check_rounded,
                      color: isToday
                          ? Colors.white
                          : hasWater
                              ? AppColors.info
                              : hasFertil
                                  ? AppColors.warning
                                  : AppColors.textMuted,
                      size: 16,
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          const Divider(),
          const SizedBox(height: 10),
          const Row(
            children: [
              _Legend(color: AppColors.info,    icon: Icons.water_drop_rounded, label: 'Water'),
              SizedBox(width: 20),
              _Legend(color: AppColors.warning, icon: Icons.science_rounded,   label: 'Fertilise'),
              SizedBox(width: 20),
              _Legend(color: AppColors.primary, icon: Icons.eco_rounded,       label: 'Today'),
            ],
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String label;
  const _Legend(
      {required this.color, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 4),
          Text(label,
              style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w500)),
        ],
      );
}

// ── Water card ────────────────────────────────────────────────────────────────

class _WaterCard extends StatelessWidget {
  final PlantCareModel model;
  const _WaterCard({required this.model});

  @override
  Widget build(BuildContext context) => _InfoBox(
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: const BoxDecoration(
                      color: Color(0xFFE3F2FD), shape: BoxShape.circle),
                  child: const Icon(Icons.water_drop_rounded,
                      color: Color(0xFF1565C0), size: 26),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Water Requirement',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(model.waterFrequency,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.textMuted)),
                    ],
                  ),
                ),
                Text(model.waterAmount,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1565C0))),
              ],
            ),
            const SizedBox(height: 16),
            _ProgressRow(
                label: 'Soil Moisture',
                value: model.soilMoisture,
                color: const Color(0xFF1565C0)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: const Color(0xFFE3F2FD),
                  borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  const Icon(Icons.info_outline_rounded,
                      size: 16, color: Color(0xFF1565C0)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(model.waterTip,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF1565C0), height: 1.4)),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

// ── Fertiliser card ───────────────────────────────────────────────────────────

class _FertiliserCard extends StatelessWidget {
  final PlantCareModel model;
  const _FertiliserCard({required this.model});

  @override
  Widget build(BuildContext context) => _InfoBox(
        child: Column(
          children: model.fertilisers
              .map((f) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle, color: f.color)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(f.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(fontWeight: FontWeight.w700)),
                              Text(f.detail,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(height: 1.4)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ))
              .toList(),
        ),
      );
}

// ── Sunlight card ─────────────────────────────────────────────────────────────

class _SunlightCard extends StatelessWidget {
  final PlantCareModel model;
  const _SunlightCard({required this.model});

  @override
  Widget build(BuildContext context) => _InfoBox(
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: const BoxDecoration(
                      color: Color(0xFFFFF9C4), shape: BoxShape.circle),
                  child: const Icon(Icons.wb_sunny_rounded,
                      color: Color(0xFFF9A825), size: 26),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(model.sunlightLabel,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      Text(model.sunlightDetail,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.textMuted)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _ProgressRow(
                label: "Today's Sunlight",
                value: model.sunlightProgress,
                color: const Color(0xFFF9A825)),
          ],
        ),
      );
}

// ── Growth card ───────────────────────────────────────────────────────────────

class _GrowthCard extends StatelessWidget {
  final PlantCareModel model;
  const _GrowthCard({required this.model});

  @override
  Widget build(BuildContext context) {
    final heights = model.growthHeights;
    final months  = model.growthMonths;
    final maxH    = heights.reduce((a, b) => a > b ? a : b);
    final current = '${heights.last.round()} cm';

    return _InfoBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Height Growth',
                  style: Theme.of(context)
                      .textTheme
                      .labelLarge
                      ?.copyWith(fontWeight: FontWeight.w700)),
              Text('$current current',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 100,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(heights.length, (i) {
                final frac = heights[i] / maxH;
                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 28,
                      height: 80 * frac,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary.withValues(alpha: 0.6),
                            AppColors.primary,
                          ],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(8)),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(months[i],
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(color: AppColors.textMuted)),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 12),
          _ProgressRow(
              label: 'Growth Rate (this month)',
              value: 0.85,
              color: AppColors.primary),
        ],
      ),
    );
  }
}

// ── Shared helpers ────────────────────────────────────────────────────────────

class _InfoBox extends StatelessWidget {
  final Widget child;
  const _InfoBox({required this.child});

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
        child: child,
      );
}

class _ProgressRow extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  const _ProgressRow(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.textMuted)),
              Text('${(value * 100).round()}%',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700, color: color)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 8,
              backgroundColor: AppColors.surfaceVariant,
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      );
}
