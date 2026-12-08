# Rex CLI sessions start the system login shell directly, bypassing the Mac
# app's Startup command. Match plain login shells to preserve explicit args.
if set -q REX_BLOCK; and status is-interactive; and status is-login
    set -l launcher "$HOME/.local/bin/rex-materialize-icloud"
    if test -x "$launcher"; and /bin/ps -p $fish_pid -o args= | string trim | string match -q -- '-fish'
        exec "$launcher" (status fish-path) --login
    end
end
