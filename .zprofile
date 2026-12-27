# Homebrew shellenv (Apple Silicon / Intel / Linuxbrew)
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
elif [ -x /home/linuxbrew/.linuxbrew/bin/brew ]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

# Added by Antigravity CLI installer
export PATH="$HOME/.local/bin:$PATH"

# OrbStack: command-line tools and integration (skipped if not installed)
source ~/.orbstack/shell/init.zsh 2>/dev/null || :
