# Install guide — HiFi-WP WordPress AI agents plugin

## Prerequisites

- WordPress **6.2+**, PHP **7.4+**
- A **[HiFi-WP account](https://wp.hifibots.com)** (free tier available)
- API key + Site ID from **Profile → Connections** (or site setup wizard)

Optional:

- **Advanced Custom Fields (ACF)** — for agent-driven field groups
- **Custom Post Type UI** — if you prefer CPT UI mode in plugin settings
- **Research Clips** Chrome extension — for clip → batch publish workflows

---

## WordPress AI agents plugin

### 1. Download

- **Recommended:** [wp.hifibots.com/downloads](https://wp.hifibots.com/downloads) → HiFi-WP Publisher / HiFiBots AI Agents
- **GitHub:** [latest WordPress AI agents release](https://github.com/augmentableai/hifi-wp-wordpress-ai-agents/releases/latest)

### 2. Upload & activate

1. wp-admin → **Plugins → Add New → Upload Plugin**
2. Choose the `.zip` file
3. **Activate** HiFiBots AI Agents
4. **Deactivate** legacy HiFi-WP Publisher and HiFi-WP Chat SSO plugins if installed

### 3. Connect

1. **Settings → HiFiBots AI Agents → Connection**
2. Paste **API key** and **Site ID**
3. Click **Save Changes** — connection verifies automatically (up to ~60s on cold start)
4. Optional: click **Test Connection** for an immediate re-check

### 4. Enable features

| Tab | Enable when… |
| --- | --- |
| **Chatbot & AI Agent** | Plan includes onsite chat; configure bubble styling |
| **Riverstep Inline Editor** | Plan includes front-end editing |
| **Custom Post Type Plugin** | Agents will auto-create CPTs/ACF — pick CPT UI or ACF mode |

---

## Research Clips extension (optional)

1. Download from [wp.hifibots.com/downloads/research-clips](https://wp.hifibots.com/downloads/research-clips)
2. Unzip → `chrome://extensions` → Developer mode → **Load unpacked**
3. Open side panel → paste the same API key as WordPress
4. Clip pages into collections; run batch publish agents from the dashboard

---

## Local development overrides

In `wp-config.php`:

```php
define( 'HFBOTS_V3_API_BASE', 'http://127.0.0.1:8000' );
define( 'HFBOTS_V3_APP_BASE', 'http://localhost:5173' );
```

See plugin header in `hifibots-ai-agents.php` for all constants.

---

## Verify install

```bash
curl -s "https://YOUR-SITE/wp-json/hifi-wp/v1/ping"
```

Should return JSON with plugin version when active.

---

## Next steps

- [WORKFLOW.md](WORKFLOW.md) — publishing, chatbot, Riverstep workflows
- [agents-and-value.md](../docs/agents-and-value.md) — agent requirements
