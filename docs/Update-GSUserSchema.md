---
external help file: PSGSuite-help.xml
Module Name: PSGSuite
online version:
schema: 2.0.0
---

# Update-GSUserSchema

## SYNOPSIS
Updates/patches a schema's configuration

## SYNTAX

```
Update-GSUserSchema [-SchemaId] <String> [-SchemaName <String>] [-Fields <SchemaFieldSpec[]>]
 [<CommonParameters>]
```

## DESCRIPTION
Updates/patches a schema's configuration

## EXAMPLES

### EXAMPLE 1
```
Update-GSUserSchema -SchemaId "9804800jfl08917304j" -SchemaName "SDK_2" -Fields (Add-GSUserSchemaField -FieldName "string2" -FieldType STRING -ReadAccessType ADMINS_AND_SELF)
```

This command will update the schema Id '9804800jfl08917304j' with the name "SDK_2" and add one field "string2" readable by ADMINS_AND_SELF

## PARAMETERS

### -SchemaId
The unique Id of the schema to update

```yaml
Type: String
Parameter Sets: (All)
Aliases: Schema

Required: True
Position: 1
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -SchemaName
The new schema name

```yaml
Type: String
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
Accept pipeline input: True (ByPropertyName)
Accept wildcard characters: False
```

### -Fields
New schema fields to set

Expects SchemaFieldSpec objects.
You can create these with the helper function Add-GSUserSchemaField, i.e.: Add-GSUserSchemaField -FieldName "date" -FieldType DATE -ReadAccessType ADMINS_AND_SELF

```yaml
Type: SchemaFieldSpec[]
Parameter Sets: (All)
Aliases:

Required: False
Position: Named
Default value: None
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
