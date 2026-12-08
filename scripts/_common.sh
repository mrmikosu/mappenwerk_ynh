#!/bin/bash

#=================================================
# COMMON VARIABLES AND FUNCTIONS
#=================================================

mappenwerk_setup_data_links() {
  mkdir -p "$data_dir/uploads"
  chown -R "$app:$app" "$data_dir"

  # App resolves media under process.cwd()/uploads — keep that contract via symlink.
  ynh_safe_rm "$install_dir/uploads"
  ln -sfn "$data_dir/uploads" "$install_dir/uploads"
  chown -h "$app:$app" "$install_dir/uploads"
}

mappenwerk_build() {
  pushd "$install_dir"
    ynh_hide_warnings ynh_exec_as_app npm ci --omit=dev
    # Prisma client + schema migrations (SQLite file under data_dir)
    ynh_hide_warnings ynh_exec_as_app npx prisma generate
    ynh_hide_warnings ynh_exec_as_app npx prisma migrate deploy
    ynh_hide_warnings ynh_exec_as_app npm run build
  popd
}
