# New-GSAdminRoleAssignment

## SYNOPSIS
Creates a new Admin Role Assignment

## SYNTAX

```
New-GSAdminRoleAssignment [-AssignedTo] <String[]> -RoleId <Int64> [-OrgUnitId <String>] [-ScopeType <String>]
 [<CommonParameters>]
```

## DESCRIPTION
Creates a new Admin Role Assignment

## EXAMPLES

### EXAMPLE 1
```
Get-GSAdminRole
```

Gets the list of Admin Roles

### EXAMPLE 2
```
Get-GSAdminRole -RoleId '9191482342768644','9191482342768642'
```

Gets the admin roles matching the provided Ids

## PARAMETERS

### -AssignedTo
{{Fill AssignedTo Description}}

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -RoleId
{{Fill RoleId Description}}

```yaml
Type: Int64
Parameter Sets: (All)
Aliases:

Required: True
Position: Named
Default value: 0
Accept pipeline input: False
Accept wildcard characters: False
```

### -OrgUnitId
{{Fill OrgUnitId Description}}

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -ScopeType
{{Fill ScopeType Description}}

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: CUSTOMER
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
