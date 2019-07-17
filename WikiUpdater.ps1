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

$prev = $env:NoNugetRestore
$env:NoNugetRestore = 'True'
. .\Build.ps1
$env:NoNugetRestore = $prev

Pop-Location

New-MarkdownHelp -Module PSGSuite -OutputFolder .\docs -NoMetadata -Force -Verbose

Get-ChildItem (Resolve-Path "..\PSGSuite\PSGSuite\Public").Path -Directory | Sort-Object Name | ForEach-Object {
    $strings += "### $($_.BaseName)"
    foreach ($function in (Get-ChildItem $_.FullName | Select-Object -ExpandProperty BaseName | Sort-Object)) {
        $strings += "* [$function]($function)"
    }
    $strings += ""
}

$strings += "# Badges`n"

$strings += @'
<div align="center">
  <img src="bin/img/psgsuite2.0.0.png" alt="PSGSuite 2.0.0 released!" />
  </br>
  </br>
  <!-- Azure Pipelines -->
  <a href="https://dev.azure.com/scrthq/SCRT%20HQ/_build/latest?definitionId=2">
    <img src="https://dev.azure.com/scrthq/SCRT%20HQ/_apis/build/status/PSGSuite-CI"
      alt="Azure Pipelines" title="Azure Pipelines" />
  </a>&nbsp;&nbsp;&nbsp;&nbsp;
  <!-- Discord -->
  <a href="https://discord.gg/G66zVG7">
    <img src="https://img.shields.io/discord/235574673155293194.svg?style=flat&label=Discord&logo=discord&color=purple"
      alt="Discord - Chat" title="Discord - Chat" />
  </a>&nbsp;&nbsp;&nbsp;&nbsp;
  <!-- Slack -->
  <a href="https://scrthq-slack-invite.herokuapp.com/">
    <img src="https://img.shields.io/badge/chat-on%20slack-orange.svg?style=flat&logo=slack"
      alt="Slack - Chat" title="Slack - Chat" />
  </a>&nbsp;&nbsp;&nbsp;&nbsp;
  <!-- Gitter -->
  <a href="https://gitter.im/PSGSuite/Lobby?utm_source=badge&utm_medium=badge&utm_campaign=pr-badge&utm_content=badge">
    <img src="https://img.shields.io/gitter/room/scrthq/PSGSuite.svg?logo=gitter&style=flat&color=red"
      alt="Gitter - Chat" title="Gitter - Chat" />
  </a>&nbsp;&nbsp;&nbsp;&nbsp;
  <!-- Codacy -->
  <a href="https://www.codacy.com/app/scrthq/PSGSuite?utm_source=github.com&amp;utm_medium=referral&amp;utm_content=scrthq/PSGSuite&amp;utm_campaign=Badge_Grade">
    <img src="https://api.codacy.com/project/badge/Grade/0d5203a1cf1945fe94c46b779eecb7f0"
      alt="Codacy" title="Codacy" />
  </a>
  </br>
  </br>
  <!-- PS Gallery -->
  <a href="https://www.PowerShellGallery.com/packages/PSGSuite">
    <img src="https://img.shields.io/powershellgallery/dt/PSGSuite.svg?style=flat&logo=powershell&color=blue"
      alt="PowerShell Gallery" title="PowerShell Gallery" />
  </a>&nbsp;&nbsp;&nbsp;&nbsp;
  <!-- GitHub Releases -->
  <a href="https://github.com/scrthq/PSGSuite/releases/latest">
    <img src="https://img.shields.io/github/downloads/scrthq/PSGSuite/total.svg?logo=github&color=blue"
      alt="GitHub Releases" title="GitHub Releases" />
  </a>&nbsp;&nbsp;&nbsp;&nbsp;
  <!-- GitHub Releases -->
  <a href="https://github.com/scrthq/PSGSuite/releases/latest">
    <img src="https://img.shields.io/github/release/scrthq/PSGSuite.svg?label=version&logo=github"
      alt="GitHub Releases" title="GitHub Releases" />
  </a>
</div>
'@

Set-Content -Path (Resolve-Path ".\_Sidebar.md").Path -Value $strings -Force

git add .
git commit -m "updated docs and sidebar @ $(Get-Date -Format "o")"
git push
