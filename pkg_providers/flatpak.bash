function ec_flatpak_setup {
    : # Use ec_configure as it is installed through EC_PKG_PREREQ
}

function ec_flatpak_pkg_search {
    local -r pattern="$1"
    flatpak remote-ls --app --columns=application \
        | grep -E "$pattern" \
        | sort --reverse --human-numeric-sort \
        | head --lines=1
}

function ec_flatpak_pkg_installed {
    local -r pattern="$1"
    flatpak list --app --columns=application \
        | grep -E "$pattern"
}

function ec_flatpak_pkg_install {
    local -r pkg="$1"
    flatpak install --app --assumeyes --noninteractive "$pkg"
}
