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
Set-Content -Path (Resolve-Path ".\_Sidebar.md").Path -Value $strings -Force

git add .
git commit -m "updated docs and sidebar @ $(Get-Date -Format "o")"
git push
