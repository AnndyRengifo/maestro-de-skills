#!/usr/bin/env bash
# maestro-de-skills · instalador completo (macOS / Linux / WSL / Git Bash)
# Firma: AnndyRengifo · https://github.com/AnndyRengifo
# Uso:  curl -fsSL https://raw.githubusercontent.com/AnndyRengifo/maestro-de-skills/main/scripts/instalar-todo.sh | bash
#   o:  bash scripts/instalar-todo.sh [--solo-maestro]
set -u
command -v claude >/dev/null || { echo 'No se encontró la CLI "claude". Instala Claude Code primero: https://claude.com/claude-code' >&2; exit 1; }
mkt() { echo "-> marketplace $1"; claude plugin marketplace add "$1" || true; }
plg() { echo "-> plugin $1"; claude plugin install "$1" --scope user || true; }

# 1. El maestro
mkt AnndyRengifo/maestro-de-skills
plg maestro-de-skills@maestro-de-skills
[ "${1:-}" = "--solo-maestro" ] && { echo 'Listo. Reinicia Claude Code.'; exit 0; }

# 2. Plugins que el maestro sabe enrutar
mkt anthropics/claude-plugins-official
for p in superpowers code-simplifier frontend-design mattpocock-skills data vercel canva playwright claude-code-setup; do plg "$p@claude-plugins-official"; done
mkt openai/codex-plugin-cc;                plg codex@openai-codex
mkt sakibsadmanshajib/antigravity-plugin;  plg antigravity@antigravity
mkt Yeachan-Heo/oh-my-claudecode;          plg oh-my-claudecode@omc
mkt wondelai/skills;                       for p in ux-design marketing-cro sales-influence product-innovation; do plg "$p@wondelai-skills"; done
mkt coreyhaines31/marketingskills;         plg marketing-skills@marketingskills
mkt nextlevelbuilder/ui-ux-pro-max-skill;  plg ui-ux-pro-max@ui-ux-pro-max-skill
mkt Leonxlnx/taste-skill;                  plg taste-skill@taste-skill
mkt heygen-com/hyperframes;                plg hyperframes@hyperframes
mkt wuyoscar/GPT-Image2-Skill;             plg gpt-image@wuyoscar-skills
mkt Jakeschincariol/youtube-agent-skill;   plg youtube-agent@youtube-agent-skill
mkt Jakeschincariol/day-trader-skill;      plg day-trader-skill@day-trader-skill

# 3. Skills sueltas y referencias de video
S="$HOME/.claude/skills"; R="$HOME/.claude/referencias"; mkdir -p "$S" "$R"
if command -v git >/dev/null; then
  [ -d "$S/animation-styles" ] || git clone --depth 1 https://github.com/deenukhan/animation-styles.git "$S/animation-styles"
  [ -d "$S/ffmpeg-skill" ]     || git clone --depth 1 https://github.com/kajisho5/ffmpeg-skill.git "$S/ffmpeg-skill"
  [ -d "$R/awesome-opus5-5-videos" ] || git clone --depth 1 https://github.com/yihui-dev/awesome-opus5-5-videos.git "$R/awesome-opus5-5-videos"
else echo 'git no está instalado: se omiten animation-styles, ffmpeg-skill y las referencias de video.'; fi

echo; echo 'Listo. Reinicia Claude Code y escribe /plugin para revisar lo instalado.'
