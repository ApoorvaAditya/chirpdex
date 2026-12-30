import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:chirpdex/app/app_router.dart';
import 'package:chirpdex/app/not_found_page.dart';
import 'package:chirpdex/di/injection.dart';
import 'package:chirpdex/features/birds/presentation/bloc/bird_bloc.dart';
import 'package:chirpdex/features/birds/presentation/bloc/catalog_bloc.dart';
import 'package:chirpdex/features/birds/presentation/pages/bird_view.dart';
import 'package:chirpdex/features/birds/presentation/pages/browse_view.dart';
import 'package:chirpdex/features/birds/presentation/pages/family_view.dart';
import 'package:chirpdex/features/birds/presentation/pages/missing_view.dart';
import 'package:chirpdex/features/birds/presentation/routes/birds_routes.dart';
import 'package:chirpdex/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:chirpdex/features/settings/domain/entities/app_settings.dart';
import 'package:chirpdex/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:chirpdex/features/settings/presentation/pages/settings_page.dart';
import 'package:chirpdex/infrastructure/session/no_session_status.dart';
import 'package:chirpdex/l10n/l10n.dart';
import 'package:chirpdex/theme/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class _MockCatalogBloc extends MockBloc<CatalogEvent, CatalogState>
    implements CatalogBloc;

class _MockBirdBloc extends MockBloc<BirdEvent, BirdState> implements BirdBloc;

class _MockOfflineBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

void main() {
  late _MockSettingsBloc settingsBloc;

  setUp(() {
    settingsBloc = _MockSettingsBloc();
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.ready(AppSettings.defaults));
    final bloc = _MockCatalogBloc();
    when(() => bloc.state).thenReturn(const CatalogState.loading());
    getIt
      ..registerFactory<CatalogBloc>(() => bloc)
      ..registerFactory<BirdBloc>(() {
        final bird = _MockBirdBloc();
        when(() => bird.state).thenReturn(const BirdState.loading());
        return bird;
      })
      ..registerFactory<OfflineDataBloc>(() {
        final offline = _MockOfflineBloc();
        when(() => offline.state).thenReturn(const OfflineDataState.idle());
        return offline;
      });
  });

  tearDown(getIt.reset);

  Future<void> pumpRouter(WidgetTester tester, {String? initialLocation}) {
    final router = createAppRouter(
      session: const NoSessionStatus(),
      policy: AuthRoutePolicy.open,
      initialLocation: initialLocation,
    );
    addTearDown(router.dispose);
    return tester.pumpWidget(
      // The real app provides SettingsBloc above MaterialApp.
      BlocProvider<SettingsBloc>.value(
        value: settingsBloc,
        child: MaterialApp.router(
          theme: AppTheme.light(),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
  }

  test('BrowseRoute resolves to the root path', () {
    expect(const BrowseRoute().location, '/');
  });

  testWidgets('starts on the home screen', (tester) async {
    await pumpRouter(tester);
    expect(find.byType(BrowseView), findsOneWidget);
  });

  testWidgets('a bird location opens its page', (tester) async {
    await pumpRouter(tester, initialLocation: '/birds/42');
    expect(find.byType(BirdView), findsOneWidget);
  });

  testWidgets('a family location opens it', (tester) async {
    await pumpRouter(tester, initialLocation: '/families/3');
    expect(find.byType(FamilyView), findsOneWidget);
  });

  testWidgets('a number out of range says so', (tester) async {
    await pumpRouter(tester, initialLocation: '/birds/0');
    expect(find.text('There is no bird with this number.'), findsOneWidget);
    await pumpRouter(tester, initialLocation: '/families/0');
    expect(find.text('There is no family with this number.'), findsOneWidget);
    expect(find.byType(MissingView), findsOneWidget);
  });

  testWidgets('unknown locations show NotFoundPage and can go home', (
    tester,
  ) async {
    await pumpRouter(tester, initialLocation: '/does-not-exist');
    expect(find.byType(NotFoundPage), findsOneWidget);

    await tester.tap(find.text('Go to home'));
    // Not pumpAndSettle: the loading spinner animates forever.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(BrowseView), findsOneWidget);
  });

  testWidgets('the settings button opens SettingsPage', (tester) async {
    await pumpRouter(tester);
    await tester.tap(find.byTooltip('Open settings'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SettingsPage), findsOneWidget);
  });

  group('auth gate', () {
    final policy = AuthRoutePolicy.gated(
      signInLocation: '/settings',
      homeLocation: '/',
    ).getOrElse(() => fail('valid policy'));

    testWidgets('a signed-out user is sent to the sign-in location', (
      tester,
    ) async {
      when(() => settingsBloc.state)
          .thenReturn(const SettingsState.ready(AppSettings.defaults));
      final router = createAppRouter(
        session: const NoSessionStatus(),
        policy: policy,
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        BlocProvider<SettingsBloc>.value(
          value: settingsBloc,
          child: MaterialApp.router(
            theme: AppTheme.light(),
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(BrowseView), findsNothing);
      expect(find.byType(SettingsPage), findsOneWidget);
    });
  });
}
