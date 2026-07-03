# opencode-setup

Complete opencode configuration with custom agents, parallel multi-model analysis, and 46 specialized skills. One-command restore to any machine.

## What's Included

### Configuration
- **AGENTS.md** — 826-line global instruction set (27 sections) covering TDD, grilling, quality gates, security, multi-model orchestration, and more
- **opencode.jsonc** — MCP server config (chrome-devtools)

### 7 Custom Agents
| Agent | Model | Specialty |
|-------|-------|-----------|
| `@deepseek` | DeepSeek V4 Flash Free | Fast code analysis, efficient planning |
| `@nemotron` | Nemotron 3 Ultra Free | Deep reasoning, logical analysis |
| `@mimo` | MiMo v2.5 Free | Multimodal reasoning, long-horizon tasks |
| `@northmini` | North Mini Code Free | Focused, fast code planning |
| `@bigpickle` | Big Pickle | Thorough architectural thinking |
| `@glm` | GLM 4.5 | Hybrid reasoning, structured solutions |
| `@qwen` | Qwen3 Coder Plus | Clean code, best practices |

### /multi Command
Run parallel multi-model analysis:
```
/multi @deepseek @nemotron @mimo analyze this codebase
/multi @bigpickle @northmini @glm fix this bug
```

### 46 Skills
All installed skills including:
- `writing-skills`, `writing-plans`, `writing-fragments`, `writing-shape`, `writing-beats`
- `find-skills`, `grill-me`, `grill-with-docs`
- `tdd`, `systematic-debugging`, `review`
- `ui-ux-pro-max`, `playwright-cli`
- `prototype`, `handoff`, `setup-pre-commit`
- And 31 more

## Quick Restore

```bash
# Clone the repo
git clone https://github.com/YOUR_USERNAME/opencode-setup.git
cd opencode-setup

# Run the restore script
bash scripts/restore.sh
```

The script will:
1. Back up your existing config (if any)
2. Restore AGENTS.md, agents, commands, and skills
3. Install npm dependencies
4. Verify everything is in place

## Manual Restore

```bash
# Config
cp config/AGENTS.md ~/.config/opencode/
cp config/opencode.jsonc ~/.config/opencode/

# Agents
mkdir -p ~/.config/opencode/agent
cp config/agent/*.md ~/.config/opencode/agent/

# Commands
mkdir -p ~/.config/opencode/command
cp config/command/*.md ~/.config/opencode/command/

# Skills
cp -r skills/* ~/.agents/skills/
```

## File Structure

```
opencode-setup/
├── README.md
├── LICENSE (MIT)
├── .gitignore
├── config/
│   ├── AGENTS.md           # 826 lines, 27 sections
│   ├── opencode.jsonc       # MCP config
│   ├── package.json         # Plugin deps
│   └── agent/               # 7 agent definitions
├── commands/
│   └── multi.md             # /multi parallel command
├── scripts/
│   └── restore.sh           # One-command restore
└── skills/                  # 46 skill directories
    ├── brainstorming/
    ├── tdd/
    ├── ui-ux-pro-max/
    └── ...
```

## Security

- No API keys, tokens, or credentials are stored in this repo
- The restore script backs up existing config before overwriting
- All skills are open-source and community-maintained

## License

MIT
