# HiFiBots AI Agents WordPress Plugin — Agent & Value Reference

**Audience:** HiFiBots engineers, agent authors, support, and WordPress.org reviewers.  
**Public repo:** [github.com/augmentableai/hifi-wp-wordpress-ai-agents](https://github.com/augmentableai/hifi-wp-wordpress-ai-agents)  
**WordPress AI agents plugin package:** `hifibots-ai-agents/` (slug: `hifibots-ai-agents`)  
**Account:** `hifi-wp` at [wp.hifibots.com](https://wp.hifibots.com)  
**Gold copy (monorepo):** `backend/Wordpress/hifibots-ai-agents/` — sync via [SYNC.md](../SYNC.md)

This document explains **what the plugin does**, **which backend agents depend on it**, and **why a site owner should install it** instead of relying on WordPress application passwords and core REST alone.

---

## Executive summary

The HiFiBots cloud platform can **publish posts to WordPress** using a site URL + application password + core `/wp/v2` REST API. That covers basic “push content to an already-configured site.”

The **HiFiBots AI Agents for WordPress** plugin is what turns a connected site into a **live AI surface**:

- On-page **chatbot** for visitors  
- **Instant knowledge sync** when content changes (RAG)  
- **Riverstep** inline editing on the published front end  
- **Zero-admin CPT/ACF provisioning** for agents  
- **Affiliate cloaking**, click tracking, and **CTA lead forms** on the live site  
- **Reliable media sideload** and **complete ACF reads** for indexing  

**Install the plugin when you want the product, not just a REST poster.**

---

## Plugin requirement legend

| Level | Meaning |
|---|---|
| **Required** | Feature is broken or unavailable without the plugin installed and configured (API key + Site ID where noted). |
| **Strongly recommended** | Technically possible without plugin (app password + manual WP setup), but degraded, incomplete, or fragile. |
| **Optional** | Agent works with app password + standard REST if the site is already configured (CPT exists, ACF REST-exposed, etc.). |
| **N/A** | Agent does not need WordPress plugin integration. |

---

## Plugin architecture (what lives where)

| Module / file | Responsibility | Key endpoints / hooks |
|---|---|---|
| `hifibots-ai-agents.php` | Settings UI, entitlements cache, **RAG event queue** | `save_post`, `transition_post_status`, `acf/save_post` → `POST /api/wordpress/rag-events`; entitlement fetch |
| `includes/module-chat.php` | **Onsite chat bubble**, offsite launcher, SSO token | `wp_footer`, `wp_ajax_wphb_sc2_get_token`, shortcode `[hifibots_chat]` |
| `includes/module-editor.php` | **Riverstep editor**, CPT/ACF REST, **block engine** | `/hifi-wp/v1/cpt/*`, `/acf/*`, `/blocks/*`, AJAX save handlers |
| `includes/module-publisher.php` | Ping, **media sideload**, affiliate link API | `/ping`, `/media/sideload`, `/media/upload`, `/affiliate/create-link` |
| `includes/module-cta-forms.php` | Inline email-capture forms on published posts | `POST /hifi-wp/v1/cta-form` (server-side API key proxy) |
| `includes/module-analytics.php` | Front-end monetization click beacon | `click-tracker.js` → backend track-event API |

**Health check:** `GET /wp-json/hifi-wp/v1/ping` (anonymous; backend uses this for capability detection).

**Connection settings (admin):** WordPress → **Settings → HiFiBots AI Agents** — API key, Site ID, feature toggles, Test Connection.

---

## RAG & chatbot — two different things

| Piece | User-visible behavior | Plugin needed? | Plugin part |
|---|---|---|---|
| **Chat widget** | Bubble on public pages; visitor chats with AI | **Required** | `module-chat.php` + `floating-widget.js` |
| **Chat auth & page context** | Site ID, page URL/title sent to backend | **Required** | Token AJAX + localized config |
| **Instant RAG sync** | Post save → chatbot knowledge updates quickly | **Required** | RAG hooks in main file → `rag-events` API |
| **Full RAG harvest** | Backend crawls all posts (scheduled/batch) | **Strongly recommended** | `/acf/values/{id}` for complete ACF indexing |
| **Hosted chat at wp.hifibots.com** | Chat in the web app, not on WP | **N/A** | No WordPress plugin for the UI |

The **WordPress RAG Chatbot** agent powers answers; the **plugin widget** is how visitors experience it on the site. **Instant indexing** is separate from the widget and also requires the plugin.

---

## Publishing — what needs the plugin vs app password

| Operation | Primary API | Plugin required? |
|---|---|---|
| Create/update post (title, content, status) | `POST /wp/v2/{cpt}` | **Optional** (app password) |
| Write ACF field values | `POST /acf/v3/{cpt}/{id}` | **Optional** (needs ACF + REST exposure on field groups) |
| Convert HTML → Gutenberg blocks | Backend Python (`html_to_gutenberg_blocks`) | **N/A** (runs in cloud before POST) |
| Precise single-block edit | `POST /hifi-wp/v1/blocks/{id}/edit` | **Required** |
| Create CPT | `POST /hifi-wp/v1/cpt/register` | **Required** for agent automation |
| Create ACF field group | `POST /hifi-wp/v1/acf/register` | **Required** for agent automation |
| Read all ACF values (any REST toggle) | `GET /hifi-wp/v1/acf/values/{id}` | **Required** for reliable indexing |
| Sideload images (strict hosts) | `POST /hifi-wp/v1/media/sideload` | **Strongly recommended** |

---

## Agent reference table

Agents listed below come from the HiFi-WP product entitlements library, plugin handshake mappings, and active batch pipelines. Agent IDs are stable handles used in subscriptions, orchestration, and `delegate_to_agent`.

| Agent ID | Display name (typical) | Plugin need | What the plugin enables | Why install (user value) |
|---|---|---|---|---|
| `wordpress_rag_chatbot` | WordPress RAG Chatbot | **Required** | Onsite bubble, page context, instant RAG hooks, entitlement gating in WP admin | Visitors get an AI assistant on the site that stays current when you publish |
| `wordpress_rag_agent` | WordPress RAG Agent | **Strongly recommended** | Complete ACF reads via `/acf/values`; instant delta sync via RAG events | Chat and search agents see **all** custom fields, not just REST-exposed ones |
| `wordpress_indexer_agent` | WordPress Indexer | **Strongly recommended** | Same as RAG: `acf/values` + post-change notifications | Knowledge base stays aligned with the live site without manual re-crawl |
| `riverstep_inline_editor` | Riverstep Inline Editor | **Required** | Front-end JS, block-path engine, AJAX save, AI assist config | Edit and AI-refine content **on the published page** without opening wp-admin |
| `create_cpt_acf_interactive` | Interactive CPT & ACF Creator | **Required** | `/cpt/register`, `/acf/register`, `/cpt/list`, `/acf/definitions` | Agents can **stand up schema** (post types + fields) without clicking through WP admin |
| `cpt_acf_fetcher_agent` | CPT & ACF Fetcher | **Strongly recommended** | `/acf/definitions`, `/cpt/list` — canonical schema for agents | Agents know exact field names/types before publishing; fewer failed posts |
| `acf_poster_agent` | ACF Poster | **Optional** | Block edits + media sideload when used; not required for basic POST + ACF REST | Full experience: Gutenberg blocks, images on strict hosts, precise updates |
| `chrome_extension_batch` | Batch / Blog Poster (Research Clips pipeline) | **Strongly recommended** | Media sideload, CTA form rendering, affiliate tags, optional block engine | End-to-end **research → publish → monetize** with images and CTAs that work on-site |
| `cta_affiliates_and_monetization_agent` | Affiliate & Monetization Advisor | **Required** (on-site execution) | `/go/{slug}` cloaking, click beacon, `/affiliate/create-link`, CTA form proxy | Monetized links and lead forms work on the **live site**, not just in the dashboard |
| `wordpress_admin_agent` | WordPress Admin Agent | **Optional** | Ping + custom routes when agents need more than core REST | Smoother automation for admin-style tasks beyond raw REST |
| `translation_agent` | Translation Agent | **Optional** | None for write path (uses `wp/v2` + `acf/v3`) | Plugin only helps if you also want widget/RAG/editor on translated content |
| `seo_optimization_agent` | SEO Optimization | **Optional** | None required; may read public URLs | SEO work is mostly cloud-side; plugin unrelated unless publishing results |
| `seo_preservation_agent` | SEO Preservation | **Optional** | None required | Migration/audit agent; REST sufficient for reads |
| `content_generation_agent` | Content Generation | **Optional** | Block engine + media if publishing through HiFiBots tools | Better publish quality with blocks/images when plugin present |
| `story_board_agent` | Story Board / Content Planning | **N/A** | — | Planning happens in HiFiBots app; no live WP dependency |
| `deep_research_agent` | Deep Research | **N/A** | — | Research is cloud-side; output may later publish via REST |
| `brand_voice_agent` | Brand Voice | **N/A** | — | Voice/rules live in HiFiBots; optional publish step uses REST |
| `clippy_notes_agent` | Clippy Notes | **Optional** | Same as poster agents when notes become posts | Notes → publish benefits from plugin media/blocks |
| `reddit_youtube_lore_agent` | Reddit / YouTube Lore | **N/A** | — | Curation in cloud; publish step is separate |
| `page_design_agent` | Page Design | **Optional** | Media sideload + blocks for designed layouts | Designed pages land better with plugin media pipeline |
| `editorial_calendar_agent` | Editorial Calendar / Content Scheduling | **Optional** | RAG hooks keep chatbot fresh after scheduled publishes | Scheduled posts trigger instant index when plugin installed |
| `topic_time_series_agent` | Topic Time Series / Live Coverage | **Optional** | RAG instant sync for fast-moving content | Live blogs stay searchable in chatbot without crawl delay |
| `multimedia_agent_video` | Multimedia (Video) | **Optional** | Media upload/sideload endpoints | Video posters/thumbnails embed reliably on strict hosts |
| `multimedia_agent_audio` | Multimedia (Audio) | **Optional** | Media endpoints | Same as video for audio assets |
| `migration_planning_agent` | Migration Planning | **Optional** | Schema read endpoints | Easier inventory of CPT/ACF before migration |
| `content_intelligence_researcher` | Content Intelligence Researcher | **N/A** | — | Research/orchestration in cloud |
| `site_launch_manager` | Site Launch Manager | **Strongly recommended** | Full stack: CPT/ACF setup, publish, widget, entitlements | One-shot “launch my site” flows need plugin for real WP integration |
| `creator_studio` | Creator Studio (thumbnails, hero, video) | **N/A** | — | Creative assets in HiFi-Creator account; separate from WP plugin |

### Pipeline agents (multi-stage, not separate agent IDs)

These run as **pipeline stages** under batch agents (typically `chrome_extension_batch` modes):

| Pipeline / prompt family | WordPress target | Plugin need | Plugin enables |
|---|---|---|---|
| `blog_poster_pipeline_wp` | Standard posts/pages | **Optional** | Media sideload, monetization CTAs if configured |
| `blog_poster_pipeline_wp_cpt` | Custom post types + ACF | **Strongly recommended** | CPT/ACF setup routes, ACF values for RAG, CTA forms |
| `blog_poster_agent_batch_cpt_acf_wordpress` | CPT + ACF batch publish | **Strongly recommended** | Same as CPT pipeline |
| Monetize stage (`stage1b_monetize`) | In-post CTAs & affiliate links | **Required** on site | CTA form shortcodes + `/go/` links rendered and tracked |

---

## Feature → plugin parts (quick lookup)

| User-facing feature | Plugin need | Must-have plugin parts |
|---|---|---|
| Connection + plan entitlements in WP admin | **Required** | Main file: options, `plugin-entitlements` fetch, settings page |
| Onsite chatbot bubble | **Required** | `module-chat.php`, `assets/js/floating-widget.js` |
| Offsite / hosted agent launcher button | **Required** | `module-chat.php`, shortcode, chat launcher JS |
| Instant chatbot indexing | **Required** | Main file: RAG hooks + queue + flush to API |
| Full ACF in search/chat index | **Strongly recommended** | `module-editor.php`: `GET /acf/values/{id}` |
| Riverstep inline editor | **Required** | `module-editor.php`, `interactive-editor.js`, AJAX saves |
| Agent block-level edits | **Required** | `module-editor.php`: `/blocks/{id}`, `/blocks/{id}/edit` |
| AI publishing (create/update posts) | **Optional** | — (backend uses `wp/v2` + `acf/v3`) |
| Auto CPT creation | **Required** | `POST /hifi-wp/v1/cpt/register` (CPT UI or ACF post types) |
| Auto ACF field group creation | **Required** | `POST /hifi-wp/v1/acf/register` |
| Media sideload / tricky uploads | **Strongly recommended** | `module-publisher.php`: `/media/sideload`, `/media/upload` |
| Affiliate cloaked links (`/go/slug`) | **Required** | `module-publisher.php`: rewrites + redirect + create-link API |
| Click tracking on monetized links | **Required** | `module-analytics.php`: `click-tracker.js` |
| CTA email-capture forms in posts | **Required** | `module-cta-forms.php`: REST proxy + `cta-form.js` |
| Plugin detection from backend | **Required** | `GET /hifi-wp/v1/ping` |

---

## Why a user should install the plugin (positioning)

### Without the plugin (app password only)

A power user **can**:

- Connect a site in HiFiBots with URL + application password  
- Publish to an **existing** CPT via `/wp/v2`  
- Update ACF fields **if** field groups are REST-exposed  
- Run **batch** RAG harvests on a schedule (slower, may miss ACF)  

They **cannot** (or get a poor experience):

- Show a chatbot bubble on their site  
- Auto-update chatbot knowledge when they hit Publish  
- Edit content inline on the front end (Riverstep)  
- Let agents create CPTs and ACF schemas hands-free  
- Use cloaked affiliate links and on-page CTA forms  
- Dependably sideload images on restrictive hosts  
- Index all ACF fields regardless of REST settings  

### With the plugin (recommended default)

One install + API key + Site ID unlocks:

1. **Visitor-facing AI** — chat widget trained on their content  
2. **Always-fresh knowledge** — save post → index updates (not just nightly crawl)  
3. **Editorial velocity** — Riverstep + agent block edits without breaking layout  
4. **Site setup automation** — agents provision CPT/ACF, not just fill them  
5. **Monetization on the live site** — cloaked links, click analytics, lead capture  
6. **Operational reliability** — ping/capabilities, media sideload, complete ACF reads  

---

## Minimum install checklist (for agents to assume)

For **full** HiFi-WP agent coverage on a customer site:

- [ ] Install **HiFiBots AI Agents for WordPress** from WordPress.org (or zip)  
- [ ] Activate; deactivate legacy HiFi-WP Publisher / Chat SSO plugins if present  
- [ ] **Settings → HiFiBots AI Agents → Connection:** API key + Site ID → Save  
- [ ] Confirm **Test Connection** (allow up to ~90s on cold Cloud Run start)  
- [ ] Enable **Onsite Chatbot** on Chatbot tab (if plan includes `wordpress_rag_chatbot`)  
- [ ] Enable **Riverstep** on Editor tab (if plan includes `riverstep_inline_editor`)  
- [ ] Install **ACF** (and optionally **CPT UI**) if agents will create schema  
- [ ] Configure RAG scope in HiFiBots dashboard (post types, taxonomies)  

For **publish-only** workflows (no widget, no editor, pre-built CPT/ACF):

- App password on site profile may suffice  
- Plugin still recommended for media + ACF indexing + future features  

---

## Backend tools → plugin dependency

| Tool | Primary WordPress target | Plugin |
|---|---|---|
| `post_to_wordpress_tool` | `/wp/v2/{cpt}`, `/acf/v3/...` | Optional (Required for `edit_blocks` / `describe_blocks`) |
| `register_cpt_in_cptui_tool` | `/hifi-wp/v1/cpt/register` | **Required** |
| `create_acf_field_group_tool` | `/hifi-wp/v1/acf/register` | **Required** |
| `tool_wordpress_cpt_acf_fetcher` | `/hifi-wp/v1/acf/definitions/{cpt}` | Strongly recommended |
| Media pipeline upload tiers | `/hifi-wp/v1/media/sideload` → `/media/upload` → `/wp/v2/media` | Strongly recommended |
| Affiliate link creation | `/hifi-wp/v1/affiliate/create-link` | **Required** |
| RAG harvest (ACF) | `/hifi-wp/v1/acf/values/{id}` | Strongly recommended |
| RAG instant ingest | Plugin → `POST /api/wordpress/rag-events` | **Required** |
| Plugin capability probe | `/hifi-wp/v1/ping` | **Required** for feature detection |

---

## Entitlement handshake (plugin ↔ backend)

The plugin calls:

`GET /api/wordpress/plugin-entitlements`  
Headers: `X-HifiBots-Key`, `X-HifiBots-Site-ID`

Feature flags returned (UI hints; backend still enforces on runtime calls):

| Feature key | Gated agent (typical) | Plugin behavior |
|---|---|---|
| `chat`, `floating_widget`, `rag` | `wordpress_rag_chatbot` | Disables chatbot settings when not entitled |
| `editor` | `riverstep_inline_editor` | Hides Riverstep on front end when disabled |
| `affiliate_links` | `cta_affiliates_and_monetization_agent` | Affiliate features in publisher module |

Publisher, CPT/ACF, and some integration settings are intentionally **not** over-gated in WP admin; backend tools enforce entitlement on use.

---

## Related docs

- Plugin user readme: `hifibots-ai-agents/readme.txt`  
- V3 merge / entitlement design: `HIFI_WP_V3_MERGE_STUDY.md`  
- Agent list (legacy prompt index): `backend/PROMPTS/agent_list.md`  
- Entitlements seed: `backend/scripts/update_hifi_wp_entitlements.json`  

---

*Last updated: 2026-06-23 — reflects `hifibots-ai-agents` v3.0.2.*
