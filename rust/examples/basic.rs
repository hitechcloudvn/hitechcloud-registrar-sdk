//! Example: credentials come from `HITECHCLOUD_REGISTRAR_KEY`.
//! Run with `cargo run --example basic`.

use hitechcloud_registrar::{Client, Options};

#[tokio::main(flavor = "current_thread")]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client = Client::new(Options::default())?;
    let result = client.system().health().await?;
    println!("{result}");
    Ok(())
}
