import 'package:app_responsive/app_responsive.dart';
import 'package:chirpdex/design_system/adaptive_buttons.dart';
import 'package:chirpdex/design_system/adaptive_segmented_control.dart';
import 'package:chirpdex/design_system/app_icon.dart';
import 'package:chirpdex/features/birds/domain/entities/catalog.dart';
import 'package:chirpdex/features/birds/domain/entities/species.dart';
import 'package:chirpdex/features/birds/presentation/bloc/catalog_bloc.dart';
import 'package:chirpdex/features/birds/presentation/l10n/birds_presentation.dart';
import 'package:chirpdex/features/birds/presentation/pages/missing_view.dart';
import 'package:chirpdex/features/birds/presentation/widgets/bird_tile.dart';
import 'package:chirpdex/features/birds/presentation/widgets/family_row.dart';
import 'package:chirpdex/features/settings/presentation/routes/settings_route.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/theme/theme_context.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';

/// The home screen: search every bird by name, or browse them by family or
/// from A to Z. Expects a [CatalogBloc] above it.
class BrowseView extends StatelessWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Semantics(header: true, child: Text(context.l10n.browseTitle)),
      actions: [
        AdaptiveIconButton(
          icon: AppIcons.settings,
          label: context.l10n.settingsOpenTooltip,
          emphasis: ButtonEmphasis.subtle,
          onPressed: () => const SettingsRoute().push<void>(context),
        ),
      ],
    ),
    body: SafeArea(
      child: ConstrainedContent(
        child: BlocBuilder<CatalogBloc, CatalogState>(
          builder: (context, state) => switch (state) {
            CatalogInitial() || CatalogLoading() => const Loading(),
            CatalogFailed(:final failure) => Message(
              text: failure.message(context.l10n),
              retry: () =>
                  context.read<CatalogBloc>().add(const CatalogEvent.started()),
            ),
            CatalogReady(
              :final catalog,
              :final query,
              :final typed,
              :final mode,
            ) =>
              _Browse(
                catalog: catalog,
                typed: typed,
                results: query.folded.isEmpty ? null : catalog.search(query),
                mode: mode,
              ),
          },
        ),
      ),
    ),
  );
}

class _Browse extends StatelessWidget {
  const new({
    required this.catalog,
    required this.typed,
    required this.results,
    required this.mode,
  });

  final Catalog catalog;

  /// The search text as typed.
  final String typed;

  /// What the search found; null when nothing is searched for.
  final List<Species>? results;
  final BrowseMode mode;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<CatalogBloc>();
    final results = this.results;
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsetsDirectional.fromSTEB(
            context.spacing.md,
            context.spacing.sm,
            context.spacing.md,
            0,
          ),
          sliver: SliverList.list(
            children: [
              const _SearchField(),
              SizedBox(height: context.spacing.md),
              if (results != null)
                Semantics(
                  liveRegion: true,
                  child: Text(
                    results.isEmpty
                        ? l10n.browseNoResults(typed.trim())
                        : l10n.browseResultCount(results.length),
                    style: context.textTheme.titleMedium,
                  ),
                )
              else
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: AdaptiveSegmentedControl<BrowseMode>(
                    values: BrowseMode.values,
                    selected: mode,
                    labelOf: (mode) => mode.label(l10n),
                    semanticLabel: l10n.browseModeLabel,
                    onChanged: (mode) =>
                        bloc.add(CatalogEvent.modeChanged(mode)),
                  ),
                ),
            ],
          ),
        ),
        if (results != null)
          BirdGrid(birds: results)
        else
          switch (mode) {
            BrowseMode.alphabetical => BirdGrid(birds: catalog.alphabetical),
            BrowseMode.families => SliverPadding(
              padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
              sliver: SliverList.builder(
                itemCount: catalog.families.length,
                itemBuilder: (context, index) {
                  final family = catalog.families.items[index];
                  return FamilyRow(
                    family: family,
                    count: catalog.birdsOf(family).length,
                  );
                },
              ),
            ),
          },
      ],
    );
  }
}

class _SearchField extends HookWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    return TextField(
      controller: controller,
      textInputAction: TextInputAction.search,
      onChanged: (text) =>
          context.read<CatalogBloc>().add(CatalogEvent.queryChanged(text)),
      decoration: InputDecoration(
        labelText: context.l10n.browseSearchLabel,
        hintText: context.l10n.browseSearchHint,
        prefixIcon: Icon(AppIcons.search.of(context)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: BorderSide(color: context.colorScheme.outline, width: 2),
        ),
      ),
    );
  }
}
