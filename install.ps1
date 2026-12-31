# Adds this marketplace to Claude Code and installs every plugin in it.
$ErrorActionPreference = 'Stop'

$MarketplaceRepo = 'yagneshchouhan/claude-toolkit'
$MarketplaceName = 'yagnesh-toolkit'
$Plugins = @('ponytail', 'egm', 'agent-reach', 'rea', 'ui-ux-pro-max')

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Write-Error 'Claude Code is not installed. See https://code.claude.com/docs/en/overview'
    exit 1
}

claude plugin marketplace add $MarketplaceRepo
if ($LASTEXITCODE -ne 0) { claude plugin marketplace update $MarketplaceName }

$failed = @()
foreach ($plugin in $Plugins) {
    claude plugin install "$plugin@$MarketplaceName"
    if ($LASTEXITCODE -ne 0) { $failed += $plugin }
}

if ($failed.Count -gt 0) {
    Write-Error ("Failed to install: " + ($failed -join ', '))
    exit 1
}
Write-Host 'Done. Start a new Claude Code session to load the plugins.'
