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

Import-Module platyPS -Force
Import-Module ..\PSGSuite2\PSGSuite\PSGSuite.psd1 -Force

New-MarkdownHelp -Module PSGSuite -OutputFolder .\docs -NoMetadata -Force -Verbose

Get-ChildItem ..\PSGSuite2\PSGSuite\Public -Directory | Sort-Object Name | ForEach-Object {
    $strings += "### $($_.BaseName)"
    foreach ($function in (Get-ChildItem $_.FullName | Select-Object -ExpandProperty BaseName | Sort-Object)) {
        $strings += "* [$function]($function)"
    }
    $strings += ""
}
Set-Content -Path .\_Sidebar.md -Value $strings -Force

git pull -f
git add .
git commit -m "updated docs and sidebar @ $(Get-Date -Format "o")"
git push