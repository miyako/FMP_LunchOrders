# Method: `Favorites_save`

| | |
|---|---|
| File | `Project/Sources/Methods/Favorites_save.4dm` |
| Signature | _(none)_ |

## Description

Saves the three favorite pickers back to AppSettings. Must run inside the Favorites form.

## Source

```4d
var $settings : cs.AppSettingsEntity
var $now : Text

If (Form.settingsID="")
	$settings:=ds.AppSettings.new()
	$settings.id:=Generate UUID
	$settings.systemTitle:="弁当とりまとめ"
	$settings.createdAt:=Stamp_Now()
Else
	$settings:=ds.AppSettings.get(Form.settingsID)
End if 

$now:=Stamp_Now()
If (Form.favSel1#Null)
	$settings.favoriteMenu1:=Form.favSel1.id
Else
	$settings.favoriteMenu1:=""
End if 
If (Form.favSel2#Null)
	$settings.favoriteMenu2:=Form.favSel2.id
Else
	$settings.favoriteMenu2:=""
End if 
If (Form.favSel3#Null)
	$settings.favoriteMenu3:=Form.favSel3.id
Else
	$settings.favoriteMenu3:=""
End if 
$settings.modifiedAt:=$now
$settings.save()
ALERT("オススメを保存しました。")
```

## Calls

- `Stamp_Now()`
