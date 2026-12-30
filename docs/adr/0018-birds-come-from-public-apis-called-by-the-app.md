# 18. Birds come from public APIs called by the app, the list is bundled

Status: accepted

## Context

Chirpdex covers the whole world, about 11,000 species, with recordings, photos and descriptions. Bundling that media would make the app gigabytes large, and running a backend to serve it is work and cost for a personal app. Search and browsing, on the other hand, must work instantly and offline.

## Decision

The list of species and families is a bundled data file, `assets/taxonomy/birds.json`, taken from the IOC World Bird List (CC BY 4.0) by `tool/import_ioc_list.dart`. A bird's dex number is its place in that list. Everything else comes straight from public APIs, called by the app on a `Dio` of its own that carries no session interceptors: recordings and sonograms from xeno-canto (version 3, which needs a key), photos from iNaturalist (only Creative Commons licences, credited), descriptions from Wikipedia. A bird page asks all three at once and fills in as each answers.

## Consequences

The app needs no server. A new IOC version means running the importer and shipping an update, and dex numbers can move when species are split or lumped, so favourites must be stored by scientific name, not by dex number. The xeno-canto key is compiled into the app; anyone with the app can extract it, which is fine for personal use and must be revisited before a public release. The web build depends on each API answering browser requests (CORS); this has to be checked on a real browser before web is relied on. Media is not saved yet: offline use comes with the Nest.
