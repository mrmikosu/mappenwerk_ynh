# Mappenwerk for YunoHost

YunoHost package for [bewerber-portal](https://github.com/mrmikosu/bewerber-portal) (Mappenwerk).

## Install

**Prerequisite:** remove **My Webapp** (or any other app) from the target domain first.

### Webadmin

Applications → Install → Custom → paste  
`https://github.com/mrmikosu/mappenwerk_ynh`  

Fill in:

- Domain  
- Permission: visitors  
- **Admin email / password / display name**

### CLI

```bash
sudo yunohost app install https://github.com/mrmikosu/mappenwerk_ynh \
  --args "domain=bewerbung.wollgramm.de&init_main_permission=visitors&admin_email=you@example.com&admin_password=AtLeast12Chars!&admin_name=Your%20Name"
```

Login: `https://<domain>/login`

## What it sets up

- Node.js 22 + Next.js on `127.0.0.1:$port`
- Nginx reverse proxy on the domain root `/`
- Persistent SQLite + `uploads/` under `/home/yunohost.app/mappenwerk/`
- `TRUST_PROXY=1`, `APP_URL=https://$domain`
- First admin account from install questions (registration stays closed)

## Develop / update source checksum

```bash
./scripts/pack-source.sh ../bewerber-portal
# paste sha256 into manifest.toml [resources.sources.main]
```

Prefer a **tag** archive once you cut releases so the checksum stays stable.

## License

Packaging scripts: AGPL-3.0 (see `LICENSE`). Upstream application license is separate.
