import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/plant_model.dart';
import '../services/dummy_data_service.dart';

class PlantsScreen extends StatefulWidget {
  const PlantsScreen({super.key});
  @override
  State<PlantsScreen> createState() => _PlantsScreenState();
}

class _PlantsScreenState extends State<PlantsScreen> {
  late final List<PlantModel> _plants;

  @override
  void initState() {
    super.initState();
    // Copy so we can mutate (add) locally without touching service list
    _plants = List<PlantModel>.from(DummyDataService.plants);
  }

  @override
  Widget build(BuildContext context) {
    final total    = _plants.length;
    final healthy  = _plants.where((p) => p.health == PlantHealth.healthy).length;
    final atRisk   = total - healthy;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Plants'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.search_rounded), onPressed: () {}),
          IconButton(
              icon: const Icon(Icons.filter_list_rounded), onPressed: () {}),
          const SizedBox(width: 4),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddSheet(context),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Plant',
            style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: Column(
        children: [
          // stats bar
          Container(
            color: AppColors.primary,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Row(
              children: [
                _StatPill(label: 'Total',   value: '$total',   color: Colors.white),
                const SizedBox(width: 10),
                _StatPill(label: 'Healthy', value: '$healthy', color: const Color(0xFF81C784)),
                const SizedBox(width: 10),
                _StatPill(label: 'At Risk', value: '$atRisk',  color: const Color(0xFFFF8A65)),
              ],
            ),
          ),

          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
              itemCount: _plants.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, i) => _PlantCard(plant: _plants[i]),
            ),
          ),
        ],
      ),
    );
  }

  // ── Add plant bottom sheet ────────────────────────────────────────────────
  void _showAddSheet(BuildContext context) {
    final nameCtrl = TextEditingController();
    final typeCtrl = TextEditingController();
    PlantHealth selected = PlantHealth.healthy;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => StatefulBuilder(
        builder: (ctx, setModal) => Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40, height: 4,
                    margin: const EdgeInsets.only(bottom: 24),
                    decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(4)),
                  ),
                ),
                Text('Add New Plant',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 24),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Plant Name',
                    hintText: 'e.g. Tomato Plant',
                    prefixIcon: Icon(Icons.eco_rounded),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: typeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Plant Type',
                    hintText: 'e.g. Vegetable, Herb, Flowering',
                    prefixIcon: Icon(Icons.category_rounded),
                  ),
                ),
                const SizedBox(height: 14),
                Text('Health Status',
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(color: AppColors.textMuted)),
                const SizedBox(height: 8),
                Row(
                  children: PlantHealth.values.map((h) {
                    final isSel = selected == h;
                    final c = h.color;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          onTap: () => setModal(() => selected = h),
                          child: Container(
                            padding:
                                const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: isSel
                                  ? c.withValues(alpha: 0.12)
                                  : AppColors.surfaceVariant,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: isSel ? c : Colors.transparent,
                                  width: 1.5),
                            ),
                            child: Text(h.label,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isSel ? c : AppColors.textMuted)),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      if (nameCtrl.text.trim().isNotEmpty) {
                        setState(() {
                          _plants.add(PlantModel(
                            id: 'p_${DateTime.now().millisecondsSinceEpoch}',
                            name: nameCtrl.text.trim(),
                            type: typeCtrl.text.trim().isEmpty
                                ? 'Unknown'
                                : typeCtrl.text.trim(),
                            datePlanted: 'Added today',
                            health: selected,
                            icon: Icons.yard_rounded,
                            note: '',
                          ));
                        });
                        Navigator.pop(ctx);
                      }
                    },
                    child: const Text('Save Plant'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Plant card ────────────────────────────────────────────────────────────────

class _PlantCard extends StatelessWidget {
  final PlantModel plant;
  const _PlantCard({required this.plant});

  @override
  Widget build(BuildContext context) {
    final hc = plant.health.color;
    final bg = plant.health.bgColor;
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                    color: bg, borderRadius: BorderRadius.circular(16)),
                child: Icon(plant.icon, color: hc, size: 30),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(plant.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary)),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                              color: hc.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(20)),
                          child: Text(plant.health.label,
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: hc)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.category_rounded,
                            size: 12, color: AppColors.textMuted),
                        const SizedBox(width: 4),
                        Text(plant.type,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall),
                        const SizedBox(width: 12),
                        Icon(Icons.calendar_today_rounded,
                            size: 12, color: AppColors.textMuted),
                        const SizedBox(width: 4),
                        Text(plant.datePlanted,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall),
                      ],
                    ),
                    if (plant.note.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.info_outline_rounded,
                              size: 12, color: AppColors.accent),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(plant.note,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: AppColors.accent)),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded,
                  color: Colors.grey, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Stat pill ─────────────────────────────────────────────────────────────────

class _StatPill extends StatelessWidget {
  final String label, value;
  final Color color;
  const _StatPill(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border:
              Border.all(color: Colors.white.withValues(alpha: 0.25), width: 1),
        ),
        child: Row(
          children: [
            Text(value,
                style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w800,
                    fontSize: 16)),
            const SizedBox(width: 6),
            Text(label,
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.80),
                    fontSize: 12,
                    fontWeight: FontWeight.w500)),
          ],
        ),
      );
}
