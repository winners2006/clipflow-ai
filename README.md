# ClipFlow AI — TikTok App Website

Static site for TikTok Developer app registration.

## Live URLs (after deploy)

| Purpose | URL |
|---------|-----|
| Website | `https://winners2006.github.io/clipflow-ai/` |
| Privacy Policy | `https://winners2006.github.io/clipflow-ai/privacy.html` |
| Terms of Service | `https://winners2006.github.io/clipflow-ai/terms.html` |

## Quick deploy (recommended)

1. Create **public** empty repo: [github.com/new?name=clipflow-ai](https://github.com/new?name=clipflow-ai)
2. Run:

```bash
chmod +x deploy.sh
./deploy.sh
```

3. Enable GitHub Pages: [clipflow-ai/settings/pages](https://github.com/winners2006/clipflow-ai/settings/pages)
   - Source: **Deploy from branch**
   - Branch: **main**, folder **/ (root)**

## TikTok URL verification

1. [TikTok Developer Portal](https://developers.tiktok.com/apps) → your app → **URL properties**
2. Choose **URL prefix verification**
3. Enter: `https://winners2006.github.io/clipflow-ai/`
4. Download TikTok signature file → place in this folder (root)
5. Run `./deploy.sh` again

## TikTok app form fields

- **Website URL:** `https://winners2006.github.io/clipflow-ai/`
- **Privacy Policy URL:** `https://winners2006.github.io/clipflow-ai/privacy.html`
- **Terms of Service URL:** `https://winners2006.github.io/clipflow-ai/terms.html`
- **Redirect URI (n8n):** `https://winners2006.app.n8n.cloud/rest/oauth2-credential/callback`

## Local preview

```bash
python3 -m http.server 8080
```

Open http://localhost:8080
