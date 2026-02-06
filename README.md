# macOS Dev Environment Setup

Script de setup automatizado para ambiente de desenvolvimento no macOS (Apple Silicon).

**Stacks:** Java 21, Node/TypeScript, SQL, AWS, Git

Inspirado em [omerxx/dotfiles](https://github.com/omerxx/dotfiles).

## Uso

```bash
chmod +x setup.sh
./setup.sh
```

O script e idempotente — pode ser executado mais de uma vez sem duplicar instalacoes.

## O que e instalado

### Ferramentas base

| Ferramenta | Descricao | Link |
|---|---|---|
| [Xcode CLI Tools](https://developer.apple.com/xcode/resources/) | Compiladores e utilitarios de linha de comando da Apple (git, make, clang) | [developer.apple.com](https://developer.apple.com/xcode/resources/) |
| [Homebrew](https://brew.sh/) | Gerenciador de pacotes para macOS | [brew.sh](https://brew.sh/) |

### CLI - Ferramentas de desenvolvimento

| Ferramenta | Descricao | Link |
|---|---|---|
| [git](https://git-scm.com/) | Sistema de controle de versao distribuido | [git-scm.com](https://git-scm.com/) |
| [gh](https://cli.github.com/) | CLI oficial do GitHub para PRs, issues e repos direto do terminal | [cli.github.com](https://cli.github.com/) |
| [jq](https://jqlang.github.io/jq/) | Processador de JSON via linha de comando | [jqlang.github.io/jq](https://jqlang.github.io/jq/) |
| [wget](https://www.gnu.org/software/wget/) | Utilitario para download de arquivos via HTTP/FTP | [gnu.org/software/wget](https://www.gnu.org/software/wget/) |
| [curl](https://curl.se/) | Ferramenta para transferencia de dados via URLs | [curl.se](https://curl.se/) |
| [tree](https://oldmanprogrammer.net/source.php?dir=projects/tree) | Exibe estrutura de diretorios em formato de arvore | [oldmanprogrammer.net](https://oldmanprogrammer.net/source.php?dir=projects/tree) |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | Busca em conteudo de arquivos extremamente rapida (substituto do `grep`) | [github.com/BurntSushi/ripgrep](https://github.com/BurntSushi/ripgrep) |

### CLI - Experiencia no terminal

| Ferramenta | Descricao | Link |
|---|---|---|
| [tmux](https://github.com/tmux/tmux) | Multiplexador de terminal — gerencia multiplas sessoes, janelas e paineis | [github.com/tmux/tmux](https://github.com/tmux/tmux) |
| [fzf](https://github.com/junegunn/fzf) | Buscador fuzzy interativo para arquivos, historico e mais | [github.com/junegunn/fzf](https://github.com/junegunn/fzf) |
| [fd](https://github.com/sharkdp/fd) | Alternativa moderna e rapida ao `find` | [github.com/sharkdp/fd](https://github.com/sharkdp/fd) |
| [bat](https://github.com/sharkdp/bat) | Clone do `cat` com syntax highlighting e integracao com git | [github.com/sharkdp/bat](https://github.com/sharkdp/bat) |
| [eza](https://github.com/eza-community/eza) | Substituto moderno do `ls` com icones e cores | [github.com/eza-community/eza](https://github.com/eza-community/eza) |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | `cd` inteligente que aprende os diretorios mais acessados | [github.com/ajeetdsouza/zoxide](https://github.com/ajeetdsouza/zoxide) |
| [starship](https://starship.rs/) | Prompt minimalista e rapido, customizavel para qualquer shell | [starship.rs](https://starship.rs/) |
| [direnv](https://direnv.net/) | Carrega/descarrega variaveis de ambiente automaticamente por diretorio | [direnv.net](https://direnv.net/) |

### CLI - Utilitarios

| Ferramenta | Descricao | Link |
|---|---|---|
| [awscli](https://aws.amazon.com/cli/) | CLI oficial da AWS para gerenciar servicos na nuvem | [aws.amazon.com/cli](https://aws.amazon.com/cli/) |
| [stow](https://www.gnu.org/software/stow/) | Gerenciador de symlinks para organizar dotfiles | [gnu.org/software/stow](https://www.gnu.org/software/stow/) |
| [htop](https://htop.dev/) | Visualizador interativo de processos (substituto do `top`) | [htop.dev](https://htop.dev/) |
| [tldr](https://tldr.sh/) | Paginas de manual simplificadas com exemplos praticos | [tldr.sh](https://tldr.sh/) |

### Apps (Casks)

| App | Descricao | Link |
|---|---|---|
| [DBeaver Community](https://dbeaver.io/) | Cliente SQL universal com suporte a PostgreSQL, MySQL, Oracle e mais | [dbeaver.io](https://dbeaver.io/) |
| [WezTerm](https://wezfurlong.org/wezterm/) | Emulador de terminal com GPU rendering e configuracao em Lua | [wezfurlong.org/wezterm](https://wezfurlong.org/wezterm/) |

### Shell - Oh My Zsh + Plugins

| Ferramenta | Descricao | Link |
|---|---|---|
| [Oh My Zsh](https://ohmyz.sh/) | Framework para gerenciar configuracao do Zsh | [ohmyz.sh](https://ohmyz.sh/) |
| [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) | Sugere comandos baseado no historico enquanto voce digita | [github.com/zsh-users/zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) |
| [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) | Syntax highlighting para comandos no terminal | [github.com/zsh-users/zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) |
| [zsh-completions](https://github.com/zsh-users/zsh-completions) | Completions adicionais para diversos comandos | [github.com/zsh-users/zsh-completions](https://github.com/zsh-users/zsh-completions) |

### Node.js

| Ferramenta | Descricao | Link |
|---|---|---|
| [NVM](https://github.com/nvm-sh/nvm) | Gerenciador de versoes do Node.js | [github.com/nvm-sh/nvm](https://github.com/nvm-sh/nvm) |
| [Node.js](https://nodejs.org/) | Runtime JavaScript (versao LTS) | [nodejs.org](https://nodejs.org/) |
| [TypeScript](https://www.typescriptlang.org/) | Superset tipado de JavaScript | [typescriptlang.org](https://www.typescriptlang.org/) |
| [ts-node](https://github.com/TypeStrong/ts-node) | Execucao direta de arquivos TypeScript sem compilar | [github.com/TypeStrong/ts-node](https://github.com/TypeStrong/ts-node) |
| [npm-check-updates](https://github.com/raineorshine/npm-check-updates) | Verifica e atualiza versoes de dependencias no `package.json` | [github.com/raineorshine/npm-check-updates](https://github.com/raineorshine/npm-check-updates) |

### Java

| Ferramenta | Descricao | Link |
|---|---|---|
| [SDKMAN](https://sdkman.io/) | Gerenciador de versoes para SDKs Java (JDK, Maven, Gradle) | [sdkman.io](https://sdkman.io/) |
| [Java 21 Temurin](https://adoptium.net/) | JDK 21 LTS da Eclipse Adoptium | [adoptium.net](https://adoptium.net/) |
| [Maven](https://maven.apache.org/) | Ferramenta de build e gerenciamento de dependencias para Java | [maven.apache.org](https://maven.apache.org/) |
| [Gradle](https://gradle.org/) | Sistema de build flexivel para projetos JVM | [gradle.org](https://gradle.org/) |

### Plugins tmux

| Plugin | Descricao | Link |
|---|---|---|
| [TPM](https://github.com/tmux-plugins/tpm) | Gerenciador de plugins do tmux | [github.com/tmux-plugins/tpm](https://github.com/tmux-plugins/tpm) |
| [tmux-sensible](https://github.com/tmux-plugins/tmux-sensible) | Configuracoes padrao sanes para tmux | [github.com/tmux-plugins/tmux-sensible](https://github.com/tmux-plugins/tmux-sensible) |
| [tmux-yank](https://github.com/tmux-plugins/tmux-yank) | Copia texto do tmux para o clipboard do sistema | [github.com/tmux-plugins/tmux-yank](https://github.com/tmux-plugins/tmux-yank) |
| [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect) | Salva e restaura sessoes do tmux apos reboot | [github.com/tmux-plugins/tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect) |
| [tmux-continuum](https://github.com/tmux-plugins/tmux-continuum) | Salvamento automatico e restauracao continua de sessoes | [github.com/tmux-plugins/tmux-continuum](https://github.com/tmux-plugins/tmux-continuum) |
| [catppuccin/tmux](https://github.com/catppuccin/tmux) | Tema Catppuccin (Mocha) para tmux | [github.com/catppuccin/tmux](https://github.com/catppuccin/tmux) |

## Pos-instalacao

1. Reinicie o terminal ou execute `source ~/.zshrc`
2. No tmux, pressione `Ctrl-A + I` para instalar os plugins
3. Configure a AWS com `aws configure`
