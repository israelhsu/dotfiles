# Locally installed
PATH=/opt/bin:$HOME/.local/bin:${PATH}
# Personal scripts
PATH=$HOME/bin:${PATH}

# BEGIN LC_ALL=C
export LC_ALL="C"
# END LC_ALL=C
# BEGIN GOROOT BLOCK
if [ -d /opt/go ]; then
    export PATH=/opt/go/bin:$PATH
    export GOROOT=/opt/go
fi
# END GOROOT BLOCK
# BEGIN NODE IN PATH
export PATH="$PATH:/opt/node/bin" # Add NODE to PATH
# END NODE IN PATH

# Stuff for interactive shells only:
if [[ $- == *i* ]]; then
	if [ -f ~/.aliases ]; then . ~/.aliases; fi
	
	export TERMINFO=/opt/share/terminfo

	export HISTCONTROL=ignoreboth
	export HISTSIZE=-1
	export HISTFILESIZE=-1
	shopt -s histappend

	source $HOME/bin/.git-prompt.sh

	numcolors=$(tput colors)
	if [ -n "$numcolors" ] && [ "$numcolors" -ge 8 ]; then
		PS1="${debian_chroot:+($debian_chroot)}\[\e[0;2;36m\]$? \[\e[0;2;34m\]\A\[\e[m\] \[\e[0;34m\]\u@${HOSTNAME}\[\e[0;33m\]\w\[\e[0;2;33m\]\$(__git_ps1 \"|%s\")\[\e[1m\e[1;30;43m\]\$\[\e[m\] "
		if [ -x /usr/bin/dircolors ]; then
			test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
			alias ls='ls --color=auto'
		fi
	else
		PS1='${debian_chroot:+($debian_chroot)}$? \A \u:\w$(__git_ps1 "(%s)")\$ '
	fi

	# Disable terminal control flow (CTRL-S and CTRL-Q)
	stty -ixon -ixoff
fi

# BEGIN pipx config
# pipx will install binaries to "~/.local/bin"
# END pipx config

