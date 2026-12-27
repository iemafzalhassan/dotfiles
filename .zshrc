
# ==========================================================
# AFZAL HASSAN | ZSH CONFIGURATION
# macOS | DevOps | Kubernetes | Home Lab | Cloud
# ==========================================================


# -------------------- PATH -------------------------------

# Prevent duplicate PATH entries.
typeset -U path PATH

# Homebrew (Apple Silicon).
path=(
  "/opt/homebrew/bin"
  "/opt/homebrew/sbin"
  "$HOME/.antigravity/antigravity/bin"
  "$HOME/.antigravity-ide/antigravity-ide/bin"
  "$HOME/.local/bin"
  $path
)


# -------------------- OH MY ZSH ---------------------------

export ZSH="$HOME/.oh-my-zsh"

# Starship is the active prompt.
ZSH_THEME=""

# Use installed Oh My Zsh plugins.
plugins=(
  git
  kubectl
  docker
  terraform
  brew
  fzf-tab
  zsh-autosuggestions
  zsh-syntax-highlighting  # must stay last
)

# Initialize Oh My Zsh.
[[ -f "$ZSH/oh-my-zsh.sh" ]] && source "$ZSH/oh-my-zsh.sh"


# -------------------- FZF -------------------------------

# Official Homebrew FZF integration.
if [[ -f /opt/homebrew/opt/fzf/shell/key-bindings.zsh ]]; then
  source /opt/homebrew/opt/fzf/shell/key-bindings.zsh
fi

if [[ -f /opt/homebrew/opt/fzf/shell/completion.zsh ]]; then
  source /opt/homebrew/opt/fzf/shell/completion.zsh
fi


# -------------------- SDKMAN -----------------------------

# Lazy-load SDKMAN to reduce shell startup time.
sdk() {
  unset -f sdk

  export SDKMAN_DIR="$HOME/.sdkman"

  if [[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]]; then
    source "$SDKMAN_DIR/bin/sdkman-init.sh"
  fi

  sdk "$@"
}


# -------------------- KUBERNETES -------------------------

# Use the k3s kubeconfig when it exists.
# Otherwise use the standard kubeconfig.

if [[ -f "$HOME/k3s.yaml" ]]; then
  export KUBECONFIG="$HOME/k3s.yaml"
else
  export KUBECONFIG="$HOME/.kube/config"
fi

# Kubernetes shortcuts.
alias k="kubectl"
alias kgp="kubectl get pods"
alias kgs="kubectl get svc"
alias kgn="kubectl get nodes"
alias kga="kubectl get all"
alias kctx="kubectx"
alias kns="kubens"


# -------------------- DOCKER / MULTIPASS -----------------

alias d="docker"
alias dc="docker compose"
alias mp="multipass"


# -------------------- GIT --------------------------------

alias gs="git status"
alias gl="git log --oneline --graph --decorate"
alias gp="git pull"
alias gco="git checkout"
alias gaa="git add --all"
alias gc="git commit"


# -------------------- TERMINAL ---------------------------

export COLORTERM=truecolor

# Colored ls output, and eza/bat with the Catppuccin Mocha look.
export CLICOLOR=1
export BAT_THEME="Catppuccin Mocha"
# ls stays the real macOS ls (colored via CLICOLOR), so flags
# like -alrth keep working. eza gets its own short aliases.
alias l="eza --icons --group-directories-first"
alias ll="eza -la --icons --git --group-directories-first"
alias lt="eza -la --icons --git --sort=modified"
alias tree="eza --tree --icons --level=2"
alias cat="bat --paging=never --style=plain"

# Dim gray autosuggestions instead of default.
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#6c7086"

# iTerm2 integration only inside iTerm2.
if [[ "$TERM_PROGRAM" == "iTerm.app" &&
      -f "$HOME/.iterm2_shell_integration.zsh" ]]; then
  source "$HOME/.iterm2_shell_integration.zsh"
fi


# -------------------- KIRO -------------------------------

# Load Kiro integration only when running in Kiro.
if [[ "$TERM_PROGRAM" == "kiro" ]] && command -v kiro >/dev/null 2>&1; then
  kiro_shell_integration="$(kiro --locate-shell-integration-path zsh 2>/dev/null)"

  if [[ -n "$kiro_shell_integration" &&
        -f "$kiro_shell_integration" ]]; then
    source "$kiro_shell_integration"
  fi

  unset kiro_shell_integration
fi


# -------------------- API KEYS ----------------------------

# Load rotated API keys from macOS Keychain.
# Do not store API keys directly in this file.

if _aden_key=$(security find-generic-password \
  -a "$USER" -s "ADEN_API_KEY" -w 2>/dev/null); then
  export ADEN_API_KEY="$_aden_key"
  unset _aden_key
fi

if _openrouter_key=$(security find-generic-password \
  -a "$USER" -s "OPENROUTER_API_KEY" -w 2>/dev/null); then
  export OPENROUTER_API_KEY="$_openrouter_key"
  unset _openrouter_key
fi


# -------------------- STARSHIP ---------------------------

# Starship replaces Spaceship.
eval "$(starship init zsh)"


# -------------------- CLEANUP ----------------------------

unset ZSH_THEME


# -------------------- LOCAL OVERRIDES --------------------

# Machine-specific settings and secrets (gitignored, never committed).
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
