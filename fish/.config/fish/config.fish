set --global --export XDG_CONFIG_HOME $HOME/.config
set --global --export EDITOR nvim
set --global --export VISUAL $EDITOR
set --global --export GIT_EDITOR nvim
set --global --export DOTFILES $HOME/.dotfiles
set --global --export HOMEBREW_NO_ENV_HINTS 1
set --global --export C_INCLUDE_PATH /usr/local/include
set --global --export FZF_CTRL_T_COMMAND "fd --type f"
set --global fish_greeting

fish_add_path $HOME/.cargo/bin
fish_add_path $HOME/go/bin/
fish_add_path $HOME/.deno/bin/
fish_add_path $HOME/prefix/bin/
fish_add_path $HOME/prefix/bin/zim-data/bin/ # zig

fish_add_path /opt/homebrew/opt/postgresql@16/bin
fish_add_path /opt/homebrew/opt/curl/bin
fish_add_path /opt/homebrew/opt/imagemagick-full/bin

/opt/homebrew/bin/brew shellenv | source
fzf --fish | source
fish_user_key_bindings

abbr gitllog "git log --graph --oneline --decorate --all"
abbr gitlog "git --no-pager log --graph --oneline --decorate --all"
abbr s "source $HOME/.config/fish/config.fish"
abbr sk sioyek
abbr vim nvim
abbr y yazi
abbr zll "zl -al"
abbr pzf "fzf --preview='bat --color=always {}' --bind shift-up:preview-page-up,shift-down:preview-page-down"

alias grep "grep --color=auto"

# Opam
test -r '/Users/nathaniel/.opam/opam-init/init.fish' && source '/Users/nathaniel/.opam/opam-init/init.fish' >/dev/null 2>/dev/null; or true
