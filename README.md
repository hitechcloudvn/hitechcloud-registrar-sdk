<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Registrar SDK: Registrar API for resellers: search, register, transfer and renew domains from code"></p>

# HiTechCloud Registrar SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for the HiTechCloud Registrar API used by domain resellers and partners. It covers prices, orders, contacts, DNS, DNSSEC and a poll queue. You need an API key, issued through a support ticket with scopes and an IP allow-list. Names under .vn also need a registrant dossier.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-registrar-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-registrar-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="The registrar functions: Check and quote; Orders; Name management; DNS and DNSSEC; Server and mobile languages; Careful retries"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Check → Quote → Register → Follow"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-registrar-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-registrar-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://epp.hitechcloud.vn/v1` |
| Authentication | Bearer token: `hcr_<key_id>.<secret>` |
| Portal (keys, settings) | <https://my.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/ten-mien> |
| Products | [/ten-mien](https://hitechcloud.vn/ten-mien), [/tra-cuu-vong-doi-ten-mien-whois-ten-mien](https://hitechcloud.vn/tra-cuu-vong-doi-ten-mien-whois-ten-mien), [/bang-gia-dang-ky-ten-mien](https://hitechcloud.vn/bang-gia-dang-ky-ten-mien), [/bang-gia-ten-mien-quoc-te](https://hitechcloud.vn/bang-gia-ten-mien-quoc-te), [/bang-gia-ten-mien-vn](https://hitechcloud.vn/bang-gia-ten-mien-vn) |
| Laravel package | [hitechcloudvn/hitechcloud-registrar-laravel](https://github.com/hitechcloudvn/hitechcloud-registrar-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-registrar-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-registrar-sdk/releases/download/v0.2.0/hitechcloud-registrar-0.2.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-registrar @ git+https://github.com/hitechcloudvn/hitechcloud-registrar-sdk@v0.2.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-registrar-sdk/go@v0.2.0` |
| PHP 8.1+ | `composer require hitechcloud/registrar-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/registrar-sdk)) |
| Java 17+ | download `hitechcloud-registrar-0.2.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-registrar:0.2.0` once published) |
| C# / .NET 8 | download `HiTechCloud.Registrar.0.2.0.nupkg` from the release (`dotnet add package HiTechCloud.Registrar` once published) |
| Ruby 3.1+ | `gem "hitechcloud-registrar", git: "https://github.com/hitechcloudvn/hitechcloud-registrar-sdk", tag: "v0.2.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-registrar` ([crates.io](https://crates.io/crates/hitechcloud-registrar)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-registrar-kotlin:0.2.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-registrar-sdk.git", from: "0.2.0")`, product `HiTechCloudRegistrar` |
| Dart 3.3+ / Flutter | `hitechcloud_registrar: {git: {url: https://github.com/hitechcloudvn/hitechcloud-registrar-sdk.git, path: dart, ref: v0.2.0}}` (`dart pub add hitechcloud_registrar` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { Registrar } from "hitechcloud-registrar";

const client = new Registrar({ apiKey: process.env.HITECHCLOUD_REGISTRAR_KEY });
const result = await client.system.health();
```

**Python**

```python
from hitechcloud_registrar import Registrar

client = Registrar()  # reads HITECHCLOUD_REGISTRAR_* from the environment
result = client.system.health()
```

**Go**

```go
client, err := registrar.NewClient(registrar.Options{}) // reads HITECHCLOUD_REGISTRAR_*
result, err := client.System.Health(ctx)
```

**Kotlin**

```kotlin
val client = Registrar() // reads HITECHCLOUD_REGISTRAR_*
val result = client.system.health() // suspend
```

**Swift**

```swift
let client = try Registrar() // reads HITECHCLOUD_REGISTRAR_*
let result = try await client.system.health()
```

**Dart / Flutter**

```dart
final client = Registrar(); // reads HITECHCLOUD_REGISTRAR_*
final result = await client.system.health();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_REGISTRAR_URL` | Base URL (default `https://epp.hitechcloud.vn/v1`) |
| `HITECHCLOUD_REGISTRAR_KEY` | API key: `hcr_<key_id>.<secret>` |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Each key has scopes (`domains:read`, `domains:write`, `orders` and others) and an IP allow-list in CIDR form; calls from other addresses return `403`. Keys are issued by HiTechCloud on request through a support ticket. Paid operations need the `orders` scope.

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `system` | GET | `/health` | Service health (no authentication). |
| `system` | GET | `/whoami` | Identity, scopes and client scope of the calling API key. |
| `catalog` | GET | `/tlds` | TLDs on sale with VND sale prices (register/renew/transfer/restore by years) and rules. |
| `catalog` | POST | `/check` | Check availability for 1-50 domains (domains[] or sld + tlds[]); returns an array. |
| `catalog` | POST | `/quote` | Live price quote (read-only) for an operation and one or more term lengths. |
| `catalog` | GET | `/whois/{domain}` | WHOIS/RDAP lookup with personal data redacted. |
| `locations` | GET | `/locations/states` | Vietnamese provinces (administrative units v2) for .vn registrant profiles. |
| `locations` | GET | `/locations/wards` | Wards of a province (administrative units v2). |
| `domains` | GET | `/domains` | List domains visible to the key, with filters, sorting and pagination. |
| `domains` | GET | `/domains/{name}` | Domain detail. |
| `domains` | POST | `/domains/{name}/sync` | Refresh domain data from the upstream registry/provider. |
| `domains` | GET | `/domains/{name}/history` | Operations and audit history of a domain. |
| `domains` | GET | `/domains/{name}/vn-dossier` | Status of the VNNIC registrant dossier (.vn only): declaration, eKYC, sign/eKYC links, deadline. |
| `orders` | POST | `/domains/register` | Register a domain (paid). Requires scope orders and Idempotency-Key. 200 = completed, 202 = pending. **(real, billable or irreversible)** |
| `orders` | POST | `/domains/transfer` | Transfer a domain in (paid). Requires scope orders and Idempotency-Key. **(real, billable or irreversible)** |
| `orders` | POST | `/domains/{name}/renew` | Renew a domain (paid). Requires scope orders and Idempotency-Key; total term max 10 years. **(real, billable or irreversible)** |
| `orders` | POST | `/domains/{name}/restore` | Restore a domain in redemption (paid, RGP). Requires scope orders and Idempotency-Key. **(real, billable or irreversible)** |
| `lifecycle` | POST | `/domains/{name}/delete` | Request domain deletion (scope orders). 202 if queued for manual handling. **(real, billable or irreversible)** |
| `lifecycle` | GET | `/domains/{name}/transfer` | Status of a pending transfer (transfer query). |
| `lifecycle` | POST | `/domains/{name}/transfer/{action}` | Approve, reject or cancel a transfer; action = approve\|reject\|cancel. Reject needs an ICANN reason code. **(real, billable or irreversible)** |
| `lifecycle` | GET | `/domains/{name}/statuses` | Current EPP status flags split into client* /server*. |
| `lifecycle` | PUT | `/domains/{name}/statuses` | Add/remove client* flags (clientHold, clientUpdateProhibited, clientDeleteProhibited, clientRenewProhibited, clientTransferProhibited). |
| `lifecycle` | POST | `/domains/{name}/restore-report` | Submit an RGP restore report (RFC 3915) after a restore request (scope orders). |
| `manage` | GET | `/domains/{name}/nameservers` | Get nameservers. |
| `manage` | PUT | `/domains/{name}/nameservers` | Replace nameservers; in-bailiwick NS as host=IP[,IP] creates glue. |
| `manage` | GET | `/domains/{name}/contacts` | Get domain contacts (personal data masked). |
| `manage` | PUT | `/domains/{name}/contacts` | Update contacts (Change of Registrant: 60-day transfer lock unless opted out; email change triggers re-verification). |
| `manage` | GET | `/domains/{name}/epp-code` | Retrieve the EPP auth code (some providers only email it to the registrant). Needs write scope. |
| `manage` | POST | `/domains/{name}/epp-code/send` | Email the EPP code directly to the registrant (code not returned). |
| `manage` | POST | `/domains/{name}/verification/resend` | Resend the registrant verification email (max once per 10 minutes). |
| `manage` | GET | `/domains/{name}/lock` | Get transfer lock state. |
| `manage` | PUT | `/domains/{name}/lock` | Set transfer lock. |
| `manage` | PUT | `/domains/{name}/privacy` | Enable/disable WHOIS privacy. |
| `manage` | PUT | `/domains/{name}/autorenew` | Enable/disable auto-renew. |
| `dns` | GET | `/domains/{name}/dns` | DNS records hosted at the provider. |
| `dns` | PUT | `/domains/{name}/dns` | Replace the full DNS record set at the provider. Body is a JSON array of records. |
| `dns` | GET | `/domains/{name}/hosts` | List host objects (child nameservers/glue). |
| `dns` | POST | `/domains/{name}/hosts` | Create a host object with IPs. |
| `dns` | POST | `/domains/{name}/hosts/{host}` | Replace the IP set of a host (upsert). |
| `dns` | DELETE | `/domains/{name}/hosts/{host}` | Delete a host object. |
| `dns` | GET | `/domains/{name}/dnssec` | Get DS records. |
| `dns` | PUT | `/domains/{name}/dnssec` | Replace DS records (empty array disables DNSSEC). Body is a JSON array. |
| `dns` | GET | `/domains/{name}/dnssec/keys` | Get DNSSEC data as DNSKEY view. |
| `dns` | PUT | `/domains/{name}/dnssec/keys` | Submit DNSKEYs; server computes DS (SHA-256) and replaces DS at the registry. Body is a JSON array. |
| `contacts` | GET | `/contacts` | List standalone contact objects (EPP contact). |
| `contacts` | POST | `/contacts` | Create a contact object; .vn ID number/birthday stored encrypted. |
| `contacts` | GET | `/contacts/{id}` | Get a contact object (ID number masked). |
| `contacts` | PUT | `/contacts/{id}` | Update a contact object (full Contact body). |
| `contacts` | DELETE | `/contacts/{id}` | Soft-delete a contact object; refused if linked to a domain. |
| `poll` | GET | `/poll` | Unacknowledged event messages, oldest first (EPP poll req). epp_result 1300 = empty, 1301 = has messages. |
| `poll` | POST | `/poll/{id}/ack` | Acknowledge a poll message. |

Call any other path with the generic `request` method of each client.

## Webhooks

HiTechCloud Registrar signs every delivery in `X-Registrar-Signature` (timestamp in `X-Registrar-Timestamp`). Verify the **raw** request body before parsing it; every SDK exposes `verifyWebhook` / `verify_webhook` / `VerifyWebhook` and a boolean helper (constant-time comparison, timestamp tolerance 300 s).

Events: `domain.register`, `domain.transfer`, `domain.renew`, `domain.restore`, `domain.status_changed`, `domain.delete_requested`, `domain.delete`, `domain.nameservers`, `domain.contacts`, `domain.lock`, `domain.privacy`, `domain.dns`, `domain.dnssec`, `domain.host.upsert`, `domain.host.delete`, `domain.statuses`, `domain.transfer_approve`, `domain.transfer_reject`, `domain.transfer_cancel`, `domain.epp_code`, `domain.epp_code_send`, `domain.restore_report`, `operation.succeeded`.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error":{"code":"<code>","reason":"<reason|null>","message":"…","provider_code":null,"retryable":false}}`.

## Limits

The registrar API passes through upstream registry limits; check accepts at most 50 names per call (setting check.max_batch). RDAP: 60 requests/min/IP.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
