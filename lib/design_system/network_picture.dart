import 'package:app_core/app_core.dart';
import 'package:app_network_images/app_network_images.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:material_ui/material_ui.dart';

/// Chooses the disk cache that [NetworkPicture]s below it use. Without one
/// they use the default cache; tests put one here that never touches the
/// network or the disk.
class PictureCache extends InheritedWidget {
  /// Puts [manager] above [child].
  const new({required this.manager, required super.child, super.key});

  /// The cache [NetworkPicture]s below use.
  final BaseCacheManager manager;

  /// The nearest cache above [context], if any.
  static BaseCacheManager? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PictureCache>()?.manager;

  @override
  bool updateShouldNotify(PictureCache oldWidget) =>
      manager != oldWidget.manager;
}

/// A picture from the network (a bird photo, a sonogram), cached on disk,
/// with a themed placeholder and error state.
class NetworkPicture extends StatelessWidget {
  /// Creates the picture.
  const new({
    required this.url,
    required this.semantics,
    this.fit = BoxFit.cover,
    this.height,
    super.key,
  });

  /// Where the picture is.
  final HttpUrl url;

  /// How screen readers treat it.
  final ImageSemantics semantics;

  /// How it fills its box.
  final BoxFit fit;

  /// Its height, when the box does not set one.
  final double? height;

  @override
  Widget build(BuildContext context) => AppNetworkImage(
    url: url,
    semantics: semantics,
    fit: fit,
    height: height,
    width: double.infinity,
    cacheManager: PictureCache.of(context),
  );
}
