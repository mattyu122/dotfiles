# dotfiles

Claude Code configuration — agents, commands, skills, rules, and plugin registry.

## What's in here

| Path | Contents |
|------|----------|
| `.claude/CLAUDE.md` | Global instructions for all projects |
| `.claude/settings.json` | Permissions, enabled plugins, env |
| `.claude/agents/` | 25 subagent definitions |
| `.claude/commands/` | 48 slash commands |
| `.claude/skills/` | 94 skill modules (from everything-claude-code) |
| `.claude/rules/` | Coding rules: common + TypeScript + Python |
| `.claude/plugins/installed_plugins.json` | Plugin registry |
| `.claude/plugins/known_marketplaces.json` | Marketplace sources |

## Install on a new machine

```bash
# 1. Clone
git clone https://github.com/mattyu122/dotfiles.git ~/dotfiles

# 2. Run the install script
cd ~/dotfiles && bash install.sh
```

The script symlinks `~/.claude` → `~/dotfiles/.claude` so changes are tracked automatically.

### Manual install (if you prefer copy over symlink)

```bash
cp -r ~/dotfiles/.claude/agents/   ~/.claude/agents/
cp -r ~/dotfiles/.claude/commands/ ~/.claude/commands/
cp -r ~/dotfiles/.claude/skills/   ~/.claude/skills/
cp -r ~/dotfiles/.claude/rules/    ~/.claude/rules/
cp    ~/dotfiles/.claude/CLAUDE.md ~/.claude/CLAUDE.md
cp    ~/dotfiles/.claude/settings.json ~/.claude/settings.json
cp    ~/dotfiles/.claude/plugins/installed_plugins.json ~/.claude/plugins/
cp    ~/dotfiles/.claude/plugins/known_marketplaces.json ~/.claude/plugins/
```

## Keeping in sync

After any changes to `~/.claude/` on your main machine:

```bash
cd ~/dotfiles && git add -A && git commit -m "sync claude config" && git push
```

On another machine:

```bash
cd ~/dotfiles && git pull
```
