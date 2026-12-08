## After install

1. Remove any conflicting app on the same domain (e.g. YunoHost **My Webapp** on `bewerbung.wollgramm.de`) before installing Mappenwerk.
2. Soft-launch auth: public registration stays closed (`AUTH_PUBLIC_ENABLED=false`). Create the first account via seed/local, or temporarily flip the flag, rebuild, then lock again.
3. Set the public base URL under **Einstellungen** if QR/mappe links should not rely on `APP_URL`.
4. Secrets (`SESSION_SECRET`, `TOKEN_PEPPER`) are generated at install. Changing them invalidates sessions and/or public token hashes.

## Data

- SQLite: `__DATA_DIR__/prod.db`
- Uploads: `__DATA_DIR__/uploads` (symlinked into the app as `uploads/`)

## Upgrade

```bash
sudo yunohost app upgrade mappenwerk -u https://github.com/mrmikosu/mappenwerk_ynh
```

## First login (soft-launch)

Registration is closed. Create the admin user on the server:

```bash
cd /var/www/mappenwerk
sudo -u mappenwerk -H bash -lc '
  export PATH="$(ls -d /opt/node_n/n/versions/node/22*/bin | tail -1):$PATH"
  set -a; . ./.env; set +a
  node scripts/bootstrap-admin.mjs
'
```

Default: `bewerbung@wollgramm.de` / `Wollgramm2026!` (override with `ADMIN_EMAIL` / `ADMIN_PASSWORD`).
