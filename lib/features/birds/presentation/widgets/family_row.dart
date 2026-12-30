import 'package:chirpdex/features/birds/domain/entities/bird_family.dart';
import 'package:chirpdex/features/birds/presentation/routes/birds_routes.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/theme/theme_context.dart';
import 'package:material_ui/material_ui.dart';

/// A family in the families list: its colour, names and how many of its
/// species the list holds. Tapping it opens the family.
class FamilyRow extends StatelessWidget {
  /// Creates the row.
  const new({required this.family, required this.count, super.key});

  /// The family shown.
  final BirdFamily family;

  /// How many of its species are in the list.
  final int count;

  @override
  Widget build(BuildContext context) => ListTile(
    onTap: () => FamilyRoute(number: family.number.value).push<void>(context),
    leading: ExcludeSemantics(
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: context.sounds.family(family.number.value),
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: context.colorScheme.outline, width: 2),
        ),
      ),
    ),
    title: Text(family.english.value, style: context.textTheme.titleMedium),
    subtitle: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          family.scientific.value,
          style: context.textTheme.bodyMedium?.copyWith(
            fontStyle: FontStyle.italic,
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          context.l10n.familySpeciesCount(count),
          style: context.textTheme.labelMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ),
  );
}
