$ErrorActionPreference = 'Stop'

$SkillName = "simple-experiment-loop"
$SourceDir = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Definition)

function Install-For {
    param([string]$TargetDir)
    $Dest = Join-Path $TargetDir $SkillName

    if (-not (Test-Path $TargetDir)) {
        New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
    }

    if (Test-Path $Dest) {
        Remove-Item -Recurse -Force $Dest
    }

    Copy-Item -Recurse $SourceDir $Dest
    
    # Clean up non-skill files
    $GitDir = Join-Path $Dest ".git"
    $ExamplesDir = Join-Path $Dest "examples"
    $ScriptsDir = Join-Path $Dest "scripts"
    
    if (Test-Path $GitDir) { Remove-Item -Recurse -Force $GitDir }
    if (Test-Path $ExamplesDir) { Remove-Item -Recurse -Force $ExamplesDir }
    if (Test-Path $ScriptsDir) { Remove-Item -Recurse -Force $ScriptsDir }

    Write-Host "✓ Installed $SkillName to $Dest"
}

Write-Host "Installing $SkillName..."

# Install for Copilot
Install-For (Join-Path $HOME ".copilot\skills")

# Install for Claude
Install-For (Join-Path $HOME ".claude\skills")

Write-Host "Installation complete!"
