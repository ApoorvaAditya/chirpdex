# Environment config

One file per environment, passed at build/run time:

```bash
fvm flutter run --dart-define-from-file=config/development.json
fvm flutter build web --dart-define-from-file=config/production.json
```

Values are compiled into the app binary. **They are not secret**: never put
API keys, tokens or passwords here. A Sentry DSN and public API URLs are fine.

| Key | Required | Meaning |
|-----|----------|---------|
| `APP_ENV` | yes (`development` when omitted) | `development`, `staging` or `production` |
| `API_BASE_URL` | staging/production | Absolute `http(s)` base URL of the backend |
| `SENTRY_DSN` | no | Empty disables crash reporting |
| `XENO_CANTO_API_KEY` | no | xeno-canto API key; without one the app shows no recordings |

`AppConfig.fromEnvironment()` validates these at startup; invalid config shows
the startup error screen instead of running with bad values.

## The xeno-canto key

Recordings come from xeno-canto, whose API needs a key from a xeno-canto
account (see the account page on xeno-canto.org). The key is compiled into
the app, so anyone with the app can dig it out: fine for personal use. Keep
it out of git: put it in `config/secrets.json`, which is ignored,

```json
{"XENO_CANTO_API_KEY": "your key"}
```

and pass that file too:

```bash
fvm flutter run --dart-define-from-file=config/development.json \
  --dart-define-from-file=config/secrets.json
```

`API_BASE_URL` is the template's backend address. Chirpdex has no backend
yet, so it is not used.
