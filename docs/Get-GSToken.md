# Get-GSToken

## SYNOPSIS
Requests an Access Token for REST API authentication.
Defaults to 3600 seconds token expiration time.

## SYNTAX

```
Get-GSToken [-Scopes] <String[]> [[-AdminEmail] <String>] [[-AppEmail] <String>] [[-P12KeyPath] <String>]
 [<CommonParameters>]
```

## DESCRIPTION
Requests an Access Token for REST API authentication.
Defaults to 3600 seconds token expiration time.

## EXAMPLES

### EXAMPLE 1
```
$Token = Get-GSToken -Scopes 'https://www.google.com/m8/feeds' -AdminEmail $User
```

$headers = @{
    Authorization = "Bearer $($Token)"
    'GData-Version' = '3.0'
}

## PARAMETERS

### -Scopes
{{Fill Scopes Description}}

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: Scope

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -AdminEmail
{{Fill AdminEmail Description}}

```yaml
Type: String
Parameter Sets: (All)
Aliases: User

Required: False
Position: 2
Default value: $Script:PSGSuite.AdminEmail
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

### -P12KeyPath
{{Fill P12KeyPath Description}}

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: $Script:PSGSuite.P12KeyPath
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
