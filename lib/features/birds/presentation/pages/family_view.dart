import 'package:app_responsive/app_responsive.dart';
import 'package:chirpdex/features/birds/domain/entities/bird_family.dart';
import 'package:chirpdex/features/birds/domain/entities/catalog.dart';
import 'package:chirpdex/features/birds/domain/value_objects/family_number.dart';
import 'package:chirpdex/features/birds/presentation/bloc/catalog_bloc.dart';
import 'package:chirpdex/features/birds/presentation/l10n/birds_presentation.dart';
import 'package:chirpdex/features/birds/presentation/pages/missing_view.dart';
import 'package:chirpdex/features/birds/presentation/widgets/bird_tile.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/theme/theme_context.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';

/// One family's birds, in dex order. Expects a [CatalogBloc] above it.
class FamilyView extends StatelessWidget {
  /// Creates the view for the family numbered [number].
  const new({required this.number, super.key});

  /// The family's number.
  final FamilyNumber number;

  @override
  Widget build(BuildContext context) => BlocBuilder<CatalogBloc, CatalogState>(
    builder: (context, state) => switch (state) {
      CatalogInitial() || CatalogLoading() => const Scaffold(body: Loading()),
      CatalogFailed(:final failure) => Scaffold(
        appBar: AppBar(),
        body: Message(
          text: failure.message(context.l10n),
          retry: () =>
              context.read<CatalogBloc>().add(const CatalogEvent.started()),
        ),
      ),
      CatalogReady(:final catalog) => switch (catalog.family(number)) {
        None() => MissingView(message: context.l10n.familyNotFound),
        Some(value: final family) => _Family(catalog: catalog, family: family),
      },
    },
  );
}

class _Family extends StatelessWidget {
  const new({required this.catalog, required this.family});

  final Catalog catalog;
  final BirdFamily family;

  @override
  Widget build(BuildContext context) {
    final birds = catalog.birdsOf(family);
    final ink = context.sounds.onFamily;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: context.sounds.family(family.number.value),
        foregroundColor: ink,
      ),
      body: ConstrainedContent(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                color: context.sounds.family(family.number.value),
                padding: EdgeInsetsDirectional.fromSTEB(
                  context.spacing.md,
                  0,
                  context.spacing.md,
                  context.spacing.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        family.english.value,
                        style: context.textTheme.headlineMedium?.copyWith(
                          color: ink,
                        ),
                      ),
                    ),
                    SizedBox(height: context.spacing.xs),
                    Text(
                      family.scientific.value,
                      style: context.textTheme.bodyLarge?.copyWith(
                        fontStyle: FontStyle.italic,
                        color: ink,
                      ),
                    ),
                    Text(
                      context.l10n.familySpeciesCount(birds.length),
                      style: context.textTheme.labelMedium?.copyWith(
                        color: ink,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            BirdGrid(birds: birds),
          ],
        ),
      ),
    );
  }
}
