# ── Ocean Blue ───────────────────────────────────────────────────────────────
# Paleta compartilhada pelo prompt, sintaxe, completions e ferramentas CLI.
set -g ocean_abyss 001b2e
set -g ocean_deep 003554
set -g ocean_blue 0077b6
set -g ocean_wave 00b4d8
set -g ocean_sky 48cae4
set -g ocean_foam caf0f8
set -g ocean_mint 72efdd
set -g ocean_muted 5f8194
set -g ocean_coral ff7b72
set -g ocean_sand ffd166

# Sintaxe do Fish.
set -g fish_color_normal $ocean_foam
set -g fish_color_command $ocean_sky --bold
set -g fish_color_param bde0fe
set -g fish_color_keyword $ocean_wave --bold
set -g fish_color_quote $ocean_mint
set -g fish_color_redirection 90e0ef
set -g fish_color_end $ocean_wave
set -g fish_color_error $ocean_coral --bold
set -g fish_color_comment $ocean_muted --italics
set -g fish_color_selection $ocean_foam --background=$ocean_deep
set -g fish_color_search_match $ocean_foam --background=$ocean_blue
set -g fish_color_operator $ocean_wave
set -g fish_color_escape $ocean_sand
set -g fish_color_autosuggestion $ocean_muted
set -g fish_color_cwd $ocean_mint
set -g fish_color_cwd_root $ocean_coral
set -g fish_color_user $ocean_sky
set -g fish_color_host $ocean_wave
set -g fish_color_host_remote $ocean_sand
set -g fish_color_status $ocean_coral
set -g fish_color_valid_path --underline

# Menu de completions.
set -g fish_pager_color_progress $ocean_foam --bold --background=$ocean_blue
set -g fish_pager_color_prefix $ocean_sky --bold
set -g fish_pager_color_completion $ocean_foam
set -g fish_pager_color_description $ocean_muted --italics
set -g fish_pager_color_selected_prefix $ocean_abyss --bold
set -g fish_pager_color_selected_completion $ocean_abyss
set -g fish_pager_color_selected_description $ocean_deep
set -g fish_pager_color_selected_background --background=$ocean_sky

# Git integrado ao prompt.
set -g __fish_git_prompt_showdirtystate yes
set -g __fish_git_prompt_showstashstate yes
set -g __fish_git_prompt_showuntrackedfiles yes
set -g __fish_git_prompt_showupstream informative
set -g __fish_git_prompt_char_dirtystate '●'
set -g __fish_git_prompt_char_stagedstate '●'
set -g __fish_git_prompt_char_untrackedfiles '…'
set -g __fish_git_prompt_char_stashstate '↥'
set -g __fish_git_prompt_char_upstream_ahead '↑'
set -g __fish_git_prompt_char_upstream_behind '↓'
set -g __fish_git_prompt_char_upstream_diverged '↕'
set -g __fish_git_prompt_color_branch $ocean_sky
set -g __fish_git_prompt_color_dirtystate $ocean_sand
set -g __fish_git_prompt_color_stagedstate $ocean_mint
set -g __fish_git_prompt_color_untrackedfiles $ocean_coral
set -g __fish_git_prompt_color_stashstate $ocean_wave
set -g __fish_git_prompt_color_upstream $ocean_muted
set -g __fish_git_prompt_color_flags $ocean_sand
set -g __fish_git_prompt_showcolorhints yes
set -g __fish_git_prompt_use_informative_chars yes
set -g __fish_git_prompt_describe_style branch
set -g __fish_git_prompt_format '  on %s'

# fzf acompanha o mesmo tema.
set -gx FZF_DEFAULT_OPTS "--height=65% --layout=reverse --border=rounded --info=inline --prompt='≈  ' --pointer='▶' --marker='◆' --color=bg+:#003554,bg:#001b2e,spinner:#48cae4,hl:#72efdd,fg:#caf0f8,header:#00b4d8,info:#5f8194,pointer:#48cae4,marker:#72efdd,fg+:#caf0f8,prompt:#00b4d8,hl+:#72efdd,border:#0077b6"

# Listagens mais legíveis com eza (já instalado).
set -gx EZA_COLORS 'da=5f8194:di=48cae4:ex=72efdd:fi=caf0f8:ln=00b4d8:ur=ffd166:uw=ff7b72:ux=72efdd:gr=5f8194:gw=ff7b72:gx=72efdd'
alias ls='eza --group-directories-first'
alias ll='eza --long --header --group-directories-first --git'
alias la='eza --long --header --all --group-directories-first --git'
alias lt='eza --tree --level=2 --group-directories-first'

# Atalhos existentes.
alias g='git'
alias gs='git status'
alias ga='git add .'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias d='docker'
alias dc='docker compose'
alias dcu='docker compose up -d'
alias dcd='docker compose down'
alias nr='npm run'
alias py='python3'
alias venv='python3 -m venv .venv'
alias cls='clear'

# Evita problemas de renderização do Kitty nesta VM.
set -gx KITTY_ENABLE_WAYLAND 0
set -gx KITTY_DISABLE_WAYLAND 1

function auto_venv --on-variable PWD
    if test -e .venv/bin/activate.fish
        source .venv/bin/activate.fish
    end
end

if status is-interactive
    set -g fish_greeting

    # Exibe um resumo azul do sistema ao abrir o terminal.
    if test -x "$HOME/.local/bin/bluefetch"; and not set -q BLUEFETCH_DISABLE
        "$HOME/.local/bin/bluefetch"
    end
end
