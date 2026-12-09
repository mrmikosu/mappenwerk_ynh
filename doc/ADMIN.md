## Install (with admin account)

Registration stays closed. The installer asks for admin email, password (≥12) and display name, then creates a verified admin in the app database.

CLI example:

```bash
sudo yunohost app remove mappenwerk   # if reinstalling
sudo yunohost app install https://github.com/mrmikosu/mappenwerk_ynh \
  --args "domain=bewerbung.wollgramm.de&init_main_permission=visitors&admin_email=bewerbung@wollgramm.de&admin_password=YourSecurePass123&admin_name=Michael%20Wollgramm"
```

Then open `https://<domain>/login` with that email/password.

## After install

1. Remove any conflicting app on the same domain (e.g. **My Webapp**) before installing.
2. Set the public base URL under **Einstellungen** if QR/mappe links should not rely on `APP_URL`.
3. Secrets (`SESSION_SECRET`, `TOKEN_PEPPER`) are generated at install. Changing them invalidates sessions and/or public token hashes.
4. Admin email/name are stored in YunoHost app settings. The password is **only** stored as a bcrypt hash in SQLite — never in YunoHost settings.

## Change admin later

Webadmin → Mappenwerk → Configuration, or:

```bash
sudo yunohost app config set mappenwerk -a 'admin_email=…&admin_name=…&admin_password=…'
```

## Data

- SQLite: `__DATA_DIR__/prod.db`
- Uploads: `__DATA_DIR__/uploads` (symlinked into the app as `uploads/`)

## Upgrade

```bash
sudo yunohost app upgrade mappenwerk -u https://github.com/mrmikosu/mappenwerk_ynh
```

Upgrades keep the existing admin; they do not reset the password.
