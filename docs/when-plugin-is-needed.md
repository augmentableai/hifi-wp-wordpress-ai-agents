# When is the WordPress AI agents plugin needed?

**Install the connector when you want the product — not just a REST poster.**

Full engineering reference: [agents-and-value.md](agents-and-value.md)  
Agent catalog: [wp.hifibots.com/agents-v6](https://wp.hifibots.com/agents-v6)

---

## App password vs connector plugin

HiFi-WP **can** publish to WordPress with a site URL + application password + core `/wp/v2` REST. That covers basic “push content to an already-configured site.”

The **HiFiBots AI Agents for WordPress** connector turns the site into a **live AI surface**.

### With app password only, you can

- Connect a site and publish to an **existing** CPT
- Update ACF fields **if** field groups are REST-exposed
- Run **scheduled** batch RAG harvests (slower; may miss ACF fields)

### You cannot (or get a poor experience) without the plugin

- Show an **onsite chatbot** bubble to visitors
- **Auto-update chatbot knowledge** when you hit Publish
- **Edit on the live page** with Riverstep
- Let agents **create CPTs and ACF schemas** hands-free
- Render **cloaked affiliate links** and **on-page CTA forms**
- **Dependably sideload images** on restrictive hosts
- Index **all ACF fields** regardless of REST settings

### With the connector plugin (recommended)

1. **Visitor-facing AI** — chat widget trained on your content  
2. **Always-fresh knowledge** — save post → index updates  
3. **Editorial velocity** — Riverstep + block-level agent edits  
4. **Site setup automation** — agents provision CPT/ACF  
5. **Monetization on the live site** — cloaked links, CTAs, click analytics  
6. **Operational reliability** — ping/capabilities, media sideload, complete ACF reads  

---

## Plugin need by agents-v6 agent

| Agent | Plugin need | Why |
| --- | --- | --- |
| **CPT & ACF Creator Agent** | **Required** | Auto-registers CPTs/ACF via `/hifi-wp/v1` routes |
| **Brand Voice Agent** | Cloud only | Voice rules live in workspace; publish may use REST |
| **Viral Breaking News & Live Coverage Agent** | Optional | Plugin adds instant RAG for live coverage |
| **Keyword Planning & Content Scheduling Agent** | Optional | Plugin indexes scheduled posts for chatbot |
| **Quick Poster Agent** | Optional | REST publish works; plugin adds blocks + media sideload |
| **Social Media Lore Agent** | Optional | Curation in cloud; on-site monetization needs plugin |
| **Inline Editor Agent (Riverstep)** | **Required** | Front-end editor is 100% plugin-driven |
| **Multi-Lingual Translation Agent** | Optional | REST write path; plugin helps chat/RAG/editor |
| **Chrome Extension Batch Publisher** | **Recommended** | Research → publish → monetize on live site |
| **CTA, Affiliates & Monetization Agent** | **Required** | `/go/` links, CTAs, click tracking on published pages |
| **WordPress RAG Chatbot Agent** | **Required** | Bubble, page context, instant RAG hooks |
| **Creator Studio** | Cloud only | Assets generated in workspace |
| **Video Composer** | Optional | Media sideload helps embed on strict hosts |

Legend: **Required** · **Recommended** (strongly recommended) · **Optional** · **Cloud only** (N/A)

---

## Quick rule of thumb

| You want… | Install connector? |
| --- | --- |
| Onsite chatbot | **Yes** |
| Riverstep inline editing | **Yes** |
| Agents auto-create CPT/ACF | **Yes** |
| Affiliate links + CTA forms on live posts | **Yes** |
| Research Clips → batch publish with images + CTAs | **Yes** (recommended) |
| Occasional REST publish to existing schema | Optional (app password may suffice) |
| Brand voice / planning only in dashboard | Not required on site |

---

## Related

- [agents-and-value.md](agents-and-value.md) — full agent ID matrix, module architecture, entitlements  
- [about-hifi-wp.md](about-hifi-wp.md) — product overview  
- [wp.hifibots.com/how-it-works](https://wp.hifibots.com/how-it-works) — 4-step getting started  
