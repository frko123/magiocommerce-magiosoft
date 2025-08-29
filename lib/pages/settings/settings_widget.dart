import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:magiosoft_mobile/utils/app_state.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/custom_bottom_navigation.dart';
import 'settings_model.dart';

class SettingsPage extends StatelessWidget {
  static const routeName = '/settings';

  final bool useDarkThemeForPage; // if you keep page-level theme toggles
  SettingsPage({super.key, this.useDarkThemeForPage = false}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // If you keep per-page overlay style (optional)
      SystemChrome.setSystemUIOverlayStyle(
        useDarkThemeForPage
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final model = Get.put(SettingsModel());
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      bottomNavigationBar: CustomBottomNavigation(),
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle:
            isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      ),
      body: SafeArea(
        child: Obx(() {
          if (model.loading.value) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView(
            padding: const EdgeInsets.all(AppSpacing.medium),
            children: [
              _SectionHeader('Account'),
              const SizedBox(height: AppSpacing.small),
              _TileCard(
                child: Column(
                  children: [
                    _ReadonlyField(
                      label: 'Email',
                      value:
                          model.email.value.isEmpty ? '-' : model.email.value,
                      trailing: IconButton(
                        icon: const Icon(Icons.copy_rounded, size: 18),
                        onPressed: () {
                          Clipboard.setData(
                              ClipboardData(text: model.email.value));
                          Get.snackbar('Copied', 'Email copied to clipboard');
                        },
                      ),
                    ),
                    const Divider(height: 24, thickness: 0.2),
                    _EditableField(
                      label: 'First name',
                      initial: model.firstName.value,
                      onChanged: (v) => model.firstName.value = v,
                    ),
                    const SizedBox(height: AppSpacing.small),
                    _EditableField(
                      label: 'Last name',
                      initial: model.lastName.value,
                      onChanged: (v) => model.lastName.value = v,
                    ),
                    const SizedBox(height: AppSpacing.small),
                    _EditableField(
                      label: 'Phone',
                      hint: '+90 5xx xxx xx xx',
                      keyboardType: TextInputType.phone,
                      initial: model.phone.value,
                      onChanged: (v) => model.phone.value = v,
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    Obx(() => FilledButton.icon(
                          onPressed:
                              model.saving.value ? null : model.saveProfile,
                          icon: model.saving.value
                              ? const SizedBox(
                                  height: 16,
                                  width: 16,
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2))
                              : const Icon(Icons.save_rounded),
                          label: const Text('Save changes'),
                        )),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.large),
              _SectionHeader('Security'),
              const SizedBox(height: AppSpacing.small),
              _TileCard(
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.all(AppSpacing.small),
                      leading: const Icon(Icons.lock_reset_rounded),
                      title: const Text('Reset password'),
                      subtitle: const Text('Send a reset link to your email'),
                      trailing: FilledButton(
                        onPressed: model.sendPasswordReset,
                        child: const Text('Send'),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.small),
                    ListTile(
                      contentPadding: EdgeInsets.all(AppSpacing.small),
                      leading: const Icon(Icons.logout_rounded),
                      title: const Text('Sign out'),
                      subtitle: const Text('Sign out from this device'),
                      trailing: OutlinedButton(
                        onPressed: model.signOut,
                        child: const Text('Sign out'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.large),
              _SectionHeader('General'),
              const SizedBox(height: AppSpacing.small),
              _TileCard(
                child: Column(
                  children: [
                    _ThemeModeTile(),
                    const SizedBox(height: AppSpacing.small),
                    ListTile(
                      contentPadding: EdgeInsets.all(AppSpacing.small),
                      leading: const Icon(Icons.info_outline_rounded),
                      title: const Text('About'),
                      subtitle: const Text('Version and acknowledgements'),
                      onTap: () {
                        showAboutDialog(
                          context: context,
                          applicationName: 'Magiosoft',
                          applicationVersion: '1.0.0',
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xlarge),
              Center(
                child: Text(
                  'Made with ❤️ by Magiosoft',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: isDark ? Colors.white70 : cs.onSurfaceVariant),
                ),
              ),
              const SizedBox(height: AppSpacing.large),
            ],
          );
        }),
      ),
    );
  }
}

/* ---------------------------- Pieces ----------------------------- */

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader(this.title);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: isDark ? Colors.white : cs.onBackground,
          ),
    );
  }
}

class _TileCard extends StatelessWidget {
  final Widget child;
  const _TileCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.medium),
      child: child,
    );
  }
}

class _ReadonlyField extends StatelessWidget {
  final String label;
  final String value;
  final Widget? trailing;
  const _ReadonlyField(
      {required this.label, required this.value, this.trailing});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: isDark ? Colors.white70 : cs.onSurfaceVariant)),
            const SizedBox(height: 4),
            Text(value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isDark ? Colors.white : cs.onSurface,
                      fontWeight: FontWeight.w600,
                    )),
          ]),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class _EditableField extends StatefulWidget {
  final String label;
  final String? hint;
  final String initial;
  final TextInputType? keyboardType;
  final void Function(String) onChanged;

  const _EditableField({
    required this.label,
    required this.initial,
    required this.onChanged,
    this.hint,
    this.keyboardType,
  });

  @override
  State<_EditableField> createState() => _EditableFieldState();
}

class _EditableFieldState extends State<_EditableField> {
  late final TextEditingController _ctrl =
      TextEditingController(text: widget.initial);

  @override
  void didUpdateWidget(covariant _EditableField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initial != widget.initial) {
      _ctrl.text = widget.initial;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return TextField(
      controller: _ctrl,
      keyboardType: widget.keyboardType,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppSpacing.borderRadius)),
        filled: true,
        fillColor: isDark ? Colors.white.withOpacity(.04) : cs.surface,
      ),
    );
  }
}

/* ------------------------- Theme selector ------------------------- */

class _ThemeModeTile extends StatelessWidget {
  const _ThemeModeTile();

  @override
  Widget build(BuildContext context) {
    final appState = Get.find<AppState>();
    return Obx(() {
      final mode = appState.themeMode;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            contentPadding: EdgeInsets.all(AppSpacing.small),
            leading: const Icon(Icons.brightness_auto_rounded),
            title: const Text('Appearance'),
            subtitle: const Text('Light / Dark / System'),
          ),
          Row(
            children: [
              _ChoiceChip(
                label: 'System',
                selected: mode == ThemeMode.system,
                onSelected: () => appState.setThemeMode(ThemeMode.system),
              ),
              const SizedBox(width: 8),
              _ChoiceChip(
                label: 'Light',
                selected: mode == ThemeMode.light,
                onSelected: () => appState.setThemeMode(ThemeMode.light),
              ),
              const SizedBox(width: 8),
              _ChoiceChip(
                label: 'Dark',
                selected: mode == ThemeMode.dark,
                onSelected: () => appState.setThemeMode(ThemeMode.dark),
              ),
            ],
          ),
        ],
      );
    });
  }
}

class _ChoiceChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;
  const _ChoiceChip(
      {required this.label, required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
    );
  }
}
