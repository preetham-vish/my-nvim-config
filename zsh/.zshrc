#Created by newuser for 5.9 

#  ------ENV VARIABLES------

export PATH="$HOME/.cargo/bin:$PATH"


#   ------ALIASES------
alias et='eza -T'
alias armsim='mono /opt/armsim/ARMSim.exe'
alias rars='java -jar /opt/rars1_6.jar'
alias ard-ide='/opt/.arduino-ide_2.3.8_Linux_64bit.AppImage'

alias vm-list='virsh --connect qemu:///system list --all'
alias vm-start='virsh --connect qemu:///system start ubuntu-vm'
alias vm-gui='virt-viewer --connect qemu:///system --wait ubuntu-vm &'
alias vm-shutdown='virsh --connect qemu:///system shutdown ubuntu-vm'
alias vm-fshutdown='virsh --connect qemu:///system destroy ubuntu-vm'

alias dl='dolphin $PWD'

alias plasma-restart='systemctl --user restart plasma-plasmashell'
alias opentodo='/opt/OpenTodoList-3.51.1-x86_64.AppImage'

alias 5g="cd $HOME/projects/5g_networking/5g-isac-resuce-sim/" 

#  ------ZSH SPECIFIC CONFIGS------

# for autocompletion
autoload -Uz compinit
compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# for color in prompt 
autoload -Uz colors && colors
PROMPT='%F{green}%n@%m%f %F{blue}%~%f %# '

# key binds so that Ctrl + Arrow keys work on terminal 
bindkey '^[[1;5D' backward-word     # Ctrl + Left
bindkey '^[[1;5C' forward-word      # Ctrl + Right 
bindkey '^H' backward-kill-word     # Ctrl + Bkspc

# saved shell history to ~/.zsh_history
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt APPEND_HISTORY
setopt HIST_IGNORE_DUPS

#  ------APP SPECIFIC CONFIG------

# to run cisco packettracer with 'pt' 
# runs packettracer without internet connection and with light theme
pt() {
  plasma-apply-colorscheme BreezeLight
  sleep 0.5
  firejail --net=none --appimage /opt/pt/packettracer.AppImage
  plasma-apply-colorscheme BreezeDark
}

# fzf configs  

source <(fzf --zsh)

# Use fd instead of find for speed and respecting .gitignore
export FZF_DEFAULT_COMMAND='fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_DEFAULT_OPTS="--bind 'alt-j:down,alt-k:up'"

# function to run and ssh into existing VM

vm-up() {
    local VM_NAME="ubuntu-vm"
    local URI="qemu:///system"
    
    if [[ $(virsh --connect "$URI" domstate "$VM_NAME") != "running" ]]; then
        virsh --connect "$URI" start "$VM_NAME"
    else
        echo "$VM_NAME is already running."
    fi
}

vm-ssh() {
    local USERNAME="pre"
    local VM_NAME="ubuntu-vm"
    local URI="qemu:///system"
    
    local IP=$(virsh --connect "$URI" domifaddr "$VM_NAME" | grep -oE "\b([0-9]{1,3}\.){3}[0-9]{1,3}\b" | head -1)

    if [[ -z "$IP" ]]; then
        echo "Error: Could not resolve IP for $VM_NAME. Is the guest agent running?"
        return 1
    fi

    ssh "${USERNAME}@${IP}"
}

. "$HOME/.local/bin/env"
