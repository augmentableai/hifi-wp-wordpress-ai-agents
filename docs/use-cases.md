# Use cases — HiFi-WP WordPress AI agents plugin

Scenarios where the plugin is the right integration path.

---

## Solo blogger with onsite AI

**You:** Publish articles and want visitors to ask questions against your archive.

**Setup:** Plugin + chatbot enabled + RAG scope for posts.

**Value:** Chat bubble on every page; index updates when you hit Publish.

---

## Agency managing client sites

**You:** Run content pipelines for multiple WordPress properties from one dashboard.

**Setup:** Plugin on each site; API key per site; batch agents for publishing.

**Value:** Reliable media sideload, CPT/ACF automation, entitlement checks in wp-admin.

---

## Research → publish pipeline

**You:** Clip competitor articles and industry news, then publish original posts.

**Setup:** Research Clips extension + plugin + Chrome Extension Batch agent.

**Value:** Clips land in collections; batch pipeline publishes with CTAs and images on strict hosts.

---

## Custom post type product sites

**You:** Agents publish to CPTs with ACF field groups you did not hand-build.

**Setup:** Plugin in ACF or CPT UI mode; `create_cpt_acf_interactive` agent.

**Value:** Agents register schema via `/hifi-wp/v1/cpt/register` and `/acf/register`.

---

## Monetized content / affiliate sites

**You:** Cloaked links, email capture CTAs, click tracking on live posts.

**Setup:** Plugin required; `cta_affiliates_and_monetization_agent` in pipeline.

**Value:** `/go/{slug}` redirects, CTA form proxy, optional click beacon.

---

## Editorial team with Riverstep

**You:** Editors refine AI drafts on the published page, not in wp-admin blocks.

**Setup:** Plugin Riverstep tab enabled; entitled plan.

**Value:** Block-accurate front-end edits + AI assist without layout breakage.

---

## Publish-only (minimal)

**You:** Pre-built CPT, REST-exposed ACF, no chatbot or editor.

**Setup:** App password may suffice; plugin still recommended for media + RAG.

**Value:** Upgrade path when you add chat or monetization later.

---

## Related

- [agents-and-value.md](agents-and-value.md) — agent requirement matrix
- [about-hifi-wp.md](about-hifi-wp.md)
- [skills/WORKFLOW.md](../skills/WORKFLOW.md)
