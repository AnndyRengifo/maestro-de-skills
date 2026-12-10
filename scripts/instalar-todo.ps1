# maestro-de-skills · instalador completo (Windows / PowerShell)
# Firma: AnndyRengifo · https://github.com/AnndyRengifo
# Uso:  irm https://raw.githubusercontent.com/AnndyRengifo/maestro-de-skills/main/scripts/instalar-todo.ps1 | iex
#   o:  pwsh -File scripts/instalar-todo.ps1 [-SoloMaestro]
param([switch]$SoloMaestro)
$ErrorActionPreference = 'Continue'
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) { Write-Error 'No se encontró la CLI "claude". Instala Claude Code primero: https://claude.com/claude-code'; exit 1 }

function Add-Mkt($src) { Write-Host "-> marketplace $src" -ForegroundColor Cyan; claude plugin marketplace add $src }
function Install-Plg($id) { Write-Host "-> plugin $id" -ForegroundColor Green; claude plugin install $id --scope user }

# 1. El maestro
Add-Mkt 'AnndyRengifo/maestro-de-skills'
Install-Plg 'maestro-de-skills@maestro-de-skills'
if ($SoloMaestro) { Write-Host 'Listo. Reinicia Claude Code.'; exit 0 }

# 2. Plugins que el maestro sabe enrutar
Add-Mkt 'anthropics/claude-plugins-official'
'superpowers','code-simplifier','frontend-design','mattpocock-skills','data','vercel','canva','playwright','claude-code-setup' | ForEach-Object { Install-Plg "$_@claude-plugins-official" }

$mkts = [ordered]@{
  'openai/codex-plugin-cc'                  = @('codex@openai-codex')
  'sakibsadmanshajib/antigravity-plugin'    = @('antigravity@antigravity')
  'Yeachan-Heo/oh-my-claudecode'            = @('oh-my-claudecode@omc')
  'wondelai/skills'                         = @('ux-design@wondelai-skills','marketing-cro@wondelai-skills','sales-influence@wondelai-skills','product-innovation@wondelai-skills')
  'coreyhaines31/marketingskills'           = @('marketing-skills@marketingskills')
  'nextlevelbuilder/ui-ux-pro-max-skill'    = @('ui-ux-pro-max@ui-ux-pro-max-skill')
  'Leonxlnx/taste-skill'                    = @('taste-skill@taste-skill')
  'heygen-com/hyperframes'                  = @('hyperframes@hyperframes')
  'wuyoscar/GPT-Image2-Skill'               = @('gpt-image@wuyoscar-skills')
  'Jakeschincariol/youtube-agent-skill'     = @('youtube-agent@youtube-agent-skill')
  'Jakeschincariol/day-trader-skill'        = @('day-trader-skill@day-trader-skill')
}
foreach ($k in $mkts.Keys) { Add-Mkt $k; $mkts[$k] | ForEach-Object { Install-Plg $_ } }

# 3. Skills sueltas y referencias de video
$skills = Join-Path $env:USERPROFILE '.claude\skills'
$refs   = Join-Path $env:USERPROFILE '.claude\referencias'
New-Item -ItemType Directory -Force $skills, $refs | Out-Null
if (Get-Command git -ErrorAction SilentlyContinue) {
  @{ 'animation-styles' = 'https://github.com/deenukhan/animation-styles.git'; 'ffmpeg-skill' = 'https://github.com/kajisho5/ffmpeg-skill.git' }.GetEnumerator() | ForEach-Object {
    $d = Join-Path $skills $_.Key; if (-not (Test-Path $d)) { git clone --depth 1 $_.Value $d }
  }
  $v = Join-Path $refs 'awesome-opus5-5-videos'; if (-not (Test-Path $v)) { git clone --depth 1 https://github.com/yihui-dev/awesome-opus5-5-videos.git $v }
} else { Write-Warning 'git no está instalado: se omiten animation-styles, ffmpeg-skill y las referencias de video.' }

Write-Host "`nListo. Reinicia Claude Code y escribe /plugin para revisar lo instalado." -ForegroundColor Yellow
