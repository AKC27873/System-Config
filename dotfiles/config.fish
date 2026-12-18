if status is-interactive

    # ==========================================
    # Oh My Posh - Rosé Pine Moon
    # ==========================================

    oh-my-posh init fish --config ~/.config/ohmyposh/everforest.omp.json | source

    set -g fish_greeting ""

    # Bat theme
    set -Ux BAT_THEME ansi

    # ==========================================
    # Eza aliases
    # ==========================================

    alias ls 'eza --icons'
    alias ll 'eza -lah --icons'
    alias la 'eza -a --icons'
    alias lt 'eza --tree --icons'

    # Better man pages
    alias man batman

    # ==========================================
    # Go environment
    # ==========================================

    set -gx GOPATH /opt/golang
    fish_add_path $GOPATH/bin

    # ==========================================
    # Rosé Pine Moon - Syntax Highlighting
    # ==========================================

    set -g fish_color_normal '#E0DEF4'
    set -g fish_color_command '#9CCFD8'
    set -g fish_color_param '#E0DEF4'
    set -g fish_color_option '#F6C177'
    set -g fish_color_quote '#A3BE8C'
    set -g fish_color_error '#EB6F92'
    set -g fish_color_comment '#6E6A86'
    set -g fish_color_operator '#C4A7E7'
    set -g fish_color_redirection '#9CCFD8'
    set -g fish_color_end '#C4A7E7'
    set -g fish_color_escape '#EA9A97'
    set -g fish_color_autosuggestion '#56526E'

    # ==========================================
    # Search and selection
    # ==========================================

    set -g fish_color_search_match --background='#393552'
    set -g fish_color_selection --background='#393552'
    set -g fish_color_history_current --bold

    # ==========================================
    # Completion menus
    # ==========================================

    set -g fish_pager_color_prefix '#C4A7E7' --bold
    set -g fish_pager_color_completion '#E0DEF4'
    set -g fish_pager_color_description '#908CAA'
    set -g fish_pager_color_progress '#EB6F92'

    # ==========================================
    # Selected completion
    # ==========================================

    set -g fish_pager_color_selected_background --background='#393552'
    set -g fish_pager_color_selected_prefix '#C4A7E7' --bold
    set -g fish_pager_color_selected_completion '#E0DEF4'
    set -g fish_pager_color_selected_description '#9CCFD8'

end
