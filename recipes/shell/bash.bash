EC_INSTALL_FROM_DISTRO_PKG_PROVIDER=1

function ec_do_install {
    if [ -f ~/.bashrc ]; then
        TIMESTAMP=$(date +'%Y%m%d-%H%M%S')
        ec_log D "Backing up ~/.bashrc into ~/.bashrc.bak.$TIMESTAMP"
        mv ~/.bashrc ~/".bashrc.bak.$TIMESTAMP"
    fi
    ec_relink ~/.bashrc ~/.config/env-config/files/bash/bashrc
}
