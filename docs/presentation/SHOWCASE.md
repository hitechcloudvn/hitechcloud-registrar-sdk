<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Registrar SDK"></p>

# HiTechCloud Registrar SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Registrar API for resellers: search, register, transfer and renew domains from code.

Download: [PowerPoint](hitechcloud-registrar-sdk-en.pptx) · [PDF](hitechcloud-registrar-sdk-en.pdf)

## Sell domains without double orders

| Before | With this project |
| --- | --- |
| A retry after a timeout may register the name twice | Orders need an Idempotency-Key, so a retry is safe |
| Transfers are followed by refreshing a web page | Signed webhooks or the poll queue report every change |
| Request code is copied from a wiki page and slowly diverges | A tested client per language, all generated from the same manifest |
| A 429 answer stops the whole script | The client waits for Retry-After and tries again, up to 3 times |

## The registrar functions

<img src="images/features-en.png" alt="Check and quote; Orders; Name management; DNS and DNSSEC; Server and mobile languages; Careful retries">

## Registering a name for a customer

<img src="images/flow-en.png" alt="Check → Quote → Register → Follow">

## Inside this repository

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 51 endpoints |
| Endpoint groups: 10 | system, catalog, locations, domains, orders and more |
| Webhook helpers | Verify the signature of a delivery on the raw body, in every language |
| hitechcloud-registrar-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## Set up and make the first call

1. Ask for an API key with a support ticket and send your server IPs
2. Install the package for your language, see the Install table
3. Set the environment variables shown below
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/registrar-sdk
cargo add hitechcloud-registrar

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-registrar-sdk
pip install "git+https://$REPO@v0.2.0#subdirectory=python"
go get $REPO/go@v0.2.0

export HITECHCLOUD_REGISTRAR_KEY=...
```

## Know this first

- **Orders are charged.** Register, transfer, renew and restore use your reseller balance
- **.vn needs a dossier.** Registrant documents are required by VNNIC rules before the name is active
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-registrar-sdk-en.pdf)
