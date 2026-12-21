import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../app/options.dart';
import '../app/providers.dart';
import '../app/router.dart';
import '../data/catalog.dart';
import '../data/export.dart';
import '../data/sample_catalog.dart';
import '../data/tmdb_catalog.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';
import 'onboarding.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  Future<void> _export(
    BuildContext context,
    WidgetRef ref, {
    required bool csv,
  }) async {
    final rows = await ref.read(repositoryProvider).exportRows();
    final name = 'mediatracking-export.${csv ? 'csv' : 'json'}';
    final result = await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile.fromData(
            utf8.encode(csv ? exportCsv(rows) : exportJson(rows)),
            mimeType: csv ? 'text/csv' : 'application/json',
          ),
        ],
        fileNameOverrides: [name],
      ),
    );
    if (result.status == ShareResultStatus.unavailable && context.mounted) {
      showToast(context, "Couldn't open the share sheet.");
    }
  }

  Future<void> _deleteAll(BuildContext context, WidgetRef ref) async {
    final sure = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('Delete everything?'),
        content: const Text(
          'This removes your library, history, trophies and settings from this phone. It cannot be undone. Export first if you want a copy.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.boss),
            onPressed: () => Navigator.pop(dialog, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (sure != true) return;
    await ref.read(repositoryProvider).deleteEverything();
    if (context.mounted) context.go('/welcome');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final repo = ref.watch(repositoryProvider);
    final services = ref.watch(servicesProvider).value ?? const [];
    Widget toggle(String title, String subtitle, String key, bool value) =>
        MergeSemantics(
          child: RowTile(
            title: title,
            subtitle: subtitle,
            onTap: () => repo.setSetting(key, value ? '0' : '1'),
            trailing: Switch(
              value: value,
              onChanged: (v) => repo.setSetting(key, v ? '1' : '0'),
            ),
          ),
        );
    return SubPage(
      title: 'Settings',
      children: [
        const SectionHeader('Watching'),
        CardGroup(
          children: [
            toggle(
              'Hide spoilers',
              'Hides names and pictures of episodes you have not reached',
              AppSettings.hideSpoilersKey,
              settings.hideSpoilers,
            ),
            toggle(
              'Show specials',
              'Specials never count towards progress',
              AppSettings.showSpecialsKey,
              settings.showSpecials,
            ),
            RowTile(
              title: 'Streaming services',
              value: services.isEmpty ? 'None' : '${services.length} added',
              onTap: () => context.openPage('services'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const SectionHeader('Region and languages'),
        CardGroup(
          children: [
            RowTile(
              title: 'Region',
              value: settings.region.name,
              onTap: () async {
                final picked = await askChoice(
                  context,
                  title: 'Region',
                  options: [for (final r in regions) (r.name, r)],
                  selected: settings.region,
                );
                if (picked != null) {
                  await repo.setSetting(AppSettings.regionKey, picked.code);
                }
              },
            ),
            RowTile(
              title: 'Audio languages',
              value: settings.audio.isEmpty
                  ? 'None'
                  : settings.audio.join(', '),
              onTap: () => showModalBottomSheet<void>(
                context: context,
                useRootNavigator: true,
                isScrollControlled: true,
                builder: (_) => const _LanguagesSheet(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const SectionHeader('Your data'),
        CardGroup(
          children: [
            RowTile(
              title: 'Title data',
              value: ref.watch(catalogProvider) is SampleCatalog
                  ? 'Sample titles'
                  : 'TMDB',
              onTap: () => context.openPage('title-data'),
            ),
            RowTile(
              title: 'Export as CSV',
              onTap: () => _export(context, ref, csv: true),
            ),
            RowTile(
              title: 'Export as JSON',
              onTap: () => _export(context, ref, csv: false),
            ),
            RowTile(
              title: 'Delete everything',
              color: AppColors.boss,
              onTap: () => _deleteAll(context, ref),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const SectionHeader('About'),
        CardGroup(
          children: [
            RowTile(
              title: 'Licenses',
              onTap: () => showLicensePage(
                context: context,
                useRootNavigator: true,
                applicationName: 'MediaTracking',
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'This product uses the TMDB API but is not endorsed or certified by TMDB.',
          style: AppText.small,
        ),
      ],
    );
  }
}

class _LanguagesSheet extends ConsumerWidget {
  const _LanguagesSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(settingsProvider).audio.toSet();
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Audio languages', style: AppText.title),
            const SizedBox(height: 16),
            LanguagePills(
              selected: selected,
              onToggle: (l) {
                selected.contains(l) ? selected.remove(l) : selected.add(l);
                ref
                    .read(repositoryProvider)
                    .setSetting(AppSettings.audioKey, selected.join('|'));
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Lets a tester plug in their own TMDB key, until the app has its own backend.
class TitleDataPage extends ConsumerStatefulWidget {
  const TitleDataPage({super.key});

  @override
  ConsumerState<TitleDataPage> createState() => _TitleDataPageState();
}

class _TitleDataPageState extends ConsumerState<TitleDataPage> {
  late final _controller = TextEditingController(
    text: ref.read(settingsProvider).tmdbKey,
  );
  bool _checking = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final key = _controller.text.trim();
    final repo = ref.read(repositoryProvider);
    setState(() {
      _checking = true;
      _error = null;
    });
    if (key.isNotEmpty) {
      final test = TmdbCatalog(
        credential: key,
        region: ref.read(settingsProvider).region.code,
      );
      try {
        await test.trending();
      } on CatalogException catch (e) {
        if (mounted) {
          setState(() {
            _checking = false;
            _error = e.message;
          });
        }
        return;
      } finally {
        test.close();
      }
    }
    await repo.setSetting(AppSettings.tmdbKeyKey, key);
    if (key.isNotEmpty) await repo.expireTitles();
    if (!mounted) return;
    setState(() => _checking = false);
    showToast(
      context,
      key.isEmpty ? 'Using sample titles' : 'Connected to TMDB',
    );
    // Let the settings stream deliver the new key first.
    await Future<void>.delayed(const Duration(milliseconds: 100));
    if (mounted) {
      unawaited(refreshStaleTitles(repo, ref.read(catalogProvider)));
    }
  }

  @override
  Widget build(BuildContext context) => SubPage(
    title: 'Title data',
    children: [
      const Text(
        'Movies, series, posters and air dates come from TMDB. Paste a free API key or read access token from your TMDB account to search everything. The key stays on this phone.',
        style: AppText.body,
      ),
      const SizedBox(height: 16),
      TextField(
        controller: _controller,
        autocorrect: false,
        enableSuggestions: false,
        decoration: InputDecoration(
          hintText: 'TMDB API key',
          errorText: _error,
          errorMaxLines: 3,
        ),
      ),
      const SizedBox(height: 14),
      AppButton(
        _checking ? 'Checking…' : 'Save',
        onPressed: _checking ? null : _save,
      ),
      const SizedBox(height: 8),
      TextButton(
        onPressed: () => launchUrl(
          Uri.parse('https://www.themoviedb.org/settings/api'),
          mode: LaunchMode.externalApplication,
        ),
        child: const Text('Get a key from TMDB'),
      ),
    ],
  );
}
