param(
    [string]$ConfigDir = "$env:USERPROFILE\.config\opencode",
    [switch]$Help
)

$ErrorActionPreference = "Stop"

$sharedUtils = @'
function Write-Color($Text, $Color = "White") {
    Write-Host $Text -ForegroundColor $Color
}

function Get-YesNo($Prompt) {
    while ($true) {
        $r = Read-Host "$Prompt (y/n)"
        if ($r -eq 'y') { return $true }
        if ($r -eq 'n') { return $false }
    }
}
'@

function Write-Step($s) { Write-Host "`n==> $s" -ForegroundColor Cyan }
function Write-OK($s)   { Write-Host "  ✓ $s" -ForegroundColor Green }
function Write-NG($s)   { Write-Host "  ✗ $s" -ForegroundColor Red }

function Install-OpenCodeSetup {
    param([string]$SrcDir)

    $opencodeDir = if ($env:OPENCODE_CONFIG_DIR) { $env:OPENCODE_CONFIG_DIR } else { "$env:USERPROFILE\.config\opencode" }

    Write-Step "Target: $opencodeDir"

    # Skill dirs
    $skillDirs = @(
        "7zip", "academic-writing", "caveman", "critical-analysis",
        "ethics-review", "hypothesis-testing", "lateral-thinking",
        "literature-review", "memory-logger", "polish",
        "qualitative-research", "quantitative-analysis",
        "research-manager", "research-methodology", "research-synthesis",
        "screenshot", "skill-creator", "systematic-review",
        "using-opencode-researcher"
    )

    $srcSkills = Join-Path $SrcDir "skills"
    $dstSkills = Join-Path $opencodeDir "skills"

    Write-Step "Installing skills..."
    if (-not (Test-Path $dstSkills)) { New-Item -ItemType Directory -Path $dstSkills -Force | Out-Null }

    $count = 0
    foreach ($dir in $skillDirs) {
        $src = Join-Path $srcSkills $dir
        $dst = Join-Path $dstSkills $dir
        if (Test-Path (Join-Path $src "SKILL.md")) {
            if (-not (Test-Path $dst)) { New-Item -ItemType Directory -Path $dst -Force | Out-Null }
            Copy-Item -Recurse -Force "$src\*" "$dst\" -ErrorAction SilentlyContinue
            $count++
        }
    }
    Write-OK "$count skills installed"

    # Agents
    Write-Step "Installing agents..."
    $srcAgents = Join-Path $SrcDir "agents"
    $dstAgents = Join-Path $opencodeDir "agents"
    if (-not (Test-Path $dstAgents)) { New-Item -ItemType Directory -Path $dstAgents -Force | Out-Null }
    Copy-Item -Recurse -Force "$srcAgents\*" "$dstAgents\" -ErrorAction SilentlyContinue
    Write-OK "Agents installed"

    # AGENTS.md + SKILLS.md
    Write-Step "Installing config docs..."
    Copy-Item -Force (Join-Path $SrcDir "AGENTS.md") (Join-Path $opencodeDir "AGENTS.md") -ErrorAction SilentlyContinue
    Copy-Item -Force (Join-Path $SrcDir "SKILLS.md") (Join-Path $opencodeDir "SKILLS.md") -ErrorAction SilentlyContinue
    Write-OK "Config docs installed"

    # Scripts
    Write-Step "Installing scripts..."
    $srcScripts = Join-Path $SrcDir "scripts"
    $dstScripts = Join-Path $opencodeDir "scripts"
    if (-not (Test-Path $dstScripts)) { New-Item -ItemType Directory -Path $dstScripts -Force | Out-Null }
    Copy-Item -Recurse -Force "$srcScripts\*" "$dstScripts\" -ErrorAction SilentlyContinue
    Write-OK "Scripts installed"

    # opencode.jsonc from template
    Write-Step "Configuring MCP servers..."
    $tmpl = Join-Path $SrcDir "opencode.jsonc.template"
    $cfg  = Join-Path $opencodeDir "opencode.jsonc"

    if (-not (Test-Path $cfg)) {
        if (Test-Path $tmpl) {
            Copy-Item -Force $tmpl $cfg
            Write-OK "Created opencode.jsonc from template"
            Write-Host "  Edit $cfg to set your API keys and MCP paths" -ForegroundColor Yellow
        }
    } else {
        Write-OK "opencode.jsonc already exists (skipping)"
    }

    Write-Step "Healthcheck"
    if (Get-Command opencode -ErrorAction SilentlyContinue) {
        Write-OK "opencode CLI found"
    } else {
        Write-NG "opencode CLI not in PATH"
    }

    Write-Color "`n===== Install complete =====" Green
    Write-Host "Next steps:"
    Write-Host "  1. Edit $cfg with your API keys and MCP paths"
    Write-Host "  2. Ensure MCP servers are installed (see .env.example)"
    Write-Host "  3. Run: opencode"
}

# --- Main ---
Write-Color "===== OpenCode Dotfiles Installer =====" Cyan
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
Install-OpenCodeSetup -SrcDir $scriptDir
