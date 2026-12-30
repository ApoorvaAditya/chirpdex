import 'package:chirpdex/features/birds/domain/entities/species.dart';
import 'package:chirpdex/features/birds/presentation/routes/birds_routes.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/theme/theme_context.dart';
import 'package:material_ui/material_ui.dart';

/// A bird in a grid: its family's colour, dex number and names. Tapping it
/// opens the bird's page.
class BirdTile extends StatelessWidget {
  /// Creates the tile.
  const new({required this.bird, super.key});

  /// The bird shown.
  final Species bird;

  @override
  Widget build(BuildContext context) {
    final ink = context.sounds.onFamily;
    final digits = bird.dex.digits;
    return Semantics(
      button: true,
      label: context.l10n.birdOpenSemanticLabel(bird.english.value, digits),
      excludeSemantics: true,
      child: Material(
        color: context.sounds.family(bird.family.number.value),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: context.colorScheme.outline, width: 2),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => BirdRoute(dex: bird.dex.value).push<void>(context),
          child: Padding(
            padding: EdgeInsets.all(context.spacing.sm + context.spacing.xs),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.dexLabel(digits),
                  style: context.textTheme.labelMedium?.copyWith(color: ink),
                ),
                SizedBox(height: context.spacing.xs),
                Text(
                  bird.english.value,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.headlineSmall?.copyWith(
                    fontSize: context.textTheme.titleMedium?.fontSize,
                    color: ink,
                  ),
                ),
                const Spacer(),
                Text(
                  bird.scientific.value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodySmall?.copyWith(
                    fontStyle: FontStyle.italic,
                    color: ink,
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

/// A grid of [BirdTile]s as a sliver.
class BirdGrid extends StatelessWidget {
  /// Creates the grid.
  const new({required this.birds, super.key});

  /// The birds, in the order shown.
  final List<Species> birds;

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: EdgeInsets.all(context.spacing.md),
    sliver: SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisExtent: 150 * MediaQuery.textScalerOf(context).scale(1),
        mainAxisSpacing: context.spacing.sm,
        crossAxisSpacing: context.spacing.sm,
      ),
      itemCount: birds.length,
      itemBuilder: (_, index) => BirdTile(bird: birds[index]),
    ),
  );
}
