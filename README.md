# HiFi-WP — WordPress AI Agents Plugin

**The official [WordPress AI agents](https://wp.hifibots.com) plugin for [HiFi-WP](https://wp.hifibots.com) — connect your site to cloud AI agents, onsite chatbot, Riverstep inline editing, and agent publishing.**

[![HiFi-WP](https://img.shields.io/badge/HiFi--WP-wp.hifibots.com-2563eb?style=for-the-badge)](https://wp.hifibots.com)
[![WordPress AI Agents](https://img.shields.io/badge/WordPress-AI%20Agents-21759b?style=for-the-badge)](https://github.com/augmentableai/hifi-wp-wordpress-ai-agents)
[![License: GPLv2](https://img.shields.io/badge/License-GPLv2-green?style=for-the-badge)](LICENSE)
[![Version](https://img.shields.io/badge/version-3.0.2-blue?style=for-the-badge)](https://github.com/augmentableai/hifi-wp-wordpress-ai-agents/releases)

> **HiFi-WP by [Augmentable.ai](https://augmentable.ai)** — official **WordPress AI agents plugin** for the HiFi-WP platform.  
> **Publish** with AI agents · **Chat** with visitors using your indexed site · **Edit** on the live page with Riverstep · **Monetize** with cloaked links and CTA forms.

**Brand:** HiFi-WP by [Augmentable.ai](https://augmentable.ai)  
**Home:** [wp.hifibots.com](https://wp.hifibots.com) · **WordPress AI agents download:** [wp.hifibots.com/downloads](https://wp.hifibots.com/downloads) · **Privacy:** [wp.hifibots.com/privacy](https://wp.hifibots.com/privacy) · **Terms:** [wp.hifibots.com/terms](https://wp.hifibots.com/terms)

**Repo:** [github.com/augmentableai/hifi-wp-wordpress-ai-agents](https://github.com/augmentableai/hifi-wp-wordpress-ai-agents)

---

## What is this WordPress AI agents plugin?

**[HiFi-WP](https://wp.hifibots.com)** is a **WordPress AI agents** platform for site owners and agencies — not a generic page builder or a chat widget bolt-on.

| Layer | What it does |
| --- | --- |
| **Agent workspace** | Run WordPress AI agents for publishing, research, SEO, and batch pipelines from [wp.hifibots.com](https://wp.hifibots.com) |
| **Live site integration** | This **WordPress AI agents plugin** connects wp-admin and your public site to those agents |
| **Visitor-facing AI** | Onsite chatbot, instant RAG sync, Riverstep inline editor, monetization tools |

**This repo** is the public home of the **HiFiBots AI Agents for WordPress** plugin — the bridge between **WordPress** (where content lives) and **HiFi-WP cloud AI agents** (where agentic work runs).

**→ [Install WordPress AI agents plugin](https://wp.hifibots.com/downloads)** · [When is the plugin needed?](docs/when-plugin-is-needed.md) · [Agents & value guide](docs/agents-and-value.md)

→ [About HiFi-WP](docs/about-hifi-wp.md) · [Use cases](docs/use-cases.md) · [FAQ](docs/faq.md)

---

## Why install the WordPress AI agents plugin?

App passwords + core REST can push posts. **The WordPress AI agents plugin unlocks the product:**

| You want to… | HiFi-WP WordPress AI agents gives you… |
| --- | --- |
| Onsite chatbot trained on your content | Floating widget + page context + entitlement gating |
| Fresh chatbot index when you publish | Instant RAG hooks on save (not just nightly crawl) |
| Edit on the live page | **Riverstep** inline editor with AI-assisted block edits |
| Agent-driven CPT/ACF setup | `/hifi-wp/v1/cpt/register` and `/acf/register` routes |
| Research → publish pipelines | Media sideload, CTA forms, affiliate cloaking on the live site |
| Reliable ACF indexing | Complete field reads regardless of REST exposure settings |

See [docs/agents-and-value.md](docs/agents-and-value.md) for the full **WordPress AI agents ↔ plugin** matrix.

---

## WordPress AI agents by workflow

Aligned with **[wp.hifibots.com/agents-v6](https://wp.hifibots.com/agents-v6)** — 13+ specialized WordPress AI agents across **5 workflow categories**. This connector plugin is what makes many of them work on your **live site** (chatbot, Riverstep, RAG sync, monetization, schema routes).

### 1. Content Planning & Structure
Build intelligent WordPress content strategy, structures, and schemas powered by CPTs and ACFs.

- **CPT & ACF Creator Agent** — brainstorm and create CPTs and ACFs for any topic
- **Brand Voice Agent** — set tone and visual style once; all publishing agents inherit it
- **Viral Breaking News & Live Coverage Agent** — multi-phase automated coverage campaigns
- **Keyword Planning & Content Scheduling Agent** — collaborative content calendars

### 2. Content Creation, Curation & AI Assisted Editing
Advanced content creation and publishing automation — conversation, not forms.

- **Quick Poster Agent** — publish structured, AI-enhanced posts in minutes
- **Social Media Lore Agent** — Reddit, YouTube, Twitter intelligence → WordPress posts
- **Inline Editor Agent (Riverstep)** — edit published content on the live page
- **Multi-Lingual Translation Agent** — 100+ languages, culturally adapted posts
- **Chrome Extension Batch Publisher** — Research Clips → batch publish pipeline

### 3. Content Monetization & Distribution
CTAs, affiliate programs, and campaigns your publishing agents read automatically.

- **CTA, Affiliates & Monetization Agent** — affiliate networks, internal CTAs, offer campaigns

### 4. WordPress RAG / Customer Support Chatbot
Knowledge retrieval and onsite AI support trained on your content.

- **WordPress RAG Chatbot Agent** — embeddable AI assistant with one shortcode

### 5. Creative & Multimedia AI Agents
Thumbnails, hero images, social cards, and video — styled to your brand.

- **Creator Studio** · **Video Composer**

**→ [Meet all WordPress AI agents](https://wp.hifibots.com/agents-v6)** · [How HiFi-WP works](https://wp.hifibots.com/how-it-works)

---

## Install

### From wp.hifibots.com/downloads (recommended)

1. Download the latest **WordPress AI agents** `.zip` from **[wp.hifibots.com/downloads](https://wp.hifibots.com/downloads)**
2. In wp-admin: **Plugins → Add New → Upload Plugin**
3. Activate **HiFiBots AI Agents**
4. Deactivate legacy HiFi-WP Publisher / Chat SSO plugins if present

### From this repo (manual / beta)

Download the [latest WordPress AI agents release](https://github.com/augmentableai/hifi-wp-wordpress-ai-agents/releases/latest), or build one:

```powershell
./package-release.ps1
```

Upload `dist/hifibots-ai-agents-{version}.zip` via **Plugins → Add New → Upload**.

### WordPress.org (coming soon)

Official **WordPress AI agents** directory listing pending submission. Distribution slug: `hifi-wp-publisher` · Plugin folder: `hifibots-ai-agents`.

Requires a free **[HiFi-WP account](https://wp.hifibots.com)** and API key + Site ID from your dashboard.

---

## Quick start

1. **Sign up** at **[wp.hifibots.com](https://wp.hifibots.com)**
2. **Install & activate** the WordPress AI agents plugin
3. Open **Settings → HiFiBots AI Agents → Connection**
4. Enter your **API key** and **Site ID** → **Save Changes** (connection verifies automatically)
5. Enable features on other tabs: Chatbot, Riverstep editor, WordPress AI agent publisher tools

Optional: install **[Research Clips](https://wp.hifibots.com/downloads/research-clips)** Chrome extension for clip → WordPress AI agents publish pipelines.

---

## WordPress AI agents features

### Connection & entitlements
- Unified settings: Connection, CPT plugin preference, Riverstep, Chatbot & AI Agent
- Automatic connection check (Test Connection optional)
- Plan-aware UI hints from backend entitlements

### Publishing & schema (WordPress AI agents)
- AI agent publishing to posts, pages, and custom post types
- Auto CPT and ACF field group creation (CPT UI or ACF mode)
- Media sideload for restrictive hosts
- Affiliate link creation and cloaked `/go/{slug}` redirects

### Visitor-facing AI agents
- Onsite chatbot bubble (RAG over your indexed content)
- Offsite / hosted AI agent launcher shortcode `[hifibots_chat]`
- CTA email-capture forms rendered in published content
- Opt-in outbound click analytics (off by default)

### Editorial
- **Riverstep** — edit Gutenberg blocks on the published front end
- AI-assisted block-level edits via WordPress AI agent tools
- Instant content indexing when watched post types change

Cloud AI inference, chat responses, batch publishing, and **WordPress AI agents** orchestration run in your **HiFi-WP workspace** — this plugin handles **WordPress ↔ cloud AI agents integration**.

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
| `hifibots-ai-agents/` | **WordPress AI agents plugin package** (synced from monorepo gold copy) |
| `docs/` | Product context, FAQ, WordPress AI agents matrix |
| `skills/` | Agent workflow hub (links to HiFi-WP handbook resources) |
| `SYNC.md` | How to refresh this repo from the monorepo |
| `package-release.ps1` | Build a WordPress-ready `.zip` |

**Gold copy (development):** `backend/Wordpress/hifibots-ai-agents/` in the wordpressgpt monorepo. Edit there first; sync here for public **WordPress AI agents** releases.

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
| **WordPress AI agents download** | [wp.hifibots.com/downloads](https://wp.hifibots.com/downloads) |
| **GitHub — WordPress AI agents plugin** | [github.com/augmentableai/hifi-wp-wordpress-ai-agents](https://github.com/augmentableai/hifi-wp-wordpress-ai-agents) |
| **Research Clips extension** | [wp.hifibots.com/downloads/research-clips](https://wp.hifibots.com/downloads/research-clips) |
| **What is HiFi-WP?** | [docs/about-hifi-wp.md](docs/about-hifi-wp.md) |
| **When plugin is needed?** | [docs/when-plugin-is-needed.md](docs/when-plugin-is-needed.md) |
| **WordPress AI agents matrix (engineering)** | [docs/agents-and-value.md](docs/agents-and-value.md) |
| **Skills & workflow hub** | [skills/README.md](skills/README.md) |
| **Support** | [arvind@augmentable.ai](mailto:arvind@augmentable.ai) |

---

## Keywords

WordPress AI agents · WordPress AI agents plugin · HiFi-WP · HiFiBots AI Agents · WordPress chatbot · Riverstep · agent publishing · Augmentable.ai · wp.hifibots.com · hifi-wp-wordpress-ai-agents

---

## License

GPLv2 or later — see [LICENSE](LICENSE) and `hifibots-ai-agents/LICENSE.txt`.

**Current version:** `3.0.2` · Plugin slug: `hifibots-ai-agents` · Distribution slug: `hifi-wp-publisher` · **WordPress AI agents plugin repo:** [hifi-wp-wordpress-ai-agents](https://github.com/augmentableai/hifi-wp-wordpress-ai-agents)
