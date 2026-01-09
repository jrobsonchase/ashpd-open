use std::env;

use anyhow::Result;
use ashpd::url::Url;

#[tokio::main]
async fn main() -> Result<()> {
    let uri = Url::parse(
        env::args()
            .nth(1)
            .unwrap_or_else(|| "https://google.com".into())
            .as_str(),
    )?;
    let _ = ashpd::desktop::open_uri::OpenFileRequest::default()
        .activation_token(None)
        .send_uri(&uri)
        .await?;
    Ok(())
}
