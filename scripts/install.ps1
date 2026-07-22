[CmdletBinding()]
param(
    [switch]$Force
)

$ErrorActionPreference = 'Stop'

$SkillName = "simple-experiment-loop"
$SourceDir = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Definition)

function Install-For {
    param(
        [string]$TargetDir,
        [string]$AgentType
    )
    $Dest = Join-Path $TargetDir $SkillName

    if (Test-Path $Dest) {
        if (-not $Force) {
            Write-Warning "Destination already exists: $Dest"
            Write-Warning "Use -Force to overwrite."
            return
        }
        Write-Host "Overwriting existing installation at $Dest"
        Remove-Item -Recurse -Force $Dest
    }

    if (-not (Test-Path $TargetDir)) {
        New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
    }

    New-Item -ItemType Directory -Path $Dest | Out-Null
    $SkillPath = Join-Path $Dest "SKILL.md"
    Copy-Item (Join-Path $SourceDir "SKILL.md") $SkillPath

    if ($AgentType -eq "copilot") {
        $Content = Get-Content $SkillPath -Raw
        if ($Content -match '(?s)^---\r?\nname:\s*(.*?)\r?\ndescription:\s*(.*?)\r?\n---\r?\n(.*)') {
            $Name = $Matches[1].Trim()
            $Desc = $Matches[2].Trim()
            $Rest = $Matches[3]
            $Xml = @"
<skill>
  <name>$Name</name>
  <description>$Desc</description>
</skill>

$Rest
"@
            $Xml | Set-Content $SkillPath -Encoding utf8
        }
    }

    Write-Host "✓ Installed $SkillName to $Dest"
}

Write-Host "Installing $SkillName..."

# Install for Copilot
Install-For -TargetDir (Join-Path $HOME ".copilot\skills") -AgentType "copilot"

# Install for Claude
Install-For -TargetDir (Join-Path $HOME ".claude\skills") -AgentType "claude"

Write-Host "Installation complete!"
