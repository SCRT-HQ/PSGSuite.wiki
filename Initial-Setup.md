<!-- TOC -->

* [Prerequisites](#prerequisites)
* [Installing the Module](#installing-the-module)
    * [From the PowerShell Gallery](#from-the-powershell-gallery)
    * [From the GitHub release page](#from-the-github-release-page)
    * [Build from the GitHub repo](#build-from-the-github-repo)
* [Creating the Project, Service Account and P12 Keyfile in Google's Developer Console](#creating-the-project-service-account-and-p12-keyfile-in-googles-developer-console)
* [Adding API Client Access in Admin Console](#adding-api-client-access-in-admin-console)
* [Creating the PSGSuite Configuration File](#creating-the-psgsuite-configuration-file)

<!-- /TOC -->

***

## Prerequisites
In order to use this module, you will need the following:
* PowerShell 4.0+ or PowerShell Core 6+
* G Suite account (SuperAdmin needed for full functionality of the module)

***

## Installing the Module
### From the PowerShell Gallery
_**This will be slightly behind the GitHub repo. Please see below for installation instructions from the GitHub repo.** Installing items from the Gallery requires the latest version of the PowerShellGet module, which is available in Windows 10, in Windows Management Framework (WMF) 5.0, or in the MSI-based installer (for PowerShell 3 and 4)_

1. Open Powershell and run the following command:
    `Install-Module -Name PSGSuite -Scope CurrentUser`

For more information, please visit the [PSGSuite page on the Powershell Gallery](https://www.powershellgallery.com/packages/PSGSuite)


### From the GitHub release page
_**This will be equal to the Powershell Gallery, usually**_

**IMPORTANT: You MUST have the module 'Configuration' installed as a prerequiste! Installing the module from the repo source or the release page does not automatically install dependencies!!**

1. [Click here](https://github.com/nferrell/PSGSuite/releases) to go to the latest releases, then download the *PSGSuite.zip* file attached to the release
2. Right-click the downloaded zip, select Properties, then unblock the file.
    _This is to prevent having to unblock each file individually after unzipping._
3. Unzip the archive.
4. (Optional) Place the module somewhere in your PSModulePath.
    * You can view the paths listed by running the environment variable `$env:PSModulePath`


### Build from the GitHub repo
_**Bleeding edge fans, contributors, etc**_

**IMPORTANT: You MUST have the module 'Configuration' installed as a prerequiste! Installing the module from the repo source or the release page does not automatically install dependencies!!**

1. Clone the repo to your computer: `git clone https://github.com/scrthq/PSGSuite.git`
2. Open the cloned directory: `cd PSGSuite`
3. Build the module: `.\build.ps1`

Building with the default task list will automatically import the module at the end of the build.

If you'd like to import the compiled module in a new session, you can find it under the BuildOutput folder in the root of the repo.

**OR**

1. Fork the repo to your local
2. Import the module by loading the PSD1 file via full path or placing the local repo folder somewhere in your `$env:PSMODULEPATH`

***

## Creating the Project, Service Account and P12 Keyfile in Google's Developer Console
1. [Click here to create a new project with the following API's enabled](https://console.developers.google.com/flows/enableapi?apiid=admin,appsactivity,calendar,drive,gmail,groupssettings,licensing,plus,contacts,urlshortener,sheets.googleapis.com,tasks):
  * Admin SDK
  * Apps Activity API
  * Contacts API
  * Enterprise License Manager API
  * Gmail API
  * Google Calendar API
  * Google Drive API
  * Google Sheets API
  * Google+ API (Coming soon)
  * Groups Settings API
  * Tasks API
  * URL Shortener API
  * Google Classroom API (if you are using Google Classroom, e.g. for G Suite Education accounts)
2. Leave the dropdown set to 'Create a project' and click the blue 'Continue' button
3. On the next screen, it will run the wizard to assist in adding credentials. Click the blue link that says 'service account' right above the '**Which API are you using?**' question to go to the Service Account Creation page.
4. On the Service Accounts page, click the blue button on the top of the screen to 'CREATE SERVICE ACCOUNT'
5. Set the following information on the Service Account creation window:
    * Service account name
        * _This is whatever you want to make it_
    * Role
        * _Set this to Project > Owner_
    * CHECK the box to **Furnish a new private key**
    * Set **Key type** to **P12**
    * CHECK the box to **Enable G Suite Domain-wide Delegation**
    * Enter a name in bottom field for 'Product name for the consent screen'
6. Click the blue 'CREATE' button
7. You should have downloaded a P12 key file in your browser and be back on the Service Accounts screen. You should now see your new service account listed, with DwD showing under the Options column on the far right.
    > **If you do not see "DwD" under the options, enable it before continuing by...**
    >    1. Click on Manage Service accounts on the far right side of the screen
    >    2. Click the 3 dots button at the right side of the service account you just created and click edit
    >    3. Check the box to allow "Enable G Suite Domain-wide Delegation" and click save
8. Click the link under where it says DwD to 'View Client ID'. You will be taken to a page that lists the AppEmail (e.g. _psgsuite@kindred-spirit-20183.iam.gserviceaccount.com_) and the ServiceAccountClientID (e.g. _10264827741861193783987_). Save these two in a Notepad, you will need them when you fill out the configuration.
9. Under [API Manager >> Library](https://console.developers.google.com/apis/dashboard), make sure the following API's are showing as enabled:
  * Admin SDK
  * Apps Activity API
  * Contacts API
  * Enterprise License Manager API
  * Gmail API
  * Google Calendar API
  * Google Drive API
  * Google Sheets API
  * Google+ API
  * Groups Settings API
  * Tasks API
  * URL Shortener API

***

## Adding API Client Access in Admin Console
1. Open a new tab or window to the [Google Admin Console](https://admin.google.com/)
2. Go to Security
3. Expand 'Advanced Settings'
4. Click 'Manage API client access'
5. Take the ServiceAccountClientID you copied to Notepad earlier (e.g. _10264827741861193783987_) and paste it in the left field for 'Client Name'
    * If you have already set up a PSGSuiteConfig, you can retrieve your ServiceAccountClientId by running `(Show-PSGSuiteConfig).ServiceAccountClientId`
6. Copy / paste the following scopes together on the right field for 'One or more API scopes':

```
https://apps-apis.google.com/a/feeds/emailsettings/2.0/,
https://mail.google.com/,
https://sites.google.com/feeds,
https://www.google.com/m8/feeds/contacts,
https://www.googleapis.com/auth/activity,
https://www.googleapis.com/auth/admin.datatransfer,
https://www.googleapis.com/auth/admin.directory,
https://www.googleapis.com/auth/admin.directory.customer,
https://www.googleapis.com/auth/admin.directory.device.mobile,
https://www.googleapis.com/auth/admin.directory.domain,
https://www.googleapis.com/auth/admin.directory.group,
https://www.googleapis.com/auth/admin.directory.group.member,
https://www.googleapis.com/auth/admin.directory.orgunit,
https://www.googleapis.com/auth/admin.directory.rolemanagement,
https://www.googleapis.com/auth/admin.directory.rolemanagement.readonly,
https://www.googleapis.com/auth/admin.directory.user,
https://www.googleapis.com/auth/admin.directory.user.readonly,
https://www.googleapis.com/auth/admin.directory.user.security,
https://www.googleapis.com/auth/admin.directory.resource.calendar,
https://www.googleapis.com/auth/admin.directory.userschema,
https://www.googleapis.com/auth/admin.reports.audit.readonly,
https://www.googleapis.com/auth/admin.reports.usage.readonly,
https://www.googleapis.com/auth/apps.groups.settings,
https://www.googleapis.com/auth/apps.licensing,
https://www.googleapis.com/auth/calendar,
https://www.googleapis.com/auth/chat.bot,
https://www.googleapis.com/auth/drive,
https://www.googleapis.com/auth/gmail.settings.basic,
https://www.googleapis.com/auth/gmail.settings.sharing,
https://www.googleapis.com/auth/plus.login,
https://www.googleapis.com/auth/plus.me,
https://www.googleapis.com/auth/tasks,
https://www.googleapis.com/auth/tasks.readonly,
https://www.googleapis.com/auth/urlshortener,
https://www.googleapis.com/auth/userinfo.email,
https://www.googleapis.com/auth/userinfo.profile,
https://www.googleapis.com/auth/classroom.courses,
https://www.googleapis.com/auth/classroom.rosters,
https://www.googleapis.com/auth/classroom.rosters.readonly,
https://www.googleapis.com/auth/classroom.profile.emails,
https://www.googleapis.com/auth/classroom.profile.photos,
https://www.googleapis.com/auth/classroom.coursework.me,
https://www.googleapis.com/auth/classroom.coursework.students,
https://www.googleapis.com/auth/classroom.announcements,
https://www.googleapis.com/auth/classroom.guardianlinks.students,
https://www.googleapis.com/auth/classroom.push-notifications
```

**If you are using PSGSuite with Google Classrom, please also copy/paste the following scopes:**

```
,https://www.googleapis.com/auth/classroom.courses,
https://www.googleapis.com/auth/classroom.rosters,
https://www.googleapis.com/auth/classroom.rosters.readonly,
https://www.googleapis.com/auth/classroom.profile.emails,
https://www.googleapis.com/auth/classroom.profile.photos,
https://www.googleapis.com/auth/classroom.coursework.me,
https://www.googleapis.com/auth/classroom.coursework.students,
https://www.googleapis.com/auth/classroom.announcements,
https://www.googleapis.com/auth/classroom.guardianlinks.students,
https://www.googleapis.com/auth/classroom.push-notifications
```

* _Although the module does not use all of these scopes currently, additional functions are being built to leverage this entire list._

***

## Creating the PSGSuite Configuration File
1. Import the module:
    * Module located in PSModulePath: ```Import-Module PSGSuite```
    * or somewhere else: ```Import-Module C:\Path\To\PSGSuite\PSGSuite.psd1```
2. Have the following information available to paste during Step 3:
    * **P12 Key Path**: This is the full path to the P12 file that you created during Step 9 of [Configuring the Service Account & OAuth Client](https://github.com/nferrell/PSGSuite/wiki/Initial-Setup#configuring-the-service-account--oauth-client)
    * **App Email**: This is email address for the service account created earlier. It will look something like this:
        * _{service account name}_@_{project name}_.iam.gserviceaccount.com
    * **Admin Email**: This is email address for the SuperAdmin account that created the project (usually your email)
    * **Customer ID**: This is the Customer ID of the G Suite account. If you do not know it currently, you can set it later. After importing the module, you can run ```Get-GSUser``` and view the Customer ID in the response.
    * **Domain**: This is the primary domain name for the customer, i.e. _scrthq.com_
    * **Preference**: This is referenced by certain functions that allow either the Customer ID or Domain to be queried against. You can choose between "CustomerID" or "Domain" for this value.
    * **Service Account Client ID**: This stores the Service Account Client ID to allow easy callback without having to open the project page. It is purely a convenience parameter. The Service Account Client ID is the large integer that you copy during Steps 7 & 8 while [Adding API Client Access in Admin Console](https://github.com/nferrell/PSGSuite/wiki/Initial-Setup#adding-api-client-access-in-admin-console)
3. Run the following command to create the config file using the values from Step 2 of this section to replace the variables below:

```powershell
Set-PSGSuiteConfig -ConfigName MyConfig -SetAsDefaultConfig -P12KeyPath $P12KeyPath -AppEmail $AppEmail -AdminEmail $AdminEmail -CustomerID $CustomerID -Domain $Domain -Preference $Preference -ServiceAccountClientID $ServiceAccountClientID
```

Here's another way to set multiple configs at the same time:

```powershell
@(
    @{
        SetAsDefaultConfig     = $true
        ConfigName             = "main"
        P12KeyPath             = "C:\P12s\PSGSuite.p12"
        AppEmail               = "psgsuite@developer-shore.iam.gserviceaccount.com"
        AdminEmail             = "admin@mydomain.io"
        CustomerID             = "C021xxxxxx"
        Domain                 = "mydomain.io"
        Preference             = "CustomerID"
        ServiceAccountClientID = "98723498723489723498239"
    }
    @{
        ConfigName             = "client1"
        P12KeyPath             = "C:\P12s\PSGSuite-theirdomain.p12"
        AppEmail               = "psgsuite@theirdomain.iam.gserviceaccount.com"
        AdminEmail             = "admin@theirdomain.io"
        CustomerID             = "C092xxxxxx"
        Domain                 = "theirdomain.io"
        Preference             = "CustomerID"
        ServiceAccountClientID = "12399898494949494994949"
    }
) | ForEach-Object {
    $props = $_
    Set-PSGSuiteConfig @props
}
```
