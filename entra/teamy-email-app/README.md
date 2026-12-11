# `teamy-email` Entra App Registration

Owns the multi-tenant public-client Microsoft Entra application registration consumed by
[`teamy-email`](https://github.com/TeamDman/teamy-email) for read-only Microsoft 365
Graph (`Mail.Read` + `offline_access`) access via loopback PKCE (`http://localhost`).

## Relationship

- **Consumer repository:** https://github.com/TeamDman/teamy-email
- **Remote state key:** `entra/teamy-email-app.tfstate` in `personalcorestatefile/statefiles`

## Usage

After applying this root, pass the `application.client_id` output to `teamy-email`:

```pwsh
teamy-email probe m365 --client-id <CLIENT_ID>
# Or target a specific tenant directly:
teamy-email probe m365 --tenant queensu.ca --client-id <CLIENT_ID>
```
