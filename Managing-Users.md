# Info
This section goes into detail on how to manage users, licenses and custom schemas using this module.


***


# User Management

## Creating Users
* To create new users, you would use the _New-GoogUser_ function.

### New-GoogUser

_Examples_  
* `New-GoogUser -PrimaryEmail john.smith@domain.com -GivenName John -FamilyName Smith -Password Password123`  
* `New-GoogUser -PrimaryEmail john.smith@domain.com -GivenName John -FamilyName Smith -Password Password123 -ChangePasswordAtNextLogin True -OrgUnitPath "/Users/New Hires" -IncludeInGlobalAddressList True`


_Help Contents_
```
NAME
    New-GoogUser
    
SYNOPSIS
    Create a new Google user
    
    
SYNTAX
    New-GoogUser [-PrimaryEmail] <String> [-GivenName] <String> [-FamilyName] <String> [-Password] <String> [[-ChangePasswordAtNextLogin] <String>] [[-OrgUnitPath] <String>] [[-Suspended] <String>] [[-IncludeInGlobalAddressList] <String>] [[-IPWhitelisted] <String>] [[-AccessToken] <String>] [[-P12KeyPath] <String>] [[-AppEmail] <String>] [[-AdminEmail] <String>] [<CommonParameters>]
    

PARAMETERS
    -PrimaryEmail <String>
        
    -GivenName <String>
        
    -FamilyName <String>
        
    -Password <String>
        
    -ChangePasswordAtNextLogin <String>
        
    -OrgUnitPath <String>
        
    -Suspended <String>
        
    -IncludeInGlobalAddressList <String>
        
    -IPWhitelisted <String>
        
    -AccessToken <String>
        
    -P12KeyPath <String>
        
    -AppEmail <String>
        
    -AdminEmail <String>

    -------------------------- EXAMPLE 1 --------------------------
    
    PS C:\>New-GoogUser -PrimaryEmail john.smith@domain.com -GivenName John -FamilyName Smith -Password Password123 -ChangePasswordAtNextLogin True -OrgUnitPath "/Users/New Hires" -IncludeInGlobalAddressList True
```


## Updating Users


## Removing Users


## Creating Users


***


# User License Management

## Creating Users


***


# Custom Schema Management

## Creating Users