import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../app/options.dart';
import '../app/providers.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      children: [
        const Positioned.fill(child: _PosterWall()),
        SafeArea(
          child: LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.amber,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          color: AppColors.onAmber,
                          size: 30,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Never lose your place again.',
                        style: AppText.display.copyWith(fontSize: 38),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Track every series and movie, know what airs next, and level up as you watch. Free and unlimited.',
                        style: AppText.body,
                      ),
                      const SizedBox(height: 28),
                      AppButton(
                        'Get started',
                        onPressed: () => context.go('/languages'),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        'No account needed. Everything stays on this phone.',
                        textAlign: TextAlign.center,
                        style: AppText.small,
                      ),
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

/// Tilted columns of tinted cards behind the welcome text.
class _PosterWall extends StatelessWidget {
  const _PosterWall();

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          OverflowBox(
            alignment: Alignment.topCenter,
            maxWidth: 560,
            maxHeight: 900,
            child: Transform.rotate(
              angle: -0.14,
              child: Row(
                children: [
                  for (var column = 0; column < 4; column++)
                    Expanded(
                      child: Transform.translate(
                        offset: Offset(0, column.isEven ? -90 : -30),
                        child: Column(
                          children: [
                            for (var row = 0; row < 4; row++)
                              Padding(
                                padding: const EdgeInsets.all(6),
                                child: AspectRatio(
                                  aspectRatio: 2 / 3,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: Artwork(
                                      name: String.fromCharCodes([
                                        65 + column * 5,
                                        70 + row * 9,
                                      ]),
                                      path: null,
                                      showName: false,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x550A0A0C), Color(0xE60A0A0C), AppColors.ink],
                stops: [0, 0.45, 0.62],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

class LanguagesPage extends ConsumerStatefulWidget {
  const LanguagesPage({super.key});

  @override
  ConsumerState<LanguagesPage> createState() => _LanguagesPageState();
}

class _LanguagesPageState extends ConsumerState<LanguagesPage> {
  late var _region = regionFor(
    WidgetsBinding.instance.platformDispatcher.locale.countryCode ?? 'IN',
  );
  final _audio = {'English'};

  Future<void> _finish() async {
    final repo = ref.read(repositoryProvider);
    await repo.setSetting(AppSettings.regionKey, _region.code);
    await repo.setSetting(AppSettings.audioKey, _audio.join('|'));
    await repo.setSetting(AppSettings.onboardedKey, '1');
    if (mounted) context.go('/home');
  }

  Future<void> _pickRegion() async {
    final picked = await askChoice(
      context,
      title: 'Region',
      options: [for (final r in regions) (r.name, r)],
      selected: _region,
    );
    if (picked != null) setState(() => _region = picked);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: _finish,
                    child: const Text('Skip'),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Where are you, and what do you watch in?',
                  style: AppText.display,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Release dates follow your region.',
                  style: AppText.body,
                ),
                const SizedBox(height: 20),
                CardGroup(
                  children: [
                    RowTile(
                      icon: Icons.public_rounded,
                      title: _region.name,
                      value: 'Region',
                      onTap: _pickRegion,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const SectionHeader('Audio languages'),
                LanguagePills(
                  selected: _audio,
                  onToggle: (l) => setState(
                    () => _audio.contains(l) ? _audio.remove(l) : _audio.add(l),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'You can flag any title as waiting for a dub in one of these.',
                  style: AppText.small,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: AppButton('Start tracking', onPressed: _finish),
          ),
        ],
      ),
    ),
  );
}

class LanguagePills extends StatelessWidget {
  const LanguagePills({
    super.key,
    required this.selected,
    required this.onToggle,
  });
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final l in audioLanguages)
        ChoicePill(
          l,
          selected: selected.contains(l),
          color: AppColors.amber,
          onTap: () => onToggle(l),
        ),
    ],
  );
}
