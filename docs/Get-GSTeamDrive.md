# Get-GSTeamDrive

## SYNOPSIS
Gets information about a Team Drive

## SYNTAX

### List (Default)
```
Get-GSTeamDrive [[-User] <String>] [-Filter <String>] [-PageSize <Int32>] [<CommonParameters>]
```

### Get
```
Get-GSTeamDrive [-TeamDriveId <String[]>] [[-User] <String>] [<CommonParameters>]
```

## DESCRIPTION
Gets information about a Team Drive

## EXAMPLES

### EXAMPLE 1
```

```

## PARAMETERS

### -TeamDriveId
The unique Id of the Team Drive.
If excluded, the list of Team Drives will be returned

```yaml
Type: String[]
Parameter Sets: Get
Aliases: Id

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -User
The email or unique Id of the user with access to the Team Drive

```yaml
Type: String
Parameter Sets: (All)
Aliases: Owner, PrimaryEmail, UserKey, Mail

Required: False
Position: 1
Default value: $Script:PSGSuite.AdminEmail
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Filter
Query string for searching Team Drives.
See the "Search for Files and Team Drives" guide for the supported syntax: https://developers.google.com/drive/v3/web/search-parameters

PowerShell filter syntax here is supported as "best effort".
Please use Google's filter operators and syntax to ensure best results

```yaml
Type: String
Parameter Sets: List
Aliases: Q, Query

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -PageSize
The page size of the result set

```yaml
Type: Int32
Parameter Sets: List
Aliases:

Required: False
Position: Named
Default value: 100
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
