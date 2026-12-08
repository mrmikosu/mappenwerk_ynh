# Mappenwerk for YunoHost

YunoHost package for [bewerber-portal](https://github.com/mrmikosu/bewerber-portal) (Mappenwerk).

## Install

**Prerequisite:** remove **My Webapp** (or any other app) from the target domain first.

```bash
sudo yunohost app install https://github.com/mrmikosu/mappenwerk_ynh \
  --args "domain=bewerbung.wollgramm.de&init_main_permission=visitors"
```

Or via the webadmin: Applications → Install → Custom → paste the GitHub URL.

## What it sets up

- Node.js 20 + Next.js production server on `127.0.0.1:$port`
- Nginx reverse proxy on the chosen domain (root `/`)
- Persistent SQLite + `uploads/` under `/home/yunohost.app/mappenwerk/`
- `TRUST_PROXY=1` and `APP_URL=https://$domain`

## Develop / update source checksum

```bash
./scripts/pack-source.sh ../bewerber-portal
# paste sha256 into manifest.toml [resources.sources.main]
```

Point `url` at a **tag** archive once you cut releases (`.../archive/refs/tags/v0.1.0.tar.gz`) so the checksum stays stable.

## License

Packaging scripts: AGPL-3.0 (see `LICENSE`). Upstream application license is separate.
