use anyhow::Result;
use ashpd::url::Url;
#[tokio::main]
async fn main() -> Result<()> {
    let uri = Url::parse("https://google.com")?;
    let _ = ashpd::desktop::open_uri::OpenFileRequest::default()
        .activation_token(None)
        .send_uri(&uri)
        .await?;
    Ok(())
}
