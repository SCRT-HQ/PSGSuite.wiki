# Info
This section goes into detail on how to manage users, licenses and custom schemas using this module.

* [User Management](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#user-management)
    * [Creating Users](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#creating-users)
        * [New-GoogUser](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#new-googuser)
    * [Updating Users](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#updating-users)
        * [Update-GoogUser](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#update-googuser)
    * [Removing Users](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#removing-users)
        * [Remove-GoogUser](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#remove-googuser)
* [License Management](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#license-management)
* [Custom Schema Management](https://github.com/nferrell/PSGoogle/wiki/Managing-Users#custom-schema-management)

***


# User Management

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


***


# License Management

## Creating Users


***


# Custom Schema Management

## Creating Users