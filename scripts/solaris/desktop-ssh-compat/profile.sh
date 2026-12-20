# shellcheck shell=sh
# Source from the remote user's login profile. Change PATH for the matching
# Desktop forwarding payloads only.
case ${CODEX_REMOTE_PAYLOAD-} in
    *'/proc/net/tcp /proc/net/tcp6'*'app-server proxy'*)
        PATH="$HOME/.local/share/codex/desktop-ssh-compat:$PATH"
        export PATH
        ;;
    *'mv -fT -- '*'/desktop-'*'app-server proxy'*)
        # Some SunOS versions provide -T in the native mv. Where they lack it,
        # use GNU mv to preserve the exact destination when publishing a socket.
        if [ -x /usr/gnu/bin/mv ]; then
            # This profile can be sourced by the legacy SunOS /bin/sh.
            # shellcheck disable=SC2006
            case `LC_ALL=C /usr/bin/mv 2>&1` in
                *' -T '*) ;;
                *)
                    PATH="/usr/gnu/bin:$PATH"
                    export PATH
                    ;;
            esac
        fi
        ;;
esac
