EC_DEPENDS+=(oh-my-zsh)

function ec_do_install {
    echo "Installing toolbox completions"
    toolbox completion zsh > "$HOME/.config/oh-my-zsh/completions/_toolbox"
}
