# Optional secrets for release signing

| Secret | Purpose |
|--------|---------|
| `KEYSTORE_BASE64` | base64 of your .jks / .keystore |
| `KEYSTORE_PASSWORD` | store password |
| `KEY_ALIAS` | key alias |
| `KEY_PASSWORD` | key password |

Without these, unsigned release APK is still built and uploaded as artifact.
