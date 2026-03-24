# Developer Dotfiles

![Shell](https://img.shields.io/badge/Shell-Zsh%20%2F%20Bash-green?logo=gnu-bash)
![VS Code](https://img.shields.io/badge/VS%20Code-ready-007ACC?logo=visual-studio-code)
![Platform](https://img.shields.io/badge/Platform-macOS%20%2F%20Linux%20%2F%20WSL-lightgrey)
![License](https://img.shields.io/badge/license-MIT-green)

Curated developer dotfiles: Zsh config, Git aliases, VS Code settings, and terminal setup. Copy what you need — nothing is mandatory.

---

## What's Included

```
dotfiles/
├── .zshrc              # Zsh config with aliases and functions
├── .gitconfig          # Git config with 30+ aliases
├── .gitignore_global   # Global gitignore for macOS, Node, Python, editors
├── .editorconfig       # Consistent formatting across editors
├── vscode/
│   ├── settings.json   # VS Code settings
│   ├── keybindings.json
│   └── extensions.json # Recommended extensions
├── terminal/
│   ├── starship.toml   # Starship prompt config
│   ├── .tmux.conf      # tmux config
│   └── wezterm.lua     # WezTerm terminal config
└── install.sh          # Interactive install script
```

---

## Quick Start

```bash
# Clone
git clone https://github.com/vicnail1274-oss/developer-dotfiles ~/dotfiles
cd ~/dotfiles

# Run interactive installer
chmod +x install.sh
./install.sh
```

The installer asks before overwriting anything.

---

## Manual Install (Pick What You Want)

### Zsh / Shell

```bash
# Preview first
cat dotfiles/.zshrc

# Append to your existing config (safe)
cat dotfiles/.zshrc >> ~/.zshrc

# Or replace entirely
cp dotfiles/.zshrc ~/.zshrc
source ~/.zshrc
```

### Git

```bash
# Set up global gitconfig
cp dotfiles/.gitconfig ~/.gitconfig

# Or add just the aliases section to your existing config
git config --global include.path ~/dotfiles/.gitconfig
```

### Global gitignore

```bash
cp dotfiles/.gitignore_global ~/.gitignore_global
git config --global core.excludesfile ~/.gitignore_global
```

### VS Code

```bash
# macOS
cp dotfiles/vscode/settings.json "$HOME/Library/Application Support/Code/User/settings.json"

# Linux
cp dotfiles/vscode/settings.json "$HOME/.config/Code/User/settings.json"
```

---

## Highlighted Aliases

### Git shortcuts (`.gitconfig`)

```bash
git s        # status
git lg       # pretty log with graph
git co       # checkout
git cob      # checkout -b (new branch)
git cm       # commit -m
git pushf    # push --force-with-lease (safer than --force)
git undo     # reset HEAD~1 --mixed (undo last commit, keep changes)
git stash-all # stash including untracked files
git aliases  # list all git aliases
```

### Shell shortcuts (`.zshrc`)

```bash
# Navigation
..    # cd ..
...   # cd ../..

# Git
gs    # git status
ga    # git add
gc    # git commit
gp    # git push
gl    # git log --oneline

# Docker
dps   # docker ps
dexec # docker exec -it
dlogs # docker logs -f

# Misc
mkcd  # mkdir + cd
serve # python3 -m http.server 8000
myip  # show public IP
ports # show open ports
```

---

## Starship Prompt

The Starship config shows:
- Current directory
- Git branch + status
- Node.js / Python / Go version (when in relevant projects)
- Last command exit code
- Command execution time (for long commands)

Install Starship: `curl -sS https://starship.rs/install.sh | sh`

---

## VS Code Extensions (Recommended)

Extensions are listed in `vscode/extensions.json`. Install all with:

```bash
cat dotfiles/vscode/extensions.json | python3 -c "
import json, sys, subprocess
data = json.load(sys.stdin)
for ext in data.get('recommendations', []):
    subprocess.run(['code', '--install-extension', ext])
"
```

---

## Useful Dev Tools

Complement your dotfiles setup with these free browser-based tools from **[DevPlaybook](https://devplaybook.cc)**:

- [JSON Formatter](https://devplaybook.cc/tools/json-formatter) — Format and validate JSON without jq
- [Base64 Encoder/Decoder](https://devplaybook.cc/tools/base64) — Encode/decode quickly
- [Regex Tester](https://devplaybook.cc/tools/regex-tester) — Test grep/sed patterns
- [Hash Generator](https://devplaybook.cc/tools/hash) — SHA256/MD5 checksums
- [Color Converter](https://devplaybook.cc/tools/color-converter) — Hex, RGB, HSL
- [All 40+ tools →](https://devplaybook.cc)

---

## Platform Compatibility

| Config | macOS | Linux | WSL | Windows |
|--------|-------|-------|-----|---------|
| .zshrc | ✅ | ✅ | ✅ | ❌ (use WSL) |
| .gitconfig | ✅ | ✅ | ✅ | ✅ |
| .gitignore_global | ✅ | ✅ | ✅ | ✅ |
| VS Code | ✅ | ✅ | ✅ | ✅ |
| Starship | ✅ | ✅ | ✅ | ✅ |
| tmux | ✅ | ✅ | ✅ | ❌ |

---

## Contributing

PRs welcome — especially for Fish shell configs and Windows Terminal setup.

## License

[MIT](LICENSE)
