# Syncing from the monorepo (gold copy)

This repository is the **public mirror** of the **HiFi-WP WordPress AI agents plugin**. The **canonical development copy** lives in the wordpressgpt monorepo:

```
backend/Wordpress/hifibots-ai-agents/
```

Do **not** treat this repo as the source of truth for plugin logic during active development. Edit the gold copy, test in WordPress, then sync here for releases and GitHub distribution.

---

## When to sync

- Before tagging a GitHub release
- Before uploading a build to the distribution API (`/internal/downloads`)
- After a version bump in `hifibots-ai-agents.php` and `readme.txt`

---

## Sync steps (PowerShell, from monorepo root)

```powershell
$src = "backend/Wordpress/hifibots-ai-agents"
$dst = "hifi-wp-wordpress-plugin/hifibots-ai-agents"

# Remove old public copy (keeps repo docs intact)
Remove-Item -Recurse -Force $dst
Copy-Item -Recurse $src $dst

# Verify version matches
Select-String -Path "$dst/hifibots-ai-agents.php" -Pattern "Version:"
Select-String -Path "$dst/readme.txt" -Pattern "Stable tag:"
```

Then in `hifi-wp-wordpress-plugin/`:

1. Update root `README.md` version badge if changed
2. Update `SUBMISSION_READY.md`
3. Run `./package-release.ps1`
4. Commit, tag `{version}` (no `v` prefix — match WordPress convention), push, create GitHub release with the zip

---

## Distribution API

HiFi-WP serves direct downloads at:

```
GET /api/public/distribution/download/hifi-wp/wordpress/hifi-wp-publisher
```

Upload new builds via the internal **Distribution / Downloads** admin UI (`/internal/downloads`), scoped to account `hifi-wp`, channel `wordpress`, slug `hifi-wp-publisher`.

The marketing site inventory links to that URL from [wp.hifibots.com/downloads](https://wp.hifibots.com/downloads).

---

## WordPress.org submission

When ready for the plugin directory:

1. Ensure `readme.txt` passes [readme validator](https://wordpress.org/plugins/developers/readme-validator/)
2. Attach screenshot PNGs per `assets/screenshots/SCREENSHOTS.txt`
3. Submit SVN under slug TBD (likely `hifibots-ai-agents`)

See [SUBMISSION_READY.md](SUBMISSION_READY.md).
