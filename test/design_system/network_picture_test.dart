import 'package:app_network_images/app_network_images.dart';
import 'package:chirpdex/design_system/network_picture.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../features/birds/helpers.dart';
import '../helpers/fixtures.dart';

void main() {
  testWidgets('uses the cache above it, and tells pictures when it changes', (
    tester,
  ) async {
    final first = FailingCacheManager();
    final second = FailingCacheManager();
    Widget app(FailingCacheManager manager) => MaterialApp(
      home: PictureCache(
        manager: manager,
        child: NetworkPicture(
          url: httpUrlOf('https://example.com/a.png'),
          semantics: ImageSemantics.decorative,
          height: 40,
        ),
      ),
    );
    await tester.pumpWidget(app(first));
    final image = tester.widget<AppNetworkImage>(find.byType(AppNetworkImage));
    expect(image.cacheManager, same(first));
    expect(image.fit, BoxFit.cover);
    await tester.pumpWidget(app(second));
    expect(
      tester.widget<AppNetworkImage>(find.byType(AppNetworkImage)).cacheManager,
      same(second),
    );
    expect(
      PictureCache(manager: first, child: const SizedBox()).updateShouldNotify(
        PictureCache(manager: first, child: const SizedBox()),
      ),
      isFalse,
    );
  });
}
