This page walks through how to setup the module prior to using it for the first time.  

Prerequites for this are:
* Powershell 3.0+
* G Suite SuperAdmin account


## Sections
1. [Installing the Module](https://github.com/nferrell/PSGSuite/wiki/Initial-Setup#installing-the-module)  
2. [Configuring the Service Account & OAuth Client](https://github.com/nferrell/PSGSuite/wiki/Initial-Setup#configuring-the-service-account--oauth-client)  
3. [Adding API Client Access in Admin Console](https://github.com/nferrell/PSGSuite/wiki/Initial-Setup#adding-api-client-access-in-admin-console)  
4. [Creating the PSGSuite Configuration File](https://github.com/nferrell/PSGSuite/wiki/Initial-Setup#creating-the-psgsuite-configuration-file)  


***
## Installing the Module
### From the Powershell Gallery
_**This will be slightly behind the GitHub repo. Please see below for installation instructions from the GitHub repo.** Installing items from the Gallery requires the latest version of the PowerShellGet module, which is available in Windows 10, in Windows Management Framework (WMF) 5.0, or in the MSI-based installer (for PowerShell 3 and 4)_  

1. Open Powershell and run the following command:  
    ```Install-Module -Name PSGSuite```

For more information, please visit the [PSGSuite page on the Powershell Gallery](https://www.powershellgallery.com/packages/PSGSuite)  

### From the GitHub release page  
1. [Click here](https://github.com/nferrell/PSGSuite/releases) to go to the latest releases, then download the *PSGSuite.zip* file attached to the release  
2. Right-click the downloaded zip, select Properties, then unblock the file.  
    _This is to prevent having to unblock each file individually after unzipping._ 
3. Unzip the archive.
4. (Optional) Place the module somewhere in your PSModulePath.  
    * You can view the paths listed by running: ```$env:PSModulePath```  

## Creating the Project, Service Account and P12 Keyfile in Google's Developer Console
1. [Click here to create a new project with the following API's enabled](https://console.developers.google.com/flows/enableapi?apiid=admin,appsactivity,calendar,drive,gmail,groupssettings,licensing,plus,contacts,urlshortener,sheets.googleapis.com):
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
  * URL Shortener API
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

3. Under API Manager >> Credentials, select the "OAuth Consent Screen" tab
4. In the "Product name shown to users" field, enter a product name (i.e. PSGSuite), then click Save. You will be taken back to the main Credentials tab.
5. Under API Manager >> Credentials, click the blue **Create credentials** drop-down, then select Service Account Key
6. On the Service Account drop down, create a new Service Account or choose a previously existing one
  * If creating a new Service Account, choose a memorable name and appropriate role in the project.
7. Set the Service Account Role to Project Owner.
8. **Select P12 for the key type**
9. Click the blue **Create** button to create the service account key and download the P12 key file. Once done, you will be taken back to the Credentials page.
  * **Save your P12 key file somewhere safe and treat it like a password -- Do not give this to anyone!!**
10. On the mid-right side of the credentials page, click 'Manage service accounts'
11. Click the menu icon on the far right next to the chosen/newly created service account, then select 'Edit'
12. Check the box to enable 'Enable Google Apps Domain-wide Delegation', then click Save
13. Under API Manager >> Library, choose the API's that you'd like to access via Powershell. Here are all the API's that this module uses so far:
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
  * URL Shortener API


## Adding API Client Access in Admin Console
1. Open a new tab or window to the [Google Admin Console](https://admin.google.com/)
2. Go to Security
3. Expand 'Advanced Settings'
4. Click 'Manage API client access'
5. Open your Developer's Console tab back up to the API Manager >> Credentials tab
6. Under OAuth 2.0 client IDs, find the OAuth 2.0 client for your service account. It will be named 'Client for [service account name]' and have a type of 'Service account client'
7. Find the Client ID listed on the credentials page. It should look like a long string of numbers, i.e. '11738838218296787661322'
8. Copy the Client ID, then switch back to the Admin Console
9. Paste the Client ID in the left field for 'Client Name'
10. Copy / paste the following scopes on the right field for 'One or more API scopes':

```
https://mail.google.com/,
https://sites.google.com/feeds,
https://www.google.com/m8/feeds/contacts,
https://www.googleapis.com/auth/activity,
https://www.googleapis.com/auth/admin.datatransfer,
https://www.googleapis.com/auth/admin.directory,
https://www.googleapis.com/auth/admin.directory.customer,
https://www.googleapis.com/auth/admin.directory.domain,
https://www.googleapis.com/auth/admin.directory.group,
https://www.googleapis.com/auth/admin.directory.orgunit,
https://www.googleapis.com/auth/admin.directory.user,
https://www.googleapis.com/auth/admin.directory.user.readonly,
https://www.googleapis.com/auth/admin.directory.resource.calendar,
https://www.googleapis.com/auth/admin.directory.userschema,
https://www.googleapis.com/auth/apps.groups.settings,
https://www.googleapis.com/auth/apps.licensing,
https://www.googleapis.com/auth/calendar,
https://www.googleapis.com/auth/drive,
https://www.googleapis.com/auth/gmail.settings.basic,
https://www.googleapis.com/auth/gmail.settings.sharing,
https://www.googleapis.com/auth/plus.login,
https://www.googleapis.com/auth/plus.me,
https://www.googleapis.com/auth/userinfo.email,
https://www.googleapis.com/auth/userinfo.profile,
https://www.googleapis.com/auth/urlshortener
```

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
3. Run the following command to create the config file using the values from Step 2 of this section:
    ```Set-PSGSuiteConfig -P12KeyPath {P12 Key Path} -AppEmail {App Email} -AdminEmail {Admin Email} -CustomerID {Customer ID} -Domain {Domain} -Preference {Preference} -ServiceAccountClientID {Service Account Client ID}```