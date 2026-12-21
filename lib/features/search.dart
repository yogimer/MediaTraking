import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app/app.dart';
import '../app/providers.dart';
import '../app/router.dart';
import '../data/catalog.dart';
import '../data/sample_catalog.dart';
import '../domain/models.dart';
import '../ui/theme.dart';
import '../ui/widgets.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final _controller = TextEditingController();
  MediaType? _type;
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setQuery(String text) => setState(() => _query = text.trim());

  @override
  Widget build(BuildContext context) => Scaffold(
    body: TopFade(
      child: CustomScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              20,
              statusBarSpace(context) + 16,
              20,
              8,
            ),
            sliver: SliverList.list(
              children: [
                const Text('Search', style: AppText.display),
                const SizedBox(height: 14),
                TextField(
                  controller: _controller,
                  onChanged: _setQuery,
                  // Otherwise the keyboard comes back with this page.
                  onTapOutside: (_) =>
                      FocusManager.instance.primaryFocus?.unfocus(),
                  textInputAction: TextInputAction.search,
                  autocorrect: false,
                  decoration: InputDecoration(
                    hintText: 'Series and movies',
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.muted,
                    ),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear',
                            icon: const Icon(Icons.close_rounded, size: 20),
                            onPressed: () {
                              _controller.clear();
                              _setQuery('');
                            },
                          ),
                  ),
                ),
                const SizedBox(height: 14),
                TypeFilter(
                  value: _type,
                  onChanged: (t) => setState(() => _type = t),
                ),
                if (ref.watch(catalogProvider) is SampleCatalog) ...[
                  const SizedBox(height: 14),
                  GlassCard(
                    tint: AppColors.amber,
                    onTap: () => context.openPage('title-data'),
                    child: const Row(
                      children: [
                        Icon(Icons.key_rounded, color: AppColors.amber),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Showing a few sample titles. Add a TMDB key to search everything.',
                            style: TextStyle(fontSize: 13, height: 1.35),
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.amber,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (_query.isEmpty) ..._discover() else _results(),
          const SliverPadding(padding: EdgeInsets.only(bottom: tabBarSpace)),
        ],
      ),
    ),
  );

  bool _matches(TitleSummary t) => _type == null || t.type == _type;

  List<Widget> _discover() => switch (ref.watch(discoverProvider)) {
    AsyncValue(:final error?) => [
      _error(error, () => ref.invalidate(discoverProvider)),
    ],
    AsyncValue(:final value?) => [
      for (final (label, titles) in [
        ('Trending this week', value.trending.where(_matches).toList()),
        ('Popular movies', value.movies.where(_matches).toList()),
      ])
        if (titles.isNotEmpty) ...[
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            sliver: SliverToBoxAdapter(child: SectionHeader(label)),
          ),
          SliverToBoxAdapter(child: _PosterRow(titles)),
        ],
    ],
    _ => const [_Loading()],
  };

  Widget _results() => switch (ref.watch(searchProvider(_query))) {
    AsyncValue(:final error?) => _error(
      error,
      () => ref.invalidate(searchProvider(_query)),
    ),
    AsyncValue(:final value?) => _resultList(value.where(_matches).toList()),
    _ => const _Loading(),
  };

  Widget _resultList(List<TitleSummary> results) => results.isEmpty
      ? SliverToBoxAdapter(
          child: EmptyState(
            icon: Icons.search_off_rounded,
            title: 'No matches for "$_query"',
            message: 'Check the spelling or try fewer words.',
          ),
        )
      : SliverPadding(
          padding: pagePadding,
          sliver: SliverList.builder(
            itemCount: results.length,
            itemBuilder: (_, i) => _ResultRow(results[i]),
          ),
        );

  Widget _error(Object error, VoidCallback retry) => SliverToBoxAdapter(
    child: EmptyState(
      icon: Icons.cloud_off_rounded,
      title: "Couldn't load titles",
      message: errorText(error),
      action: 'Try again',
      onAction: retry,
    ),
  );
}

class _Loading extends StatelessWidget {
  const _Loading();
  @override
  Widget build(BuildContext context) => const SliverToBoxAdapter(
    child: Padding(
      padding: EdgeInsets.all(48),
      child: Center(child: CircularProgressIndicator()),
    ),
  );
}

class _PosterRow extends StatelessWidget {
  const _PosterRow(this.titles);
  final List<TitleSummary> titles;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 178 + MediaQuery.textScalerOf(context).scale(16),
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      padding: pagePadding,
      itemCount: titles.length,
      separatorBuilder: (_, _) => const SizedBox(width: 12),
      itemBuilder: (context, i) {
        final t = titles[i];
        return Semantics(
          button: true,
          label:
              '${t.name}, ${t.type == MediaType.series ? 'series' : 'movie'}',
          excludeSemantics: true,
          child: GestureDetector(
            onTap: () => context.openTitle(t.id),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Poster(name: t.name, path: t.posterPath, width: 108),
                const SizedBox(height: 6),
                Text(
                  [
                    t.type == MediaType.series ? 'Series' : 'Movie',
                    ?t.year,
                  ].join(' · '),
                  style: AppText.small,
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

class _ResultRow extends ConsumerWidget {
  const _ResultRow(this.title);
  final TitleSummary title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(
      entryProvider(title.id).select((e) => e?.item.status),
    );
    return ButtonInk(
      onTap: () => context.openTitle(title.id),
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Poster(name: title.name, path: title.posterPath, width: 48),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.strong,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Tag.type(title.type),
                      if (title.year != null) ...[
                        const SizedBox(width: 8),
                        Text('${title.year}', style: AppText.small),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            if (status != null)
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Tag(status.label, color: AppColors.green),
              )
            else
              IconButton(
                tooltip: 'Add ${title.name}',
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.raised,
                  fixedSize: const Size(44, 44),
                ),
                icon: const Icon(Icons.add_rounded),
                onPressed: () => showAddSheet(context, title),
              ),
          ],
        ),
      ),
    );
  }
}

Future<void> showAddSheet(BuildContext context, TitleSummary title) =>
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      builder: (_) => _AddSheet(title),
    );

class _AddSheet extends ConsumerStatefulWidget {
  const _AddSheet(this.title);
  final TitleSummary title;

  @override
  ConsumerState<_AddSheet> createState() => _AddSheetState();
}

class _AddSheetState extends ConsumerState<_AddSheet> {
  var _status = WatchStatus.watchlist;
  String? _service;
  bool _saving = false;

  Future<void> _add() async {
    setState(() => _saving = true);
    final repo = ref.read(repositoryProvider);
    final id = widget.title.id;
    try {
      if (await repo.title(id) == null) {
        await repo.cacheDetails(await ref.read(catalogProvider).details(id));
      }
      final undo = await repo.setStatus(id, _status, service: _service);
      if (!mounted) return;
      Navigator.pop(context);
      showToast(
        context,
        '${widget.title.name} added to ${_status.label}',
        undo: undo,
      );
    } on CatalogException catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      Navigator.pop(context);
      showToast(context, e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = AppColors.of(widget.title.type);
    final services = ref.watch(servicesProvider).value ?? const [];
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Poster(
                  name: widget.title.name,
                  path: widget.title.posterPath,
                  width: 52,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title.name,
                        style: AppText.title.copyWith(fontSize: 19),
                      ),
                      const SizedBox(height: 6),
                      Tag.type(widget.title.type),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const SectionHeader('Add as'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in WatchStatus.values)
                  ChoicePill(
                    s.label,
                    selected: _status == s,
                    color: color,
                    onTap: () => setState(() => _status = s),
                  ),
              ],
            ),
            if (services.isNotEmpty && _status == WatchStatus.completed) ...[
              const SizedBox(height: 8),
              const SectionHeader('Watched on'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final s in services)
                    ChoicePill(
                      s.service,
                      selected: _service == s.service,
                      color: AppColors.amber,
                      onTap: () => setState(
                        () =>
                            _service = _service == s.service ? null : s.service,
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 20),
            AppButton(
              _saving ? 'Adding…' : 'Add to library',
              onPressed: _saving ? null : _add,
            ),
          ],
        ),
      ),
    );
  }
}
