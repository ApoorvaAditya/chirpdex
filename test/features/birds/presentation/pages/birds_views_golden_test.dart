import 'package:alchemist/alchemist.dart';
import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:chirpdex/features/birds/domain/failures/media_failure.dart';
import 'package:chirpdex/features/birds/presentation/bloc/bird_bloc.dart';
import 'package:chirpdex/features/birds/presentation/bloc/catalog_bloc.dart';
import 'package:chirpdex/features/birds/presentation/pages/bird_view.dart';
import 'package:chirpdex/features/birds/presentation/pages/browse_view.dart';
import 'package:chirpdex/theme/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/golden.dart';
import '../../helpers.dart';

Widget _browse(BrowseMode mode, {ThemeData? theme}) {
  final bloc = MockCatalogBloc();
  whenListen(
    bloc,
    const Stream<CatalogState>.empty(),
    initialState: CatalogState.ready(
      catalog: sampleCatalog,
      query: SearchText.of(''),
      typed: '',
      mode: mode,
    ),
  );
  return goldenScreen(
    BlocProvider<CatalogBloc>.value(value: bloc, child: const BrowseView()),
    theme: theme,
  );
}

Widget _bird(
  BirdPage page, {
  ThemeData? theme,
  TextDirection textDirection = TextDirection.ltr,
}) {
  final bloc = MockBirdBloc();
  whenListen(
    bloc,
    const Stream<BirdState>.empty(),
    initialState: BirdState.ready(page),
  );
  return goldenScreen(
    withPictures(
      BlocProvider<BirdBloc>.value(value: bloc, child: const BirdView()),
    ),
    theme: theme,
    textDirection: textDirection,
  );
}

Future<void> main() async {
  await goldenTest(
    'Browse and bird pages',
    fileName: 'birds_views',
    pumpBeforeTest: (tester) => tester.pump(const Duration(milliseconds: 50)),
    builder: () => GoldenTestGroup(
      columns: 3,
      children: [
        GoldenTestScenario(
          name: 'families / light',
          child: _browse(BrowseMode.families),
        ),
        GoldenTestScenario(
          name: 'A to Z / dark',
          child: _browse(BrowseMode.alphabetical, theme: AppTheme.dark()),
        ),
        GoldenTestScenario(
          name: 'bird, no photo / light',
          child: _bird(fullPage(photo: const MediaSection.loaded(None()))),
        ),
        GoldenTestScenario(
          name: 'bird, no key / dark',
          child: _bird(
            fullPage(
              photo: const MediaSection.loaded(None()),
              recordings: const MediaSection.failed(MediaFailure.needsKey()),
            ),
            theme: AppTheme.dark(),
          ),
        ),
        GoldenTestScenario(
          name: 'bird / right to left',
          child: _bird(
            fullPage(photo: const MediaSection.loaded(None())),
            textDirection: TextDirection.rtl,
          ),
        ),
      ],
    ),
  );
}
