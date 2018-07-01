# Get-GSAdminRole

## SYNOPSIS
Gets a specific Admin Role or the list of Admin Roles

## SYNTAX

### List (Default)
```
Get-GSAdminRole [-PageSize <Int32>] [<CommonParameters>]
```

### Get
```
Get-GSAdminRole [-RoleId] <String[]> [<CommonParameters>]
```

## DESCRIPTION
Gets a specific Admin Role or the list of Admin Roles

## EXAMPLES

### EXAMPLE 1
```
Get-GSUser
```

Gets the user info for the AdminEmail on the config

### EXAMPLE 2
```
Get-GSUser -Filter *
```

Gets the list of users

### EXAMPLE 3
```
Get-GSUser -Filter "IsAdmin -eq '$true'"
```

Gets the list of SuperAdmin users

### EXAMPLE 4
```
Get-GSUser -Filter "IsEnrolledIn2Sv -eq '$false'" -SearchBase /Contractors -SearchScope Subtree
```

Gets the list of users not currently enrolled in 2-Step Verification from the Contractors OrgUnit or any OrgUnits underneath it

## PARAMETERS

### -RoleId
{{Fill RoleId Description}}

```yaml
Type: String[]
Parameter Sets: Get
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PageSize
Page size of the result set

```yaml
Type: Int32
Parameter Sets: List
Aliases: MaxResults

Required: False
Position: Named
Default value: 500
Accept pipeline input: False
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable.
For more information, see about_CommonParameters (http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS
