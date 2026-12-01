if status is-interactive
    # Starship prompt
    starship init fish | source
    set -g fish_greeting ""

    # Eza aliases
    alias ls 'eza --icons'
    alias ll 'eza -lah --icons'
    alias la 'eza -a --icons'
    alias lt 'eza --tree --icons'

    # Better man pages
    alias man batman

    # Go environment
    set -gx GOPATH /opt/golang
    fish_add_path $GOPATH/bin

    # ==========================================
    # Everforest Dark Hard - Syntax Highlighting
    # ==========================================

    set -g fish_color_normal '#D3C6AA'
    set -g fish_color_command '#A7C080'
    set -g fish_color_param '#D3C6AA'
    set -g fish_color_option '#DBBC7F'
    set -g fish_color_quote '#A7C080'
    set -g fish_color_error '#E67E80'
    set -g fish_color_comment '#7A8478'
    set -g fish_color_operator '#E69875'
    set -g fish_color_redirection '#7FBBB3'
    set -g fish_color_end '#83C092'
    set -g fish_color_escape '#E69875'
    set -g fish_color_autosuggestion '#66736D'

    # Search and selection
    set -g fish_color_search_match --background='#343F3D'
    set -g fish_color_selection --background='#343F3D'
    set -g fish_color_history_current --bold

    # Completion menus
    set -g fish_pager_color_prefix '#A7C080' --bold
    set -g fish_pager_color_completion '#D3C6AA'
    set -g fish_pager_color_description '#859289'
    set -g fish_pager_color_progress '#D699B6'

    # Selected completion
    set -g fish_pager_color_selected_background --background='#343F3D'
    set -g fish_pager_color_selected_prefix '#A7C080' --bold
    set -g fish_pager_color_selected_completion '#D3C6AA'
    set -g fish_pager_color_selected_description '#A7C080'
end
