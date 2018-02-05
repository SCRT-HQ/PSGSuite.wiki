---
external help file: PSGSuite-help.xml
Module Name: PSGSuite
online version:
schema: 2.0.0
---

# Get-GSGroup

## SYNOPSIS
Gets the specified group's information.
Returns the full group list if -Group is excluded

## SYNTAX

### List (Default)
```
Get-GSGroup [-Fields <String[]>] [-Where_IsAMember <String>] [-PageSize <Int32>] [<CommonParameters>]
```

### Get
```
Get-GSGroup [[-Group] <String[]>] [-Fields <String[]>] [<CommonParameters>]
```

## DESCRIPTION
Gets the specified group's information.
Returns the full group list if -Group is excluded.
Designed for parity with Get-ADGroup (although Google's API is unable to 'Filter' for groups)

## EXAMPLES

### EXAMPLE 1
```
Get-GSGroup -Where_IsAMember "joe@domain.com"
```

Gets the list of groups that joe@domain.com is a member of

## PARAMETERS

### -Group
The list of groups you would like to retrieve info for.
If excluded, returns the group list instead

```yaml
Type: String[]
Parameter Sets: Get
Aliases: Email

Required: False
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName, ByValue)
Accept wildcard characters: False
```

### -Fields
The fields to return in the response

```yaml
Type: String[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Where_IsAMember
Include a user email here to get the list of groups that user is a member of

```yaml
Type: String
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PageSize
Page size of the result set

Defaults to 200

```yaml
Type: Int32
Parameter Sets: List
Aliases: MaxResults

Required: False
Position: Named
Default value: 200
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
