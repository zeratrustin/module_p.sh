export LC_ALL="en_US.UTF-8"
export LANG="en_US.UTF-8"

export XDG_STATE_HOME="${HOME}/.local/state"
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_DATA_HOME="${HOME}/.local/share"
export XDG_CACHE_HOME="${HOME}/.cache"
mkdir -p "$XDG_CONFIG_HOME" "$XDG_CACHE_HOME" "$XDG_DATA_HOME" "$XDG_STATE_HOME"

# exit if non-interactive mode
case $- in
	*i*) ;;
    *) return;;
esac

IS_BASH=${BASH_VERSION+1}

export EDITOR=$(which vim || which vi)

## history
export HISTFILE="${HOME}/.history"
export HISTSIZE=10000

if test "$IS_BASH" -eq 1
then
    export HISTCONTROL=ignoreboth:erasedups
    export HISTTIMEFORMAT="%Y-%m-%d %H:%M:%S "

    # append history (don't wait for shell exit)
    shopt -s histappend
    # history append, clear session, reload
    export PROMPT_COMMAND="history -a; history -c; history -r; ${PROMPT_COMMAND}"
fi

## pager
export PAGER=less
export LESS=-RiM
export LESSHISTFILE=/dev/null
export LESS_TERMCAP_md=$(printf "\033[33m")
export LESS_TERMCAP_mb=$(printf "\033[1m")
export LESS_TERMCAP_me=$(printf "\033[0m")
export LESS_TERMCAP_so=$(printf "\033[97;40m")
export LESS_TERMCAP_se=$(printf "\033[0m")
export LESS_TERMCAP_us=$(printf "\033[34m")
export LESS_TERMCAP_ue=$(printf "\033[0m")

# check ls GNU version
if ls --color -d . >/dev/null 2>&1
then
    # di (directory): bold text
    # ex (executable): green
    # ow (other-writable): green background
    # st (sticky bit): red text on black background
    # su (setuid): red text on black background
    # sg (setgid): red text on black background
    # pi (pipe): magenta
    # so (socket): magenta
    # bd (block device): blue
    # cd (char device): blue
    # ln (link): cyan
    # or (orphan link): red blinking
    # fi (regular file): plain
    # *.ext (archives): yellow
    export LS_COLORS=<<'EOF'
di=01:
ex=00;32:
ow=42:
st=31;40:
su=31;40:
sg=31;40:
pi=00;35:
so=00;35:
bd=00;34:
cd=00;34:
ln=00;36:
or=05;31:
fi=00:
*.tar=00;33:*.zip=00;33:*.gz=00;33:*.7z=00;33:*.bz2=00;33:*.xz=00;33
EOF

fi

