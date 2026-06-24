# HiFi-WP — WordPress Plugin

**Connect your WordPress site to [HiFi-WP](https://wp.hifibots.com) — AI agents, onsite chatbot, Riverstep inline editing, and agent publishing from your dashboard.**

[![HiFi-WP](https://img.shields.io/badge/HiFi--WP-wp.hifibots.com-2563eb?style=for-the-badge)](https://wp.hifibots.com)
[![WordPress plugin](https://img.shields.io/badge/WordPress-Plugin-21759b?style=for-the-badge)](https://wordpress.org/plugins/)
[![License: GPLv2](https://img.shields.io/badge/License-GPLv2-green?style=for-the-badge)](LICENSE)
[![Version](https://img.shields.io/badge/version-3.0.2-blue?style=for-the-badge)](https://github.com/augmentableai/hifi-wp-wordpress-plugin/releases)

> **HiFi-WP by [Augmentable.ai](https://augmentable.ai)** — official WordPress companion for the HiFi-WP agent platform.  
> **Publish** AI content · **Chat** with visitors using your indexed site · **Edit** on the live page with Riverstep · **Monetize** with cloaked links and CTA forms.

**Brand:** HiFi-WP by [Augmentable.ai](https://augmentable.ai)  
**Home:** [wp.hifibots.com](https://wp.hifibots.com) · **Downloads:** [wp.hifibots.com/downloads](https://wp.hifibots.com/downloads) · **Privacy:** [wp.hifibots.com/privacy](https://wp.hifibots.com/privacy) · **Terms:** [wp.hifibots.com/terms](https://wp.hifibots.com/terms)

---

## What is HiFi-WP?

**[HiFi-WP](https://wp.hifibots.com)** is an agent platform for WordPress site owners and agencies — not a generic page builder or a chat widget bolt-on.

| Layer | What it does |
| --- | --- |
| **Agent workspace** | Run publishing, research, SEO, and batch pipelines from [wp.hifibots.com](https://wp.hifibots.com) |
| **Live site integration** | This plugin connects wp-admin and your public site to those agents |
| **Visitor-facing AI** | Onsite chatbot, instant RAG sync, Riverstep inline editor, monetization tools |

**This plugin** is the bridge between **WordPress** (where content lives) and **HiFi-WP cloud agents** (where AI work runs).

**→ [Install on wp.hifibots.com/downloads](https://wp.hifibots.com/downloads)** · [Agents & value guide](docs/agents-and-value.md)

→ [About HiFi-WP](docs/about-hifi-wp.md) · [Use cases](docs/use-cases.md) · [FAQ](docs/faq.md)

---

## Why install this plugin?

App passwords + core REST can push posts. **The plugin unlocks the product:**

| You want to… | HiFi-WP + this plugin gives you… |
| --- | --- |
| Onsite chatbot trained on your content | Floating widget + page context + entitlement gating |
| Fresh chatbot index when you publish | Instant RAG hooks on save (not just nightly crawl) |
| Edit on the live page | **Riverstep** inline editor with AI-assisted block edits |
| Agent-driven CPT/ACF setup | `/hifi-wp/v1/cpt/register` and `/acf/register` routes |
| Research → publish pipelines | Media sideload, CTA forms, affiliate cloaking on the live site |
| Reliable ACF indexing | Complete field reads regardless of REST exposure settings |

See [docs/agents-and-value.md](docs/agents-and-value.md) for the full agent ↔ plugin matrix.

---

## Install

### From wp.hifibots.com/downloads (recommended)

1. Download the latest `.zip` from **[wp.hifibots.com/downloads](https://wp.hifibots.com/downloads)**
2. In wp-admin: **Plugins → Add New → Upload Plugin**
3. Activate **HiFiBots AI Agents**
4. Deactivate legacy HiFi-WP Publisher / Chat SSO plugins if present

### From this repo (manual / beta)

Download the latest release zip, or build one:

```powershell
./package-release.ps1
```

Upload `dist/hifibots-ai-agents-{version}.zip` via **Plugins → Add New → Upload**.

### WordPress.org (coming soon)

Official listing pending submission. Distribution slug: `hifi-wp-publisher` · Plugin folder: `hifibots-ai-agents`.

Requires a free **[HiFi-WP account](https://wp.hifibots.com)** and API key + Site ID from your dashboard.

---

## Quick start

1. **Sign up** at **[wp.hifibots.com](https://wp.hifibots.com)**
2. **Install & activate** this plugin
3. Open **Settings → HiFiBots AI Agents → Connection**
4. Enter your **API key** and **Site ID** → **Save Changes** (connection verifies automatically)
5. Enable features on other tabs: Chatbot, Riverstep editor, publisher tools

Optional: install **[Research Clips](https://wp.hifibots.com/downloads/research-clips)** Chrome extension for clip → publish pipelines.

---

## Features

### Connection & entitlements
- Unified settings: Connection, CPT plugin preference, Riverstep, Chatbot & AI Agent
- Automatic connection check (Test Connection optional)
- Plan-aware UI hints from backend entitlements

### Publishing & schema
- AI agent publishing to posts, pages, and custom post types
- Auto CPT and ACF field group creation (CPT UI or ACF mode)
- Media sideload for restrictive hosts
- Affiliate link creation and cloaked `/go/{slug}` redirects

### Visitor-facing
- Onsite chatbot bubble (RAG over your indexed content)
- Offsite / hosted AI agent launcher shortcode `[hifibots_chat]`
- CTA email-capture forms rendered in published content
- Opt-in outbound click analytics (off by default)

### Editorial
- **Riverstep** — edit Gutenberg blocks on the published front end
- AI-assisted block-level edits via agent tools
- Instant content indexing when watched post types change

Cloud AI inference, chat responses, batch publishing, and agent orchestration run in your **HiFi-WP workspace** — this plugin handles **WordPress ↔ cloud integration**.

---

## Configuration

Open **Settings → HiFiBots AI Agents** in wp-admin:

| Tab | Details |
| --- | --- |
| **Connection** | API key, Site ID, connection status, outbound click analytics toggle |
| **Custom Post Type Plugin** | CPT UI vs ACF mode for schema automation |
| **Riverstep Inline Editor** | Enable front-end editing for entitled plans |
| **Chatbot & AI Agent** | Onsite bubble, offsite launcher, widget styling |

Override API/app URLs in `wp-config.php` for local dev — see `hifibots-ai-agents.php` header comments.

---

## Repository layout

| Path | Purpose |
| --- | --- |
| `hifibots-ai-agents/` | **Public plugin package** (synced from monorepo gold copy) |
| `docs/` | Product context, FAQ, agent matrix |
| `skills/` | Agent workflow hub (links to HiFi-WP handbook resources) |
| `SYNC.md` | How to refresh this repo from the monorepo |
| `package-release.ps1` | Build a WordPress-ready `.zip` |

**Gold copy (development):** `backend/Wordpress/hifibots-ai-agents/` in the [wordpressgpt](https://github.com/augmentableai) monorepo. Edit there first; sync here for public releases.

---

## Privacy & data handling

- API key and Site ID stored in WordPress options on your server
- Content and visitor interactions sent to HiFi-WP services only when features are enabled — see `readme.txt` **External Services**
- No visitor click tracking unless you explicitly enable Outbound Click Analytics

Full policy: **[wp.hifibots.com/privacy](https://wp.hifibots.com/privacy)** · Terms: **[wp.hifibots.com/terms](https://wp.hifibots.com/terms)

---

## Links

| Resource | URL |
| --- | --- |
| **HiFi-WP home** | [wp.hifibots.com](https://wp.hifibots.com) |
| **Downloads (mirror)** | [wp.hifibots.com/downloads](https://wp.hifibots.com/downloads) |
| **Research Clips extension** | [wp.hifibots.com/downloads/research-clips](https://wp.hifibots.com/downloads/research-clips) |
| **What is HiFi-WP?** | [docs/about-hifi-wp.md](docs/about-hifi-wp.md) |
| **Agent ↔ plugin matrix** | [docs/agents-and-value.md](docs/agents-and-value.md) |
| **Skills & workflow hub** | [skills/README.md](skills/README.md) |
| **Support** | [arvind@augmentable.ai](mailto:arvind@augmentable.ai) |

---

## Keywords

WordPress plugin · HiFi-WP · HiFiBots · AI agents · chatbot · Riverstep · Augmentable.ai · wp.hifibots.com

---

## License

GPLv2 or later — see [LICENSE](LICENSE) and `hifibots-ai-agents/LICENSE.txt`.

**Current version:** `3.0.2` · Plugin slug: `hifibots-ai-agents` · Distribution slug: `hifi-wp-publisher`
