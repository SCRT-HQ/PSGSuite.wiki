# Get-GSToken

## SYNOPSIS
Gets a Service Account Access Token from Google Apps

## SYNTAX

```
Get-GSToken [-Scopes] <String[]> [[-P12KeyPath] <String>] [[-AppEmail] <String>] [[-AdminEmail] <String>]
 [<CommonParameters>]
```

## DESCRIPTION
Requests Access Token using Service Account and P12 key file, returns the token directly.
Defaults to 3600 seconds token expiration time.

## EXAMPLES

### EXAMPLE 1
```
$token = Get-GSToken -P12KeyPath "C:\PSGoogle.p12" -Scopes "https://www.googleapis.com/auth/admin.directory.user" -AppEmail "psg@nf.iam.gserviceaccount.com" -AdminEmail "google.admin.account@domain.com"
```

### EXAMPLE 2
```
$token = Get-GSToken
```

## PARAMETERS

### -Scopes
{{Fill Scopes Description}}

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

### -P12KeyPath
What is the full path to your Google Service Account's P12 key file?

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: $Script:PSGSuite.P12KeyPath
Accept pipeline input: False
Accept wildcard characters: False
```

### -AppEmail
{{Fill AppEmail Description}}

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: $Script:PSGSuite.AppEmail
Accept pipeline input: False
Accept wildcard characters: False
```

### -AdminEmail
{{Fill AdminEmail Description}}

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: $Script:PSGSuite.AdminEmail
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
