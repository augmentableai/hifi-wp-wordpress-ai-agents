# Agent workflows — WordPress AI agents plugin

Common paths after the plugin is connected.

---

## Publish-only (REST + optional plugin)

**Goal:** Agents create/update posts from the dashboard.

1. Connect site in HiFi-WP (URL + app password *or* plugin with API key)
2. Ensure target CPT exists (or let agents create via plugin routes)
3. Run content generation / batch publish agents

**Plugin adds:** media sideload, block engine, CTA rendering, instant RAG sync.

---

## Full site launch

**Goal:** Chatbot + schema + publishing in one flow.

1. Install & connect plugin ([INSTALL.md](INSTALL.md))
2. Enable **Chatbot** and **Riverstep** if entitled
3. Run **Site Launch Manager** or CPT/ACF creator agents
4. Publish initial content; RAG hooks index automatically

---

## Research Clips → WordPress

**Goal:** Clip web research → batch publish to site.

1. Install Research Clips extension
2. Clip into a named collection
3. Run **Chrome Extension Batch** / blog poster pipeline from dashboard
4. Plugin handles media, CTAs, and affiliate tags on the live post

---

## Onsite chatbot

**Goal:** Visitors chat with AI trained on your content.

1. Plugin → **Chatbot & AI Agent** → enable onsite bubble
2. Configure post types / taxonomies for RAG in dashboard
3. Publish content — plugin sends RAG events on save
4. Test bubble on a public page

---

## Riverstep inline editing

**Goal:** Edit published pages on the front end.

1. Plugin → **Riverstep** tab → enable
2. Visit a published post while logged in as editor/admin
3. Use Riverstep toolbar for block-level edits
4. Optional: AI assist via entitled agents

---

## Monetization

**Goal:** Cloaked affiliate links + CTA forms + click tracking.

1. Requires plugin (`cta_affiliates_and_monetization_agent`)
2. Agents insert CTA shortcodes / affiliate links during publish
3. Plugin renders forms and `/go/{slug}` redirects
4. Enable **Outbound Click Analytics** only if you want click beacons (opt-in)

---

## Related docs

- [agents-and-value.md](../docs/agents-and-value.md)
- [use-cases.md](../docs/use-cases.md)
- [faq.md](../docs/faq.md)
