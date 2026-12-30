// Turns the IOC World Bird List into `assets/taxonomy/birds.json`, the bird
// list the app bundles (see docs/bird-data.md).
//
// Download the master list from worldbirdnames.org (CC BY 4.0), save it as
// CSV from any spreadsheet app, then run:
//   fvm dart run tool/import_ioc_list.dart <master list.csv> [IOC version]
//
// Columns are found by their headings, so both layouts work:
// - one row per species, with family and species columns ("Family
//   (Scientific)", "Family (English)", "Genus", "Species (Scientific)",
//   "Species (English)", or "Scientific name" and "English name");
// - the master list's ranked rows ("Rank", "Scientific Name", "English
//   Name"), where Order, Family, Genus and Species rows follow each other.
// Extinct species (an "Extinct" column that is not empty, or a name with †)
// and subspecies are left out. Families and species keep the list's order,
// which sets the dex numbers.
import 'dart:convert';
import 'dart:io';

Future<void> main(List<String> args) async {
  if (args.isEmpty) {
    stderr.writeln(
      'Usage: dart run tool/import_ioc_list.dart <list.csv> [version]',
    );
    exitCode = 64;
    return;
  }
  final result = convertIocCsv(
    File(args[0]).readAsStringSync(),
    version: args.length > 1 ? args[1] : 'unknown',
  );
  switch (result) {
    case ImportError(:final message):
      stderr.writeln(message);
      exitCode = 1;
    case ImportDone(:final json, :final families, :final species):
      File('assets/taxonomy/birds.json').writeAsStringSync(
        '${const JsonEncoder.withIndent(' ').convert(json)}\n',
      );
      stdout.writeln('Wrote $families families and $species species.');
  }
}

/// What [convertIocCsv] produced.
sealed class ImportResult {
  const new();
}

/// The list could not be converted.
final class ImportError extends ImportResult {
  /// Says what is wrong.
  const new(this.message);

  /// What is wrong, for the person running the tool.
  final String message;
}

/// The converted file.
final class ImportDone extends ImportResult {
  /// The file's content and its counts.
  const new(this.json, this.families, this.species);

  /// The content of `birds.json`.
  final Map<String, Object> json;

  /// How many families it lists.
  final int families;

  /// How many species it lists.
  final int species;
}

/// Converts the CSV text of the IOC list.
ImportResult convertIocCsv(String csv, {String version = 'unknown'}) {
  final rows = parseCsv(csv);
  if (rows.isEmpty) return const ImportError('The file is empty.');
  final headers = [for (final h in rows.first) h.trim().toLowerCase()];
  int? column(List<String> names) {
    for (final name in names) {
      final i = headers.indexOf(name);
      if (i >= 0) return i;
    }
    return null;
  }

  final rank = column(['rank']);
  final extinct = column(['extinct']);
  final families = <String, String>{};
  final species = <Map<String, Object>>[];
  String cell(List<String> row, int? i) =>
      i == null || i >= row.length ? '' : row[i].trim();
  bool gone(List<String> row, String name) =>
      cell(row, extinct).isNotEmpty || name.contains('†');
  void add(String family, String english, String scientific, String name) {
    final clean = scientific.replaceAll('†', '').trim();
    if (clean.split(' ').length != 2 || name.isEmpty) return;
    final number = families.keys.toList().indexOf(family) + 1;
    species.add({'family': number, 'scientific': clean, 'english': name});
  }

  if (rank != null) {
    final scientific = column(['scientific name', 'scientific']);
    final english = column(['english name', 'english']);
    if (scientific == null || english == null) {
      return ImportError(
        'Missing "Scientific Name" or "English Name" in: '
        '${rows.first.join(', ')}',
      );
    }
    var family = '';
    var genus = '';
    for (final row in rows.skip(1)) {
      final name = cell(row, scientific);
      switch (cell(row, rank).toLowerCase()) {
        case 'family':
          family = name;
          families.putIfAbsent(family, () => cell(row, english));
        case 'genus':
          genus = name;
        case 'species' when family.isNotEmpty && !gone(row, name):
          add(
            family,
            families[family] ?? '',
            name.contains(' ') ? name : '$genus $name',
            cell(row, english),
          );
      }
    }
  } else {
    final familyName = column([
      'family (scientific)',
      'family scientific',
      'family',
    ]);
    final familyEnglish = column(['family (english)', 'family english']);
    final genus = column(['genus']);
    final scientific = column([
      'species (scientific)',
      'scientific name',
      'species scientific',
      'species',
    ]);
    final english = column([
      'species (english)',
      'english name',
      'species english',
    ]);
    if (familyName == null || scientific == null || english == null) {
      return ImportError(
        'Missing a family, scientific name or English name '
        'column in: ${rows.first.join(', ')}',
      );
    }
    for (final row in rows.skip(1)) {
      final family = cell(row, familyName);
      final name = cell(row, scientific);
      if (family.isEmpty || name.isEmpty || gone(row, name)) continue;
      families.putIfAbsent(family, () => cell(row, familyEnglish));
      add(
        family,
        families[family] ?? '',
        name.contains(' ') ? name : '${cell(row, genus)} $name',
        cell(row, english),
      );
    }
  }
  if (species.isEmpty) return const ImportError('No species found.');
  return ImportDone(
    {
      'schemaVersion': 1,
      'source': 'IOC World Bird List $version (CC BY 4.0), worldbirdnames.org',
      'sample': false,
      'families': [
        for (final MapEntry(:key, :value) in families.entries)
          {'scientific': key, 'english': value.isEmpty ? key : value},
      ],
      'species': species,
    },
    families.length,
    species.length,
  );
}

/// The rows of [text], CSV as spreadsheet apps write it: commas, quotes
/// around fields that hold commas, quotes or line breaks, doubled quotes.
List<List<String>> parseCsv(String text) {
  final rows = <List<String>>[];
  var row = <String>[];
  final field = StringBuffer();
  var quoted = false;
  final source = text.startsWith('\uFEFF') ? text.substring(1) : text;
  for (var i = 0; i < source.length; i++) {
    final c = source[i];
    if (quoted) {
      if (c == '"' && i + 1 < source.length && source[i + 1] == '"') {
        field.write('"');
        i++;
      } else if (c == '"') {
        quoted = false;
      } else {
        field.write(c);
      }
    } else if (c == '"') {
      quoted = true;
    } else if (c == ',') {
      row.add(field.toString());
      field.clear();
    } else if (c == '\n' || c == '\r') {
      if (c == '\r' && i + 1 < source.length && source[i + 1] == '\n') i++;
      row.add(field.toString());
      field.clear();
      if (row.any((f) => f.isNotEmpty)) rows.add(row);
      row = <String>[];
    } else {
      field.write(c);
    }
  }
  row.add(field.toString());
  if (row.any((f) => f.isNotEmpty)) rows.add(row);
  return rows;
}
