function append_path() {
	if [[ ":$PATH:" != *":$1:"* ]]; then
		export PATH="$PATH:$1"
	fi

	case ":$PATH" in
		*":$1:"*) ;;
		*) export PATH="$PATH:$1" ;;
	esac

	# case ":$PATH:" in
	# 	*":$1:"*) ;;
	# 	*) export PATH="$PATH:$1" ;;
	# esac
}
append_path "$HOME/bin"
append_path "$HOME/.local/bin"



if[ -n "$BASH_VERSION"] then
	PS1='[\u@\h \W$(__git_ps1 " (%s)")]\$ '
fi
	GIT_PS1_SHOWUNTRACKEDFILES=false
	GIT_PS1_SHOWDIRTYSTATE=false
	GIT_PS1_SHOWSTASHSTATE=false
	GIT_PS1_SHOWUPSTREAM="false"
	GIT_PS1_SHOWCOLORHINTS="true"
	GIT_PS1_SHOWBRANCH="true"
	GIT_PS1_SHOWSTATUS="true"

	alias ll='ls -l'
	alias lx='ls -alF'
	alias la='ls -l -a'
	alias l='ls -CF'