# Info
This section goes into detail on how to manage users, licenses and custom schemas using this module.

* [User Management](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#user-management)
    * [Getting User Info](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#getting-user-info)
    * [Getting User Photos](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#getting-user-photos)
    * [Listing Users](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#listing-users)
    * [Creating Users](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#creating-users)
    * [Updating Users](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#updating-users)
    * [Removing Users](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#removing-users)
    * [Restoring Users](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#restoring-users)
* [License Management](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#license-management)
    * [Getting License Info](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#getting-license-info)
    * [Listing Licenses](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#listing-licenses)
    * [Removing Licenses](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#removing-licenses)
    * [Setting Licenses](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#setting-licenses)
    * [Updating Licenses](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#updating-license)
* [Custom Schema Management](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#custom-schema-management)
    * [Getting Custom Schema Info](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#getting-custom-schema-info)
    * [Listing Custom Schemas](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#listing-custom-schemas)
    * [Creating Custom Schemas](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#creating-custom-schemas)
    * [Removing Schemas](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#removing-schemas)
    * [Updating Schemas](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#updating-schemas)

***


# User Management

## Getting User Info
### Get-GoogUser
_This function pulls info for a specific user, including orgUnitPath, aliases, custom schema values, etc._
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
        * https://www.googleapis.com/auth/admin.directory.user.readonly
* Mandatory parameters:
	* User (must be the primary email address of an existing user in the domain)

_Examples_  
* `Get-GoogUser -User john.smith@domain.com -Projection Full -ViewType Admin_View`
* `Get-GoogUser john.smith@domain.com`

_Syntax_
```
Get-GoogUser [-User] <string> [-Projection {Basic | Custom | Full}] [-CustomFieldMask <string>] [-ViewType {Admin_View | Domain_Public}] [-Fields <string[]>] [-AccessToken <string>] [-P12KeyPath <string>] [-AppEmail <string>] [-AdminEmail <string>]  [<CommonParameters>]
```


## Getting User Photos
To get a user's photo, use the _Get-GoogUserPhoto_ function:

### Get-GoogUserPhoto
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
        * https://www.googleapis.com/auth/admin.directory.user.readonly
* Mandatory parameters:
	* User (must be the primary email address of an existing user in the domain)

_Examples_  
* `Get-GoogUserPhoto john.smith@domain.com`

_Syntax_
```
Get-GoogUserPhoto [-User] <string> [-AccessToken <string>] [-P12KeyPath <string>] [-AppEmail <string>] [-AdminEmail <string>]  [<CommonParameters>]
```


## Listing Users
To list all users in the domain or in a specific organizational unit, use the _Get-GoogUserList_ function:

### Get-GoogUserList
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
        * https://www.googleapis.com/auth/admin.directory.user.readonly
* Mandatory parameters:
	* _None_

_Examples_  
* `Get-GoogUserList -Verbose`
* `Get-GoogUserList -Query "orgUnitPath='/Users/New Hires'" -Verbose`
* `Get-GoogUserList -MaxResults 300 -Query "orgUnitPath='/Users'","email=john.smith@domain.com" -Verbose`


_Syntax_
```
Get-GoogUserList [[-Query] <String[]>] [[-PageSize] <Int32>] [[-OrderBy] <String>] [[-SortOrder] <String>] [[-AccessToken] <String>] [[-P12KeyPath] <String>] [[-AppEmail] <String>] [[-AdminEmail] <String>] [[-CustomerID] <String>] [[-Domain] <String>] [[-Preference] <String>] [<CommonParameters>]
```


## Creating Users
To create new users, use the _New-GoogUser_ function:

### New-GoogUser
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* PrimaryEmail (user's primary email, must be unique to the domain)
	* GivenName (user's first name)
	* FamilyName (user's last name)
	* Password (user's initial password)

_Examples_  
* `New-GoogUser -PrimaryEmail john.smith@domain.com -GivenName John -FamilyName Smith -Password Password123`  
* `New-GoogUser -PrimaryEmail john.smith@domain.com -GivenName John -FamilyName Smith -Password Password123 -ChangePasswordAtNextLogin True -OrgUnitPath "/Users/New Hires" -IncludeInGlobalAddressList True`


_Syntax_
```
New-GoogUser [-PrimaryEmail] <String> [-GivenName] <String> [-FamilyName] <String> [-Password] <String> [[-ChangePasswordAtNextLogin] <String>] [[-OrgUnitPath] <String>] [[-Suspended] <String>] [[-IncludeInGlobalAddressList] <String>] [[-IPWhitelisted] <String>] [[-AccessToken] <String>] [[-P12KeyPath] <String>] [[-AppEmail] <String>] [[-AdminEmail] <String>] [<CommonParameters>]
```


## Updating Users
To update existing users, use the _Update-GoogUser_ function:

### Update-GoogUser
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must be the primary email address of an existing user in the domain)

_Examples_  
* `Update-GoogUser -User john.smith@domain.com -PrimaryEmail johnathan.smith@domain.com -GivenName Johnathan -Suspended False`


_Syntax_
```
Update-GoogUser [-User] <String> [[-PrimaryEmail] <String>] [[-GivenName] <String>] [[-FamilyName] <String>] [[-Password] <String>] [[-ChangePasswordAtNextLogin] <String>] [[-OrgUnitPath] <String>] [[-Suspended] <String>] [[-IncludeInGlobalAddressList] <String>] [[-IPWhitelisted] <String>] [[-AccessToken] <String>] [[-P12KeyPath] <String>] [[-AppEmail] <String>] [[-AdminEmail] <String>] [<CommonParameters>]
```


## Removing Users
To remove users, use the _Remove-GoogUser_ function:

### Remove-GoogUser
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must be the primary email address of an existing user in the domain)

_Examples_  
* `Remove-GoogUser -User john.smith@domain.com -WhatIf`
* `Remove-GoogUser -User john.smith@domain.com -Confirm:$false`


_Syntax_
```
Remove-GoogUser [-User] <String> [[-AccessToken] <String>] [[-P12KeyPath] <String>] [[-AppEmail] <String>] [[-AdminEmail] <String>] [-WhatIf] [-Confirm] [<CommonParameters>]
```


## Restoring Users
To undelete users, use the _Restore-GoogUser_ function:

### Restore-GoogUser
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must be the primary email address of an existing user in the domain)
        * OrgUnitPath (the Org Unit path to restore the user to)

_Examples_  
* `Restore-GoogUser -User john.smith@domain.com -OrgUnitPath "/Users" -WhatIf`
* `Restore-GoogUser -User john.smith@domain.com -OrgUnitPath "/Users" -Confirm:$false`


_Syntax_
```
Restore-GoogUser [-User] <String> [-OrgUnitPath] <String> [-AccessToken <String>] [-P12KeyPath <String>] [-AppEmail <String>] [-AdminEmail <String>] [-WhatIf] [-Confirm] [<CommonParameters>]
```


***


# License Management

## Getting License Info
To get license info, use the _Get-GoogLicenseInfo_ function:

### Get-GoogLicenseInfo
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must be the primary email address of an existing user in the domain)
        * Either of the following:
            * CheckAllLicenseTypes (checks each license type and returns what's currently assigned to the user)
            * License <type> (checks for a specific license, returning that license info if so)

_Examples_  
* `Get-GoogLicenseInfo -User john.smith@domain.com -CheckAllLicenseTypes`
* `Get-GoogLicenseInfo -User john.smith@domain.com -License Google-Vault-Former-Employee`

_Syntax_
```
Get-GoogLicenseInfo -User <string> -CheckAllLicenseTypes [-AccessToken <string>] [-P12KeyPath <string>] [-AppEmail <string>] [-AdminEmail <string>]  [<CommonParameters>]

Get-GoogLicenseInfo -User <string> -License {Google-Apps-Unlimited | Google-Apps-For-Business | Google-Apps-For-Postini | Google-Apps-Lite | Google-Drive-storage-20GB | Google-Drive-storage-50GB | Google-Drive-storage-200GB | Google-Drive-storage-400GB | Google-Drive-storage-1TB | Google-Drive-storage-2TB | Google-Drive-storage-4TB | Google-Drive-storage-8TB | Google-Drive-storage-16TB | Google-Vault | Google-Vault-Former-Employee} [-AccessToken <string>] [-P12KeyPath <string>] [-AppEmail <string>] [-AdminEmail <string>]  [<CommonParameters>]
```


## Listing Licenses
To list all licenses in the domain, use the _Get-GoogLicenseList_ function:

### Get-GoogLicenseList
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must be the primary email address of an existing user in the domain)

_Examples_  
* `Get-GoogLicenseList `

_Syntax_
```

```


## Removing Licenses
To remove licenses, use the _Remove-GoogLicense_ function:

### Remove-GoogLicense
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must be the primary email address of an existing user in the domain)

_Examples_  
* `Remove-GoogLicense `

_Syntax_
```

```


## Setting Licenses
To set licenses, use the _Set-GoogLicense_ function:

### Set-GoogLicense
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must be the primary email address of an existing user in the domain)

_Examples_  
* `Set-GoogLicense `

_Syntax_
```

```


## Updating Licenses
To update licenses, use the _Update-GoogLicense_ function:

### Update-GoogLicense
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must be the primary email address of an existing user in the domain)

_Examples_  
* `Update-GoogLicense `

_Syntax_
```

```


***


# Custom Schema Management

## Getting Custom Schema Info
To get info about a specific custom schema, use the _Get-GoogUserSchemaInfo_ function:

### Get-GoogUserSchemaInfo
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must)

_Examples_  
* `Get-GoogUserSchemaInfo `

_Syntax_
```

```


## Listing Custom Schemas
To list all custom schemas, use the _Get-GoogUserSchemaList_ function:

### Get-GoogUserSchemaList
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must)

_Examples_  
* `Get-GoogUserSchemaList `

_Syntax_
```

```


## Creating Custom Schemas
To create custom schemas, use the _New-GoogUserSchema_ function:

### New-GoogUserSchema
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must)

_Examples_  
* `New-GoogUserSchema `

_Syntax_
```

```


## Removing Custom Schemas
To remove custom schemas, use the _Remove-GoogUserSchema_ function:

### Remove-GoogUserSchema
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must)

_Examples_  
* `Remove-GoogUserSchema `

_Syntax_
```

```


## Updating Custom Schemas
To update custom schemas, use the _Update-GoogUserSchema_ function:

### Update-GoogUserSchema
* Scope(s) required:
	* https://www.googleapis.com/auth/admin.directory.user
* Mandatory parameters:
	* User (must)

_Examples_  
* `Update-GoogUserSchema `

_Syntax_
```

```