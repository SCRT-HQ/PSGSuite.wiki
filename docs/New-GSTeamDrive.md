# New-GSTeamDrive

## SYNOPSIS
Creates a new Team Drive

## SYNTAX

```
New-GSTeamDrive [-Name] <String> [-User <String>] [-RequestId <String>] [-CanAddChildren]
 [-CanChangeTeamDriveBackground] [-CanComment] [-CanCopy] [-CanDeleteTeamDrive] [-CanDownload] [-CanEdit]
 [-CanListChildren] [-CanManageMembers] [-CanReadRevisions] [-CanRemoveChildren] [-CanRename]
 [-CanRenameTeamDrive] [-CanShare] [<CommonParameters>]
```

## DESCRIPTION
Creates a new Team Drive

## EXAMPLES

### EXAMPLE 1
```
New-GSTeamDrive -Name "Training Docs"
```

Creates a new Team Drive named "Training Docs"

## PARAMETERS

### -Name
The name of the Team Drive

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: True
Position: 1
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -User
The user to create the Team Drive for (must have permissions to create Team Drives)

```yaml
Type: String
Parameter Sets: (All)
Aliases: Owner, PrimaryEmail, UserKey, Mail

Required: False
Position: Named
Default value: $Script:PSGSuite.AdminEmail
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -RequestId
An ID, such as a random UUID, which uniquely identifies this user's request for idempotent creation of a Team Drive.
A repeated request by the same user and with the same request ID will avoid creating duplicates by attempting to create the same Team Drive.
If the Team Drive already exists a 409 error will be returned.

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: (New-Guid).ToString('N')
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanAddChildren
Whether the current user can add children to folders in this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanChangeTeamDriveBackground
Whether the current user can change the background of this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanComment
Whether the current user can comment on files in this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanCopy
Whether the current user can copy files in this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanDeleteTeamDrive
Whether the current user can delete this Team Drive.
Attempting to delete the Team Drive may still fail if there are untrashed items inside the Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanDownload
Whether the current user can download files in this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanEdit
Whether the current user can edit files in this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanListChildren
Whether the current user can list the children of folders in this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanManageMembers
Whether the current user can add members to this Team Drive or remove them or change their role

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanReadRevisions
Whether the current user can read the revisions resource of files in this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanRemoveChildren
Whether the current user can remove children from folders in this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanRename
Whether the current user can rename files or folders in this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanRenameTeamDrive
Whether the current user can rename this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
Accept pipeline input: False
Accept wildcard characters: False
```

### -CanShare
Whether the current user can share files or folders in this Team Drive

```yaml
Type: SwitchParameter
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: False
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
