# This file contains functions that are required for both the installer and Dots itself

# shellcheck shell=sh
# shellcheck disable=SC2034

# Sets the SHELL_CONFIG_FILE variable based on the current shell in use
_dots_set_shell_config_file() {
    case "${SHELL##*/}" in
    zsh) SHELL_CONFIG_FILE="$HOME/.zshrc" ;;
    bash) SHELL_CONFIG_FILE="$HOME/.bash_profile" ;;
    sh) SHELL_CONFIG_FILE="$HOME/.profile" ;;
    esac
}
