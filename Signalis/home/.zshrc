# Path to your Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"
autoload -Uz compinit
compinit
neofetch

# Enable plugins
plugins=(git zsh-syntax-highlighting zsh-autosuggestions)

# Load Oh My Zsh
source $ZSH/oh-my-zsh.sh

# Enable Starship prompt
eval "$(starship init zsh)"

# Aliases (from your .bashrc)
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# Enable fzf history search (Ctrl+R)
bindkey '^R' fzf-history-widget

# Show `ls` after changing directories
function cd() {
    builtin cd "$@" || return  # Use the original cd and return if it fails
    local file_count=$(ls -1A | wc -l)  # Count files (excluding . and ..)

    if [[ $file_count -le 100 ]]; then  # Limit to 100 files to prevent spam
        ls --color=auto
    else
        echo "[Directory contains more than 100 files, skipping ls]"
    fi
}


# ===========================
# SIGNIALIS-THEMED ZSH COLORS
# ===========================

# Default text - Soft neutral gray  
ZSH_HIGHLIGHT_STYLES[default]='fg=#DADADA'

# Errors & unknown tokens - Bright Crimson (High Priority)  
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#FF5555,bold'
ZSH_HIGHLIGHT_STYLES[unknown-command]='fg=#FF5555,bold'

# Reserved words (e.g., if, else, for) - Luminous Scarlet  
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#FF6666,bold'

# Aliases - Vibrant Sunset  
ZSH_HIGHLIGHT_STYLES[alias]='fg=#FF7733'

# Built-in commands (cd, echo, etc.) - Radiant Tangerine  
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#FF8844'

# User-defined functions - Glowing Coral  
ZSH_HIGHLIGHT_STYLES[function]='fg=#FF9966'

# Correctly typed commands - Illuminated Vermilion  
ZSH_HIGHLIGHT_STYLES[command]='fg=#FFAA77'

# Precommands (e.g., sudo, time) - Sunny Saffron  
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#FFBB88'

# Command separators (;, &&, ||) - Light Fiery Orange  
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#FFCC99'

# Paths - Pale Ember (underlined for clarity)  
ZSH_HIGHLIGHT_STYLES[path]='fg=#FFDDAA,underline'

# Globbing (*, ?) - Soft Blood Orange  
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#FFEEBB'

# History expansion (!!, !$) - Bright Crimson  
ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=#FF5555'

# Single & double hyphen options (-a, --all) - Radiant Tangerine  
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#FF8844'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#FF8844'

# Redirections (>, <, 2>) - Glowing Coral  
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#FF9966'

# Comments (# this is a comment) - Light Mist Gray  
ZSH_HIGHLIGHT_STYLES[comment]='fg=#DADADA'

# Quoted arguments - Soft Blush  
ZSH_HIGHLIGHT_STYLES[quoted-argument]='fg=#FFCCCC'

# Command substitutions ($(), ``) - Light Champagne  
ZSH_HIGHLIGHT_STYLES[command-substitution]='fg=#FAF0E6'
ZSH_HIGHLIGHT_STYLES[process-substitution]='fg=#FAF0E6'

# Back-quoted arguments (deprecated `cmd`) - Bright Crimson  
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#FF5555'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument-unclosed]='fg=#FF5555,bold'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument-delimiter]='fg=#FF5555,bold'

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export PATH="$JAVA_HOME/bin:$PATH"
export JAVA_HOME=/usr/lib/jvm/java-11-openjdk
export PATH="$JAVA_HOME/bin:$PATH"

# >>> mamba initialize >>>
# !! Contents within this block are managed by 'micromamba shell init' !!
export MAMBA_EXE='/home/yamato/.local/bin/micromamba';
export MAMBA_ROOT_PREFIX='/home/yamato/micromamba';
__mamba_setup="$("$MAMBA_EXE" shell hook --shell zsh --root-prefix "$MAMBA_ROOT_PREFIX" 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__mamba_setup"
else
    alias micromamba="$MAMBA_EXE"  # Fallback on help from micromamba activate
fi
unset __mamba_setup
# <<< mamba initialize <<<

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/yamato/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/yamato/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/home/yamato/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/home/yamato/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

export PATH="$HOME/.local/bin:$PATH"
