# GearLever is only available as a flatpak
EC_PKG_PROVIDERS=(flatpak)
EC_PKG_PROVIDER_flatpak_PKG_PATTERN[appimage]='^it.mijorus.gearlever$'

function ec_do_configure {
    ec_relink ~/.local/bin/gearlever ~/.config/env-config/files/appimage/gearlever
}
