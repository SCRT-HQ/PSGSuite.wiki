# Update-GSGmailLabel

## SYNOPSIS
Updates Gmail label information for the specified labelid

## SYNTAX

```
Update-GSGmailLabel [-LabelId] <String[]> [[-LabelListVisibility] <String>] [[-MessageListVisibility] <String>]
 [[-Name] <String>] [-BackgroundColor <String>] [-TextColor <String>] [-User <String>] [<CommonParameters>]
```

## DESCRIPTION
Updates Gmail label information for the specified labelid

## EXAMPLES

### EXAMPLE 1
```
Update-GSGmailLabel -User user@domain.com -LabelId Label_79 -BackgroundColor Black -TextColor Bermuda
```

Updates the specified Gmail label with new background and text colors

### EXAMPLE 2
```
Get-GSGmailLabel | Where-Object {$_.LabelListVisibility -eq 'labelShowIfUnread'} | Update-GSGmailLabel -LabelListVisibility labelShow -BackgroundColor Bermuda -TextColor Tundora
```

Updates all labels with LabelListVisibility of 'labelShowIfUnread' with new background and text colors and sets all of them to always show

## PARAMETERS

### -LabelId
The unique Id of the label to update

```yaml
Type: String[]
Parameter Sets: (All)
Aliases: Id

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -LabelListVisibility
The visibility of the label in the label list in the Gmail web interface.

Acceptable values are:
* "labelHide": Do not show the label in the label list.
* "labelShow": Show the label in the label list.
(Default)
* "labelShowIfUnread": Show the label if there are any unread messages with that label.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 2
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -MessageListVisibility
The visibility of messages with this label in the message list in the Gmail web interface.

Acceptable values are:
* "hide": Do not show the label in the message list.
* "show": Show the label in the message list.
(Default)

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 3
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Name
The display name of the label

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: 4
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -BackgroundColor
The background color of the label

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

### -TextColor
The text color of the label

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

### -User
The user to update label information for

Defaults to the AdminEmail user

```yaml
Type: String
Parameter Sets: (All)
Aliases: PrimaryEmail, UserKey, Mail

Required: False
Position: Named
Default value: $Script:PSGSuite.AdminEmail
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable.
For more information, see about_CommonParameters (http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS
