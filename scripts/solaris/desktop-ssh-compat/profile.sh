# shellcheck shell=sh
# Source from the remote user's login profile. Change PATH for the matching
# Desktop forwarding payloads only.
case ${CODEX_REMOTE_PAYLOAD-} in
    *'/proc/net/tcp /proc/net/tcp6'*'app-server proxy'*)
        PATH="$HOME/.local/share/codex/desktop-ssh-compat:$PATH"
        export PATH
        ;;
    *'mv -fT -- '*'/desktop-'*'app-server proxy'*)
        # SunOS mv lacks -T. GNU mv preserves the exact destination semantics
        # when Desktop publishes a private Unix socket.
        if [ -x /usr/gnu/bin/mv ]; then
            PATH="/usr/gnu/bin:$PATH"
            export PATH
        fi
        ;;
esac
