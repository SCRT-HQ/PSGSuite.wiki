git pull -f
$strings = @('# Getting Started
* [Home](Home)
* [Initial Setup](Initial-Setup)
  * [Free Google Account Users and G Suite Users without SuperAdmin access](https://github.com/scrthq/PSGSuite/wiki/Initial-Setup#free-google-account-users-and-g-suite-users-without-superadmin-access)
* [Using With Multiple Computers or Admins](Using-With-Multiple-Computers-or-Admins)
* [Google API to PSGSuite Function Map](API-to-Function-Map) _(Work in Progress)_

# Examples

### User Automation
* _Content needed_

### Drive Management
* _Content needed_

# Function Help
')

Get-ChildItem .\docs | Remove-Item -Force

Import-Module platyPS -Force
Get-Module PSGSuite | Remove-Module -Force -ErrorAction SilentlyContinue

Push-Location "$($PSScriptRoot)\..\PSGSuite"

. .\Build.ps1

Pop-Location

New-MarkdownHelp -Module PSGSuite -OutputFolder .\docs -NoMetadata -Force -Verbose

Get-ChildItem (Resolve-Path "..\PSGSuite\PSGSuite\Public").Path -Directory | Sort-Object Name | ForEach-Object {
    $strings += "### $($_.BaseName)"
    foreach ($function in (Get-ChildItem $_.FullName | Select-Object -ExpandProperty BaseName | Sort-Object)) {
        $strings += "* [$function]($function)"
    }
    $strings += ""
}

$strings += "***`n`n## Badges`n"

$strings +=@'
<div align="center">
    <!-- PS Gallery -->
    <a href="https://www.PowerShellGallery.com/packages/PSGSuite">
        <img src="https://img.shields.io/powershellgallery/dt/PSGSuite.svg?style=flat"
        alt="PowerShell Gallery" title="PowerShell Gallery" />
    </a><br/>
    <!-- Azure Pipelines -->
    <a href="https://dev.azure.com/scrthq/SCRT%20HQ/_build/latest?definitionId=2">
        <img src="https://dev.azure.com/scrthq/SCRT%20HQ/_apis/build/status/PSGSuite-CI"
        alt="Azure Pipelines" title="Azure Pipelines" />
    </a><br/>
    <!-- Codacy -->
    <a href="https://www.codacy.com/app/scrthq/PSGSuite?utm_source=github.com&amp;utm_medium=referral&amp;utm_content=scrthq/PSGSuite&amp;utm_campaign=Badge_Grade">
        <img src="https://api.codacy.com/project/badge/Grade/0d5203a1cf1945fe94c46b779eecb7f0"
        alt="Codacy" title="Codacy" />
    </a><br/>
    <!-- Gitter -->
    <a href="https://gitter.im/PSGSuite/Lobby?utm_source=badge&utm_medium=badge&utm_campaign=pr-badge&utm_content=badge">
        <img src="https://badges.gitter.im/PSGSuite/Lobby.svg"
        alt="Gitter - Chat" title="Gitter - Chat" />
    </a><br/>
    <!-- Slack -->
    <a href="https://scrthq-slack-invite.herokuapp.com/">
        <img src="https://img.shields.io/badge/chat-on%20slack-orange.svg?style=flat&logo=slack"
        alt="Slack - Chat" title="Slack - Chat" />
    </a><br/>
</div>
'@

Set-Content -Path (Resolve-Path ".\_Sidebar.md").Path -Value $strings -Force

git add .
git commit -m "updated docs and sidebar @ $(Get-Date -Format "o")"
git push
