import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/state/app_preferences.dart';
import '../../../shared/state/app_scope.dart';
import '../../../shared/state/app_strings.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/soft_card.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool pushNotifications = true;
  bool soundEffects = true;
  bool weeklyDigest = true;
  bool locationServices = false;

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final repository = scope.contentRepository;
    final preferences = scope.preferencesController;
    final currentUser = scope.authController.currentUser;
    final strings = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          strings.settings,
          style: const TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          SoftCard(
            backgroundColor: AppColors.surfaceMuted,
            border: const Border.fromBorderSide(BorderSide.none),
            child: Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 36,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentUser?.fullName ?? repository.userName,
                        style: const TextStyle(
                          color: AppColors.primaryDark,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        currentUser?.email ?? repository.userSubtitle,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SectionHeader(title: strings.preferences),
          const SizedBox(height: 16),
          _SettingsSelectorTile<AppLanguage>(
            icon: Icons.language_outlined,
            title: strings.language,
            subtitle: preferences.language.label,
            value: preferences.language,
            items: AppLanguage.values,
            labelBuilder: (value) => value.label,
            onSelected: preferences.setLanguage,
          ),
          const SizedBox(height: 12),
          _SettingsSelectorTile<AppThemePreference>(
            icon: Icons.palette_outlined,
            title: strings.theme,
            subtitle: preferences.themePreference.label,
            value: preferences.themePreference,
            items: AppThemePreference.values,
            labelBuilder: (value) => value.label,
            onSelected: preferences.setThemePreference,
          ),
          const SizedBox(height: 12),
          _SettingsSwitchTile(
            icon: Icons.notifications_active_outlined,
            title: strings.pushNotifications,
            subtitle: strings.pushNotificationsSubtitle,
            value: pushNotifications,
            onChanged: (value) => setState(() => pushNotifications = value),
          ),
          const SizedBox(height: 12),
          _SettingsSwitchTile(
            icon: Icons.volume_up_outlined,
            title: strings.soundEffects,
            subtitle: strings.soundEffectsSubtitle,
            value: soundEffects,
            onChanged: (value) => setState(() => soundEffects = value),
          ),
          const SizedBox(height: 12),
          _SettingsSwitchTile(
            icon: Icons.email_outlined,
            title: strings.weeklyDigest,
            subtitle: strings.weeklyDigestSubtitle,
            value: weeklyDigest,
            onChanged: (value) => setState(() => weeklyDigest = value),
          ),
          const SizedBox(height: 12),
          _SettingsSwitchTile(
            icon: Icons.place_outlined,
            title: strings.nearbyCenters,
            subtitle: strings.nearbyCentersSubtitle,
            value: locationServices,
            onChanged: (value) => setState(() => locationServices = value),
          ),
          const SizedBox(height: 24),
          SectionHeader(title: strings.account),
          const SizedBox(height: 16),
          _SettingsActionTile(
            icon: Icons.language_outlined,
            title: strings.language,
            trailing: preferences.language.label,
          ),
          const SizedBox(height: 12),
          _SettingsActionTile(
            icon: Icons.privacy_tip_outlined,
            title: strings.privacy,
            trailing: 'Standard',
          ),
          const SizedBox(height: 12),
          _SettingsActionTile(
            icon: Icons.shield_outlined,
            title: strings.security,
            trailing: '2 options',
          ),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(strings.settingsSaved)),
              );
            },
            icon: const Icon(Icons.check_circle_outline),
            label: Text(strings.saveChanges),
          ),
        ],
      ),
    );
  }
}

class _SettingsSwitchTile extends StatelessWidget {
  const _SettingsSwitchTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      backgroundColor: AppColors.surfaceMuted,
      border: const Border.fromBorderSide(BorderSide.none),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}

class _SettingsActionTile extends StatelessWidget {
  const _SettingsActionTile({
    required this.icon,
    required this.title,
    required this.trailing,
  });

  final IconData icon;
  final String title;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      backgroundColor: AppColors.surfaceMuted,
      border: const Border.fromBorderSide(BorderSide.none),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            trailing,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSelectorTile<T> extends StatelessWidget {
  const _SettingsSelectorTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.items,
    required this.labelBuilder,
    required this.onSelected,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final T value;
  final List<T> items;
  final String Function(T) labelBuilder;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      backgroundColor: AppColors.surfaceMuted,
      border: const Border.fromBorderSide(BorderSide.none),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          DropdownButton<T>(
            value: value,
            underline: const SizedBox.shrink(),
            borderRadius: BorderRadius.circular(18),
            items: items
                .map(
                  (item) => DropdownMenuItem<T>(
                    value: item,
                    child: Text(labelBuilder(item)),
                  ),
                )
                .toList(),
            onChanged: (selected) {
              if (selected != null) {
                onSelected(selected);
              }
            },
          ),
        ],
      ),
    );
  }
}
