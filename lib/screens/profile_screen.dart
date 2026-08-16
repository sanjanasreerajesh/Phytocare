import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _language = 'English';
  bool _offlineModel = true;
  bool _diseaseAlerts = true;
  bool _waterReminders = true;
  bool _weeklyReport = false;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── Profile header ──────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.parallax,
              background: _ProfileHeader(),
            ),
            title: const Text('Profile & Settings',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 18)),
            actions: [
              IconButton(
                  icon: const Icon(Icons.edit_rounded, color: Colors.white),
                  onPressed: () {}),
              const SizedBox(width: 4),
            ],
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // ── Stats ───────────────────────────────────────────
                _StatsRow(),

                const SizedBox(height: 24),

                // ── Language ─────────────────────────────────────────
                _SettingsGroup(
                  title: 'Preferences',
                  children: [
                    _SettingsTile(
                      icon: Icons.language_rounded,
                      iconColor: AppColors.accent,
                      title: 'Language',
                      trailing: DropdownButton<String>(
                        value: _language,
                        underline: const SizedBox(),
                        isDense: true,
                        style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600),
                        items: ['English', 'Hindi', 'Tamil', 'Telugu']
                            .map((l) => DropdownMenuItem(
                                  value: l,
                                  child: Text(l),
                                ))
                            .toList(),
                        onChanged: (v) =>
                            setState(() => _language = v!),
                      ),
                    ),
                    _SettingsTile(
                      icon: Icons.dark_mode_rounded,
                      iconColor: const Color(0xFF6A1B9A),
                      title: 'Dark Mode',
                      trailing: Switch.adaptive(
                        value: _darkMode,
                        activeThumbColor: AppColors.primary,
                        onChanged: (v) => setState(() => _darkMode = v),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // ── AI Model ──────────────────────────────────────────
                _SettingsGroup(
                  title: 'AI & Diagnostics',
                  children: [
                    _SettingsTile(
                      icon: Icons.memory_rounded,
                      iconColor: AppColors.primary,
                      title: 'Offline AI Model',
                      subtitle: _offlineModel
                          ? 'Active – v2.3 (45 MB)'
                          : 'Disabled – requires internet',
                      trailing: Switch.adaptive(
                        value: _offlineModel,
                        activeThumbColor: AppColors.primary,
                        onChanged: (v) =>
                            setState(() => _offlineModel = v),
                      ),
                    ),
                    _SettingsTile(
                      icon: Icons.cloud_sync_rounded,
                      iconColor: AppColors.accent,
                      title: 'Sync Scan History',
                      subtitle: 'Last synced: Today, 9:15 AM',
                      trailing: const Icon(Icons.chevron_right_rounded,
                          color: Colors.grey),
                      onTap: () {},
                    ),
                    _SettingsTile(
                      icon: Icons.auto_awesome_rounded,
                      iconColor: const Color(0xFFF9A825),
                      title: 'AI Model Version',
                      subtitle: 'PlantNet-v2.3 • Updated Jul 20',
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.chipHealthy,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('Latest',
                            style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppColors.healthy)),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // ── Notifications ─────────────────────────────────────
                _SettingsGroup(
                  title: 'Notifications',
                  children: [
                    _SettingsTile(
                      icon: Icons.coronavirus_rounded,
                      iconColor: AppColors.diseased,
                      title: 'Disease Alerts',
                      subtitle:
                          'Notify when disease risk is high',
                      trailing: Switch.adaptive(
                        value: _diseaseAlerts,
                        activeThumbColor: AppColors.primary,
                        onChanged: (v) =>
                            setState(() => _diseaseAlerts = v),
                      ),
                    ),
                    _SettingsTile(
                      icon: Icons.water_drop_rounded,
                      iconColor: const Color(0xFF1565C0),
                      title: 'Water Reminders',
                      subtitle: 'Daily watering schedule alerts',
                      trailing: Switch.adaptive(
                        value: _waterReminders,
                        activeThumbColor: AppColors.primary,
                        onChanged: (v) =>
                            setState(() => _waterReminders = v),
                      ),
                    ),
                    _SettingsTile(
                      icon: Icons.bar_chart_rounded,
                      iconColor: AppColors.accent,
                      title: 'Weekly Health Report',
                      subtitle: 'Summary of all plant scans',
                      trailing: Switch.adaptive(
                        value: _weeklyReport,
                        activeThumbColor: AppColors.primary,
                        onChanged: (v) =>
                            setState(() => _weeklyReport = v),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // ── About ─────────────────────────────────────────────
                _SettingsGroup(
                  title: 'About',
                  children: [
                    _SettingsTile(
                      icon: Icons.info_outline_rounded,
                      iconColor: AppColors.textMuted,
                      title: 'App Version',
                      subtitle: 'PhytoCare v1.0.0 • Hackathon Demo',
                      trailing: const SizedBox(),
                    ),
                    _SettingsTile(
                      icon: Icons.privacy_tip_outlined,
                      iconColor: AppColors.textMuted,
                      title: 'Privacy Policy',
                      trailing: const Icon(Icons.chevron_right_rounded,
                          color: Colors.grey),
                      onTap: () {},
                    ),
                    _SettingsTile(
                      icon: Icons.help_outline_rounded,
                      iconColor: AppColors.textMuted,
                      title: 'Help & Support',
                      trailing: const Icon(Icons.chevron_right_rounded,
                          color: Colors.grey),
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ── Logout ────────────────────────────────────────────
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.logout_rounded,
                      color: AppColors.diseased),
                  label: const Text('Log Out',
                      style: TextStyle(
                          color: AppColors.diseased,
                          fontWeight: FontWeight.w700)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.diseased),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    minimumSize: const Size(double.infinity, 0),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
class _ProfileHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF43A047)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Stack(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.20),
                    border: Border.all(
                        color: Colors.white.withValues(alpha: 0.60), width: 2.5),
                  ),
                  child: const Icon(Icons.person_rounded,
                      size: 46, color: Colors.white),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: const BoxDecoration(
                        color: AppColors.accent, shape: BoxShape.circle),
                    child: const Icon(Icons.edit_rounded,
                        size: 13, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('Sanjana Priya',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text('sanjana@phytocare.ai',
                style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.75), fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
            child: _StatCard(value: '7', label: 'Total\nScans', icon: Icons.qr_code_scanner_rounded)),
        SizedBox(width: 12),
        Expanded(
            child: _StatCard(value: '8', label: 'My\nPlants', icon: Icons.yard_rounded)),
        SizedBox(width: 12),
        Expanded(
            child: _StatCard(value: '3', label: 'Issues\nDetected', icon: Icons.warning_amber_rounded, valueColor: AppColors.warning)),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value, label;
  final IconData icon;
  final Color valueColor;

  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
    this.valueColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: valueColor, size: 22),
          const SizedBox(height: 6),
          Text(value,
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: valueColor)),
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
}

// ─────────────────────────────────────────────────────────────────────────────
class _SettingsGroup extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsGroup({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text(title.toUpperCase(),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                  )),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2))
            ],
          ),
          child: Column(
            children: children.asMap().entries.map((e) {
              final isLast = e.key == children.length - 1;
              return Column(
                children: [
                  e.value,
                  if (!isLast)
                    const Divider(height: 1, indent: 56, endIndent: 16),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final Widget trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
    required this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: iconColor.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor, size: 18),
      ),
      title: Text(title,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
      subtitle: subtitle != null
          ? Text(subtitle!,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.textMuted))
          : null,
      trailing: trailing,
    );
  }
}
