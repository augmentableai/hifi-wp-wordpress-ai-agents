# FAQ — HiFi-WP WordPress AI agents plugin

Quick answers about **[HiFi-WP](https://wp.hifibots.com)** and this plugin.

→ [About HiFi-WP](about-hifi-wp.md) · [Use cases](use-cases.md) · [Agents & value](agents-and-value.md) · [README](../README.md)

---

## General

### What is HiFi-WP?

[HiFi-WP](https://wp.hifibots.com) is an AI agent platform for WordPress site owners — publishing, chatbots, inline editing, and batch pipelines from a cloud workspace.

### What does this WordPress AI agents plugin do?

It connects your WordPress site to HiFi-WP: chat widget, instant RAG indexing, Riverstep editor, custom REST routes for CPT/ACF/media/affiliates, and entitlement-aware settings.

### Is HiFi-WP the same as HiFiBots?

HiFi-WP is the product line at **[wp.hifibots.com](https://wp.hifibots.com)**. The plugin display name is **HiFiBots AI Agents**; settings and branding refer to HiFi-WP for end users.

---

## Account & setup

### Do I need a paid account?

Sign up at **[wp.hifibots.com](https://wp.hifibots.com)**. Plan details and entitlements are in your dashboard.

### Where do I get an API key and Site ID?

From your HiFi-WP dashboard after connecting a WordPress site.

### Do I need to click Test Connection?

No. After you save API key and Site ID, the plugin checks automatically (at most once every 6 hours). Test Connection forces an immediate re-check.

### Should I keep old HiFi-WP plugins active?

No. Deactivate legacy **HiFi-WP Publisher** and **HiFi-WP Chat SSO** before using v3.

---

## Features

### Can I publish without the plugin?

Yes, with application password + core REST — but you lose chatbot, Riverstep, instant RAG, CPT automation, and on-site monetization tools.

### Does the plugin track visitors?

Not by default. **Outbound Click Analytics** is opt-in and OFF until you enable it in Connection settings.

### Does the plugin work without an API key?

All settings remain accessible locally. Features that call HiFi-WP cloud services (AI publish, chat, editor assist, indexing) require a valid account and credentials.

---

## Privacy & security

### Where is my API key stored?

In the WordPress options table on your server.

### What data is sent to HiFi-WP?

See **External Services** in `hifibots-ai-agents/readme.txt` — connection checks, publishing payloads, chat messages, RAG events, CTA submissions, and optional click analytics.

### Where are privacy and terms?

- Privacy: [wp.hifibots.com/privacy](https://wp.hifibots.com/privacy)
- Terms: [wp.hifibots.com/terms](https://wp.hifibots.com/terms)

---

## Troubleshooting

### Test Connection times out

Cloud Run cold starts can take up to ~90 seconds. Retry or wait for automatic check on next settings visit.

### Chatbot does not appear

Confirm onsite chat is enabled, plan includes `wordpress_rag_chatbot`, and API key + Site ID are saved.

### `/wp-json/hifi-wp/v1/ping` fails

Plugin may be inactive or permalinks need flush (**Settings → Permalinks → Save**).

---

## Distribution

### Where do I download the plugin?

- [wp.hifibots.com/downloads](https://wp.hifibots.com/downloads)
- [GitHub releases](https://github.com/augmentableai/hifi-wp-wordpress-ai-agents/releases)

### What is the difference between `hifi-wp-publisher` and `hifibots-ai-agents`?

- **`hifibots-ai-agents`** — WordPress plugin folder and slug
- **`hifi-wp-publisher`** — distribution API slug on the downloads page (legacy name, same package)

---

## Support

**[arvind@augmentable.ai](mailto:arvind@augmentable.ai)**
