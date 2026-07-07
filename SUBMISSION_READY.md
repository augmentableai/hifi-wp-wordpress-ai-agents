# Submission readiness — v3.0.3

**Repo:** https://github.com/augmentableai/hifi-wp-wordpress-ai-agents  
**WordPress AI agents plugin folder:** `hifibots-ai-agents/`  
**Plugin slug:** `hifibots-ai-agents`  
**Distribution slug:** `hifi-wp-publisher` (API / downloads page)  
**Version:** `3.0.3` (must match `hifibots-ai-agents.php` header and `readme.txt` Stable tag)

## Gold copy

Development source: `backend/Wordpress/hifibots-ai-agents/` in the wordpressgpt monorepo.  
Sync procedure: [SYNC.md](SYNC.md)

## What changed in 3.0.3

- Updated API key field help text: documents `hifi_` prefix keys and notes legacy `wphb_` keys still work

## What changed in 3.0.2

- Admin settings page slug → `hifibots-ai-agents` (WordPress.org naming best practice)
- Settings migration reads only prefixed option names
- CPT UI interoperability documented in readme

## Required package files

| File | Status |
| --- | --- |
| `hifibots-ai-agents/hifibots-ai-agents.php` | Yes — v3.0.3 |
| `hifibots-ai-agents/readme.txt` | Yes |
| `hifibots-ai-agents/uninstall.php` | Yes |
| `hifibots-ai-agents/LICENSE.txt` | Yes (GPLv2) |
| `hifibots-ai-agents/includes/*.php` | Yes (5 modules) |
| `hifibots-ai-agents/assets/**` | Yes |
| Root `README.md` | Yes |
| Root `LICENSE` | Yes |

## WordPress.org checklist

- [ ] Screenshot PNGs in SVN `assets/` (see `assets/screenshots/SCREENSHOTS.txt`)
- [ ] Readme validator pass on `readme.txt`
- [ ] Plugin Check / PHPCS clean run
- [ ] Test Connection on cold Cloud Run (allow ~90s)
- [ ] Deactivate legacy HiFi-WP plugins documented in readme
- [ ] External Services section complete (already in readme.txt)
- [ ] Submit to WordPress.org plugin directory

## Release checklist

1. Sync from monorepo gold copy ([SYNC.md](SYNC.md))
2. Run `./package-release.ps1` → `dist/hifibots-ai-agents-3.0.3.zip`
3. Tag **`3.0.3`** on GitHub; attach zip to release
4. Upload to distribution API via `/internal/downloads` (account `hifi-wp`)
5. Verify [wp.hifibots.com/downloads](https://wp.hifibots.com/downloads) direct link

*Updated: 2026-06-30*
