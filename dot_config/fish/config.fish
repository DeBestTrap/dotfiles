source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
function fish_greeting
	fastfetch --logo-position right --logo small
end

function codex-unarchive
    set -l home ~/.codex
    if set -q CODEX_HOME
        set home $CODEX_HOME
    end

    set -l id (sqlite3 -readonly -separator \t \
        "$home/state_5.sqlite" \
        "SELECT id, title FROM threads WHERE archived=1 ORDER BY archived_at DESC;" |
        fzf --delimiter='\t' --with-nth=2.. --prompt='Unarchive > ' |
        cut -f1)

    if test -n "$id"
        codex unarchive "$id"
    end
end

funcsave codex-unarchive
