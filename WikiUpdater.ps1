git pull -f
$strings = @('# Getting Started
* [Home](Home)
* [Initial Setup](Initial-Setup)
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

. .\Build.ps1 -Task Compile
$modVerOut = (Get-ChildItem .\BuildOutput\PSGSuite -Directory).Name | Sort-Object | Select-Object -Last 1
$manifestPath = (Resolve-Path ".\BuildOutput\PSGSuite\$modVerOut\PSGSuite.psd1").Path
Import-Module $manifestPath -Force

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
