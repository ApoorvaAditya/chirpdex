// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'birds_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$browseRoute];

RouteBase get $browseRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $BrowseRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'families/:number',
      hasOverriddenOnExit: false,
      factory: $FamilyRoute._fromState,
    ),
    GoRouteData.$route(
      path: 'birds/:dex',
      hasOverriddenOnExit: false,
      factory: $BirdRoute._fromState,
    ),
  ],
);

mixin $BrowseRoute on GoRouteData {
  static BrowseRoute _fromState(GoRouterState state) => const BrowseRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $FamilyRoute on GoRouteData {
  static FamilyRoute _fromState(GoRouterState state) =>
      FamilyRoute(number: int.parse(state.pathParameters['number']!));

  FamilyRoute get _self => this as FamilyRoute;

  @override
  String get location => GoRouteData.$location(
    '/families/${Uri.encodeComponent(_self.number.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $BirdRoute on GoRouteData {
  static BirdRoute _fromState(GoRouterState state) =>
      BirdRoute(dex: int.parse(state.pathParameters['dex']!));

  BirdRoute get _self => this as BirdRoute;

  @override
  String get location => GoRouteData.$location(
    '/birds/${Uri.encodeComponent(_self.dex.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
