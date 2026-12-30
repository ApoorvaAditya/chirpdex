import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'media_apis.g.dart';

/// xeno-canto's recordings API, version 3 (generated: `media_apis.g.dart`).
/// Every request needs a key.
///
/// The clients answer the decoded JSON as it came; the repositories check
/// its shape entry by entry, so one bad entry never spoils the rest.
@RestApi(baseUrl: 'https://xeno-canto.org/api/3')
abstract class XenoCantoApi {
  /// Creates the client on top of the public-API [dio].
  factory(Dio dio) = _XenoCantoApi;

  /// `GET /recordings?query=<query>&key=<key>&per_page=<perPage>`.
  @GET('/recordings')
  Future<dynamic> recordings(
    @Query('query') String query,
    @Query('key') String key,
    @Query('per_page') int perPage,
  );
}

/// iNaturalist's taxa API (generated: `media_apis.g.dart`). No key needed.
@RestApi(baseUrl: 'https://api.inaturalist.org/v1')
abstract class INaturalistApi {
  /// Creates the client on top of the public-API [dio].
  factory(Dio dio) = _INaturalistApi;

  /// `GET /taxa?q=<name>&rank=species&is_active=true`: taxa whose name
  /// matches, each with its default photo.
  @GET('/taxa')
  Future<dynamic> searchTaxa(
    @Query('q') String name, {
    @Query('rank') String rank = 'species',
    @Query('is_active') bool active = true,
    @Query('per_page') int perPage = 10,
  });

  /// `GET /taxa/<id>`: one taxon with all of its photos.
  @GET('/taxa/{id}')
  Future<dynamic> taxon(@Path('id') int id);
}

/// Wikipedia's REST API (generated: `media_apis.g.dart`). No key needed.
@RestApi(baseUrl: 'https://en.wikipedia.org/api/rest_v1')
abstract class WikipediaApi {
  /// Creates the client on top of the public-API [dio].
  factory(Dio dio) = _WikipediaApi;

  /// `GET /page/summary/<title>`: the opening of an article. Redirects
  /// (such as from a scientific name to the article) are followed.
  @GET('/page/summary/{title}')
  Future<dynamic> summary(@Path('title') String title);
}
