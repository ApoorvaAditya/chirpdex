import 'package:chirpdex/di/injection.dart';
import 'package:chirpdex/features/birds/domain/value_objects/dex_number.dart';
import 'package:chirpdex/features/birds/domain/value_objects/family_number.dart';
import 'package:chirpdex/features/birds/presentation/bloc/bird_bloc.dart';
import 'package:chirpdex/features/birds/presentation/bloc/catalog_bloc.dart';
import 'package:chirpdex/features/birds/presentation/pages/bird_view.dart';
import 'package:chirpdex/features/birds/presentation/pages/browse_view.dart';
import 'package:chirpdex/features/birds/presentation/pages/family_view.dart';
import 'package:chirpdex/features/birds/presentation/pages/missing_view.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

part 'birds_routes.g.dart';

/// The browse screen, the app's home: `const BrowseRoute().go(context)`.
@TypedGoRoute<BrowseRoute>(
  path: '/',
  routes: [
    TypedGoRoute<FamilyRoute>(path: 'families/:number'),
    TypedGoRoute<BirdRoute>(path: 'birds/:dex'),
  ],
)
class BrowseRoute extends GoRouteData with $BrowseRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) => getIt<CatalogBloc>()..add(const CatalogEvent.started()),
    child: const BrowseView(),
  );
}

/// A family's birds: `FamilyRoute(number: 61).push(context)`. A number that
/// is not a family's shows a message instead.
class FamilyRoute extends GoRouteData with $FamilyRoute {
  /// Creates the route.
  const new({required this.number});

  /// The family's number.
  final int number;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      FamilyNumber.create(number).match(
        (_) => MissingView(message: context.l10n.familyNotFound),
        (number) => BlocProvider(
          create: (_) =>
              getIt<CatalogBloc>()..add(const CatalogEvent.started()),
          child: FamilyView(number: number),
        ),
      );
}

/// A bird's page: `BirdRoute(dex: 42).push(context)`. A number that is not
/// a bird's shows a message instead.
class BirdRoute extends GoRouteData with $BirdRoute {
  /// Creates the route.
  const new({required this.dex});

  /// The bird's dex number.
  final int dex;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      DexNumber.create(dex).match(
        (_) => MissingView(message: context.l10n.birdNotFound),
        (dex) => BlocProvider(
          create: (_) => getIt<BirdBloc>()..add(BirdEvent.started(dex)),
          child: const BirdView(),
        ),
      );
}
