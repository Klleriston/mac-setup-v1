#!/bin/bash
set -e

# =============================================================================
# macOS Dev Environment Setup - MacBook M2 8GB
# Stacks: Java 21, Node/TS, SQL (DBeaver), AWS, Git
# Shell: Oh My Zsh | IDE: Zed
# Inspired by: https://github.com/omerxx/dotfiles
# =============================================================================

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

step() { echo -e "\n${CYAN}==>${NC} $1"; }
done_msg() { echo -e "${GREEN}[done]${NC} $1"; }
warn_msg() { echo -e "${YELLOW}[skip]${NC} $1"; }

# -----------------------------------------------------------------------------
# 1. Xcode Command Line Tools
# -----------------------------------------------------------------------------
step "Installing Xcode Command Line Tools..."
if xcode-select -p &>/dev/null; then
    warn_msg "Xcode CLI tools already installed"
else
    xcode-select --install
    echo "Press any key after Xcode CLI tools installation finishes..."
    read -n 1 -s
fi

# -----------------------------------------------------------------------------
# 2. Homebrew
# -----------------------------------------------------------------------------
step "Installing Homebrew..."
if command -v brew &>/dev/null; then
    warn_msg "Homebrew already installed"
else
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# Make sure brew is in PATH for this script
eval "$(/opt/homebrew/bin/brew shellenv)"
done_msg "Homebrew"

# -----------------------------------------------------------------------------
# 3. Homebrew Packages
# -----------------------------------------------------------------------------
step "Installing Homebrew formulae..."

FORMULAE=(
    # Core dev tools
    git
    gh              # GitHub CLI
    jq              # JSON processor
    wget
    curl
    tree
    ripgrep         # Fast grep (rg)

    # Terminal experience (inspired by omerxx/dotfiles)
    tmux            # Terminal multiplexer
    fzf             # Fuzzy finder
    fd              # Modern find
    bat             # Syntax-highlighted cat
    eza             # Modern ls
    zoxide          # Smart cd
    starship        # Cross-shell prompt
    direnv          # Per-directory env vars

    # AWS
    awscli          # AWS CLI v2

    # Misc
    stow            # Dotfiles symlink manager
    htop            # Process viewer
    tldr            # Simplified man pages
)

for formula in "${FORMULAE[@]}"; do
    if brew list "$formula" &>/dev/null; then
        warn_msg "$formula already installed"
    else
        brew install "$formula"
        done_msg "$formula"
    fi
done

# -----------------------------------------------------------------------------
# 4. Homebrew Casks (GUI apps)
# -----------------------------------------------------------------------------
step "Installing Homebrew casks..."

CASKS=(
    "dbeaver-community:DBeaver.app"
    "wezterm:WezTerm.app"
)

for entry in "${CASKS[@]}"; do
    cask="${entry%%:*}"
    app="${entry##*:}"
    if brew list --cask "$cask" &>/dev/null || [ -d "/Applications/$app" ]; then
        warn_msg "$cask already installed"
    else
        brew install --cask "$cask"
        done_msg "$cask"
    fi
done

# -----------------------------------------------------------------------------
# 5. Oh My Zsh
# -----------------------------------------------------------------------------
step "Installing Oh My Zsh..."
if [ -d "$HOME/.oh-my-zsh" ]; then
    warn_msg "Oh My Zsh already installed"
else
    RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    done_msg "Oh My Zsh"
fi

# Oh My Zsh plugins
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

step "Installing Oh My Zsh plugins..."

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
    done_msg "zsh-autosuggestions"
else
    warn_msg "zsh-autosuggestions already installed"
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
    git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
    done_msg "zsh-syntax-highlighting"
else
    warn_msg "zsh-syntax-highlighting already installed"
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-completions" ]; then
    git clone https://github.com/zsh-users/zsh-completions "$ZSH_CUSTOM/plugins/zsh-completions"
    done_msg "zsh-completions"
else
    warn_msg "zsh-completions already installed"
fi

# -----------------------------------------------------------------------------
# 6. NVM + Node.js + TypeScript
# -----------------------------------------------------------------------------
step "Installing NVM..."
export NVM_DIR="$HOME/.nvm"
if [ -d "$NVM_DIR" ]; then
    warn_msg "NVM already installed"
else
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | bash
    done_msg "NVM"
fi

# Load nvm for this script
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

step "Installing Node.js LTS..."
if command -v node &>/dev/null; then
    warn_msg "Node.js already installed: $(node --version)"
else
    nvm install --lts
    nvm alias default 'lts/*'
    done_msg "Node.js $(node --version)"
fi

step "Installing global npm packages..."
NPM_GLOBALS=(typescript ts-node npm-check-updates)
for pkg in "${NPM_GLOBALS[@]}"; do
    if npm list -g "$pkg" &>/dev/null; then
        warn_msg "$pkg already installed"
    else
        npm install -g "$pkg"
        done_msg "$pkg"
    fi
done

# -----------------------------------------------------------------------------
# 7. SDKMAN + Java 21
# -----------------------------------------------------------------------------
step "Installing SDKMAN..."
export SDKMAN_DIR="$HOME/.sdkman"
if [ -d "$SDKMAN_DIR" ]; then
    warn_msg "SDKMAN already installed"
else
    curl -s "https://get.sdkman.io?rcupdate=false" | bash
    done_msg "SDKMAN"
fi

# Load SDKMAN for this script
[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ] && \. "$SDKMAN_DIR/bin/sdkman-init.sh"

step "Installing Java 21 (Temurin)..."
if sdk list java 2>/dev/null | grep -q "21.*tem.*installed"; then
    warn_msg "Java 21 Temurin already installed"
else
    sdk install java 21-tem <<< "Y" || true
    done_msg "Java 21 Temurin"
fi

step "Installing Maven..."
if command -v mvn &>/dev/null; then
    warn_msg "Maven already installed"
else
    sdk install maven <<< "Y" || true
    done_msg "Maven"
fi

step "Installing Gradle..."
if command -v gradle &>/dev/null; then
    warn_msg "Gradle already installed"
else
    sdk install gradle <<< "Y" || true
    done_msg "Gradle"
fi

# -----------------------------------------------------------------------------
# 8. Tmux Plugin Manager
# -----------------------------------------------------------------------------
step "Installing Tmux Plugin Manager..."
TPM_DIR="$HOME/.tmux/plugins/tpm"
if [ -d "$TPM_DIR" ]; then
    warn_msg "TPM already installed"
else
    git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
    done_msg "TPM"
fi

# -----------------------------------------------------------------------------
# 9. fzf key bindings and completion
# -----------------------------------------------------------------------------
step "Setting up fzf..."
if [ -f "$HOME/.fzf.zsh" ]; then
    warn_msg "fzf already configured"
else
    "$(brew --prefix)/opt/fzf/install" --key-bindings --completion --no-update-rc --no-bash --no-fish
    done_msg "fzf key bindings"
fi

# -----------------------------------------------------------------------------
# 10. Starship prompt
# -----------------------------------------------------------------------------
step "Configuring Starship prompt..."
if [ -f "$HOME/.config/starship.toml" ]; then
    warn_msg "Starship config already exists"
else
mkdir -p "$HOME/.config"
cat > "$HOME/.config/starship.toml" << 'STARSHIP'
format = """$directory$character"""
right_format = """$git_branch$git_status$java$nodejs$aws"""

[character]
success_symbol = "[>](bold green)"
error_symbol = "[>](bold red)"

[directory]
truncation_length = 3
truncate_to_repo = true
style = "bold cyan"

[git_branch]
symbol = " "
style = "bold purple"
format = "[$symbol$branch(:$remote_branch)]($style) "

[git_status]
style = "bold red"

[java]
symbol = " "
style = "bold red"
format = "[$symbol($version)]($style) "

[nodejs]
symbol = " "
style = "bold green"
format = "[$symbol($version)]($style) "

[aws]
symbol = " "
style = "bold yellow"
format = "[$symbol($profile)(\\($region\\))]($style) "

[docker_context]
disabled = true

[kubernetes]
disabled = true
STARSHIP
done_msg "Starship config"
fi

# -----------------------------------------------------------------------------
# 11. Tmux config
# -----------------------------------------------------------------------------
step "Configuring tmux..."
if [ -f "$HOME/.tmux.conf" ]; then
    warn_msg "tmux config already exists"
else
cat > "$HOME/.tmux.conf" << 'TMUX'
# --- General ---
set -g default-terminal "tmux-256color"
set -ag terminal-overrides ",xterm-256color:RGB"
set -g history-limit 100000
set -g mouse on
set -g set-clipboard on
set -g base-index 1
setw -g pane-base-index 1
set -g renumber-windows on
set -g status-position top
set -sg escape-time 0

# --- Prefix ---
unbind C-b
set -g prefix C-a
bind C-a send-prefix

# --- Vi mode ---
setw -g mode-keys vi
bind -T copy-mode-vi v send-keys -X begin-selection
bind -T copy-mode-vi y send-keys -X copy-pipe-and-cancel "pbcopy"

# --- Pane navigation (vim-style) ---
bind h select-pane -L
bind j select-pane -D
bind k select-pane -U
bind l select-pane -R

# --- Splits ---
bind s split-window -v -c "#{pane_current_path}"
bind v split-window -h -c "#{pane_current_path}"

# --- Windows ---
bind H previous-window
bind L next-window
bind c new-window -c "#{pane_current_path}"

# --- Resize ---
bind -r C-h resize-pane -L 5
bind -r C-j resize-pane -D 5
bind -r C-k resize-pane -U 5
bind -r C-l resize-pane -R 5

# --- Reload ---
bind r source-file ~/.tmux.conf \; display "Config reloaded"

# --- Plugins ---
set -g @plugin 'tmux-plugins/tpm'
set -g @plugin 'tmux-plugins/tmux-sensible'
set -g @plugin 'tmux-plugins/tmux-yank'
set -g @plugin 'tmux-plugins/tmux-resurrect'
set -g @plugin 'tmux-plugins/tmux-continuum'
set -g @plugin 'catppuccin/tmux'

set -g @continuum-restore 'on'
set -g @catppuccin_flavor 'mocha'

# --- Initialize TPM (keep at bottom) ---
run '~/.tmux/plugins/tpm/tpm'
TMUX
done_msg "tmux config"
fi

# -----------------------------------------------------------------------------
# 12. Git global config
# -----------------------------------------------------------------------------
step "Configuring Git..."
git config --global init.defaultBranch main
git config --global core.editor "zed --wait"
git config --global push.autoSetupRemote true
git config --global pull.rebase true
git config --global fetch.prune true
git config --global diff.colorMoved zebra
git config --global rerere.enabled true
git config --global column.ui auto
git config --global branch.sort -committerdate

if [ -z "$(git config --global user.name)" ]; then
    echo ""
    read -p "Git user.name: " git_name
    git config --global user.name "$git_name"
fi
if [ -z "$(git config --global user.email)" ]; then
    read -p "Git user.email: " git_email
    git config --global user.email "$git_email"
fi
done_msg "Git config"

# -----------------------------------------------------------------------------
# 13. Zsh config (.zshrc)
# -----------------------------------------------------------------------------
step "Writing .zshrc..."
if [ -f "$HOME/.zshrc" ]; then
    warn_msg ".zshrc already exists"
else
cat > "$HOME/.zshrc" << 'ZSHRC'
# =============================================================================
# Oh My Zsh Configuration
# =============================================================================
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""  # Disabled - using Starship prompt instead

plugins=(
    git
    aws
    docker
    docker-compose
    node
    npm
    macos
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-completions
)

fpath+=${ZSH_CUSTOM:-${ZSH:-~/.oh-my-zsh}/custom}/plugins/zsh-completions/src
source $ZSH/oh-my-zsh.sh

# =============================================================================
# Environment
# =============================================================================
export LANG=en_US.UTF-8
export EDITOR="zed --wait"
export VISUAL="zed --wait"

# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# =============================================================================
# NVM / Node
# =============================================================================
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# =============================================================================
# SDKMAN / Java
# =============================================================================
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"

# =============================================================================
# CLI Tool Integrations
# =============================================================================
# Starship prompt
eval "$(starship init zsh)"

# Zoxide (smart cd)
eval "$(zoxide init zsh)"

# fzf
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'

# Direnv
eval "$(direnv hook zsh)"

# =============================================================================
# Aliases
# =============================================================================
# --- Modern CLI replacements ---
alias cat="bat"
alias ls="eza"
alias l="eza -la --icons"
alias lt="eza --tree --level=2 --icons"
alias la="eza -la --icons --git"

# --- Git shortcuts ---
alias gc="git commit"
alias gca="git commit --amend"
alias gp="git pull"
alias gpu="git push"
alias gst="git status"
alias glog="git log --oneline --graph --decorate"
alias gdiff="git diff"
alias gco="git checkout"
alias gb="git branch"
alias ga="git add"
alias gaa="git add -A"

# --- Docker ---
alias dco="docker compose"
alias dps="docker ps"
alias dl="docker logs -f"

# --- Utilities ---
alias cl="clear"
alias zshrc="zed ~/.zshrc"
alias reload="source ~/.zshrc"
alias dev="cd ~/dev"

# --- AWS ---
alias awsw="aws sts get-caller-identity"

# =============================================================================
# Functions (inspired by omerxx/dotfiles)
# =============================================================================

# Fuzzy cd into directory
fcd() {
    local dir
    dir=$(fd --type d --hidden --follow --exclude .git . "${1:-.}" | fzf)
    [ -n "$dir" ] && cd "$dir"
}

# Fuzzy open file in Zed
fz() {
    local file
    file=$(fd --type f --hidden --follow --exclude .git | fzf --preview 'bat --color=always --line-range :50 {}')
    [ -n "$file" ] && zed "$file"
}

# cd + list
cx() { cd "$@" && l; }

# Create dir and cd into it
mkcd() { mkdir -p "$@" && cd "$_"; }
ZSHRC
done_msg ".zshrc"
fi

# -----------------------------------------------------------------------------
# 14. Create project directories
# -----------------------------------------------------------------------------
step "Creating project directories..."
mkdir -p ~/dev/{projects,sandbox,scripts}
done_msg "~/dev/projects, ~/dev/sandbox, ~/dev/scripts"

# =============================================================================
# Done
# =============================================================================
echo ""
echo -e "${GREEN}=============================================${NC}"
echo -e "${GREEN}   Setup complete!${NC}"
echo -e "${GREEN}=============================================${NC}"
echo ""
echo "Installed:"
echo "  Shell:      Oh My Zsh + Starship prompt"
echo "  IDE:        Zed"
echo "  Java:       21 (Temurin) via SDKMAN + Maven + Gradle"
echo "  Node:       LTS via NVM + TypeScript"
echo "  SQL:        DBeaver Community"
echo "  AWS:        AWS CLI v2"
echo "  Git:        Configured (editor: Zed)"
echo "  Terminal:   tmux + fzf + bat + eza + zoxide + fd + ripgrep"
echo ""
echo "Next steps:"
echo "  1. Restart your terminal (or run: source ~/.zshrc)"
echo "  2. In tmux, press Ctrl-A + I to install tmux plugins"
echo "  3. Run 'aws configure' to set up AWS credentials"
echo "  4. Open Zed and sign in to enable AI features"
echo ""
