# Bird data

## The bird list

`assets/taxonomy/birds.json` lists every family and species the app knows,
in taxonomic order. It is bundled, so search and browsing work offline and
instantly.

```json
{
  "schemaVersion": 1,
  "source": "IOC World Bird List 15.1 (CC BY 4.0), worldbirdnames.org",
  "sample": false,
  "families": [
    {"scientific": "Strigidae", "english": "Owls"}
  ],
  "species": [
    {"family": 1, "scientific": "Bubo virginianus", "english": "Great Horned Owl"}
  ]
}
```

- A family's **number** is its place in `families`, counting from 1. It also
  picks the family's colour (24 hues, stepping by 7).
- A species' **dex number** is its place in `species`, counting from 1.
  `family` is the family's number.
- A species with a bad field is left out and logged; the others keep their
  numbers. A family with a bad field makes the whole file unusable, because
  the species point into the family list.

**The file in the repository is a sample**: 83 species in 38 families, in
IOC order, so the app can be built and tried. Replace it with the full list:

1. Download the IOC master list from worldbirdnames.org and save it as CSV.
2. `fvm dart run tool/import_ioc_list.dart <master list.csv> 15.1`
3. Check the counts it prints, run the tests, commit the new file.

The importer finds its columns by their headings and leaves out extinct
species and subspecies.

Dex numbers can move between IOC versions (species are split and lumped).
Store anything the user saves by scientific name, never by dex number.

## Media, called straight from the app

| What | Source | Notes |
|------|--------|-------|
| Recordings, types, ratings, sonograms | xeno-canto API v3 | Needs a key (`XENO_CANTO_API_KEY`, see `config/README.md`). Recordings are sorted into songs, calls and other sounds by their `type`, best rated first. The credit line (recordist, licence, XC number) is shown as the licences ask. |
| Photos | iNaturalist taxa API | No key. Only Creative Commons photos, with the photographer's credit. The taxon's default photo when it qualifies, otherwise its first photo that does. |
| Description | Wikipedia REST summary | No key. Looked up by scientific name, which redirects to the article. Shown with "From Wikipedia · CC BY-SA". |

Without a key, the bird page says that recordings need one; photos and
descriptions still load.

Things to check before relying on the web build: whether each API answers a
browser's cross-origin requests (CORS), and whether the image hosts do.
