# Add-GSCourseMaterialSet

## SYNOPSIS
Adds a Course Material Set for use when creating new Classroom Courses

## SYNTAX

### Fields
```
Add-GSCourseMaterialSet [-Title <String>] [-Materials <CourseMaterial[]>] [<CommonParameters>]
```

### InputObject
```
Add-GSCourseMaterialSet [-InputObject <UserAddress[]>] [<CommonParameters>]
```

## DESCRIPTION
Adds a Course Material Set for use when creating new Classroom Courses

## EXAMPLES

### EXAMPLE 1
```
$youTube = Add-GSCourseMaterialYouTubeVideo -Id sZDPth5zf1Q
```

Add-GSCourseMaterialSet -Title "YouTube Video" -Materials $youTube

## PARAMETERS

### -Title
Title for this set.

```yaml
Type: String
Parameter Sets: Fields
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -Materials
Materials attached to this set.

Use one of the following functions to create the appropriate types for this parameter:
* Add-GSCourseMaterialDriveFile
* Add-GSCourseMaterialForm
* Add-GSCourseMaterialLink
* Add-GSCourseMaterialYouTubeVideo

```yaml
Type: CourseMaterial[]
Parameter Sets: Fields
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: False
Accept wildcard characters: False
```

### -InputObject
Used for pipeline input of an existing CourseMaterialSet objects to strip the extra attributes and prevent errors

```yaml
Type: UserAddress[]
Parameter Sets: InputObject
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByValue)
Accept wildcard characters: False
```

### CommonParameters
This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable, -InformationAction, -InformationVariable, -OutVariable, -OutBuffer, -PipelineVariable, -Verbose, -WarningAction, and -WarningVariable.
For more information, see about_CommonParameters (http://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

## RELATED LINKS
