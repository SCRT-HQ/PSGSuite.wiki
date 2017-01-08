# Info
This section goes into detail on how to manage users, licenses and custom schemas using this module.


***


# User Management

## Creating Users
* To create new users, you would use the _New-GoogUser_ function.

### New-GoogUser

_Help Contents_
```
NAME
    New-GoogUser
    
SYNOPSIS
    Create a new Google user
    
    
SYNTAX
    New-GoogUser [-PrimaryEmail] <String> [-GivenName] <String> [-FamilyName] <String> [-Password] <String> [[-ChangePasswordAtNextLogin] <String>] [[-OrgUnitPath] <String>] [[-Suspended] <String>] [[-IncludeInGlobalAddressList] <String>] [[-IPWhitelisted] <String>] [[-AccessToken] <String>] 
    [[-P12KeyPath] <String>] [[-AppEmail] <String>] [[-AdminEmail] <String>] [<CommonParameters>]
    
    
DESCRIPTION
    Create a new Google user, allowing for full property setting on creation
    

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
        
    <CommonParameters>
        This cmdlet supports the common parameters: Verbose, Debug,
        ErrorAction, ErrorVariable, WarningAction, WarningVariable,
        OutBuffer, PipelineVariable, and OutVariable. For more information, see 
        about_CommonParameters (http://go.microsoft.com/fwlink/?LinkID=113216). 
    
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