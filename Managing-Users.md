# Info
This section goes into detail on how to manage users using this module.


***


# User Management

## Creating Users

### New-GoogUser

_Details_
```
NAME
    New-GoogUser
    
SYNOPSIS
    Create a new Google user
    
    
SYNTAX
    New-GoogUser [-PrimaryEmail] <String> [-GivenName] <String> [-FamilyName] <String> [-Password] <String> [[-ChangePasswordAtNextLogin] <String>] [[-OrgUnitPath] <String>] [[-Suspended] <String>] [[-IncludeInGlobalAddressList] <String>] [[-IPWhitelisted] <String>] [[-AccessToken] <String>] 
    [[-P12KeyPath] <String>] [[-AppEmail] <String>] [[-AdminEmail] <String>] [<CommonParameters>]
    
    
DESCRIPTION
    Create a new Google user, allowing for full property setting on cration
    

PARAMETERS
    -PrimaryEmail <String>
        
        Required?                    true
        Position?                    1
        Default value                
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -GivenName <String>
        
        Required?                    true
        Position?                    2
        Default value                
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -FamilyName <String>
        
        Required?                    true
        Position?                    3
        Default value                
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -Password <String>
        
        Required?                    true
        Position?                    4
        Default value                
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -ChangePasswordAtNextLogin <String>
        
        Required?                    false
        Position?                    5
        Default value                
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -OrgUnitPath <String>
        
        Required?                    false
        Position?                    6
        Default value                
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -Suspended <String>
        
        Required?                    false
        Position?                    7
        Default value                
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -IncludeInGlobalAddressList <String>
        
        Required?                    false
        Position?                    8
        Default value                
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -IPWhitelisted <String>
        
        Required?                    false
        Position?                    9
        Default value                
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -AccessToken <String>
        
        Required?                    false
        Position?                    10
        Default value                
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -P12KeyPath <String>
        
        Required?                    false
        Position?                    11
        Default value                $Script:PSGoogle.P12KeyPath
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -AppEmail <String>
        
        Required?                    false
        Position?                    12
        Default value                $Script:PSGoogle.AppEmail
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    -AdminEmail <String>
        
        Required?                    false
        Position?                    13
        Default value                $Script:PSGoogle.AdminEmail
        Accept pipeline input?       false
        Accept wildcard characters?  false
        
    <CommonParameters>
        This cmdlet supports the common parameters: Verbose, Debug,
        ErrorAction, ErrorVariable, WarningAction, WarningVariable,
        OutBuffer, PipelineVariable, and OutVariable. For more information, see 
        about_CommonParameters (http://go.microsoft.com/fwlink/?LinkID=113216). 
    
INPUTS
    
OUTPUTS
    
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