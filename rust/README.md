# hitechcloud-registrar (Rust)

Official Rust SDK for HiTechCloud Registrar. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-registrar = { git = "https://github.com/hitechcloudvn/hitechcloud-registrar-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_registrar::{Client, Options};

# async fn run() -> Result<(), hitechcloud_registrar::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_REGISTRAR_URL, HITECHCLOUD_REGISTRAR_KEY
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
