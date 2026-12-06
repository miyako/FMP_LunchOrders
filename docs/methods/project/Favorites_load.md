# Method: `Favorites_load`

| | |
|---|---|
| File | `Project/Sources/Methods/Favorites_load.4dm` |
| Signature | _(none)_ |

## Description

Loads the favorite pickers in the Favorites form. Must run inside the Favorites form.

## Source

```4d
var $settings : cs.AppSettingsEntity
var $all : cs.MenuItemsSelection
var $m : cs.MenuItemsEntity
var $i : Integer
var $j : Integer
var $fid : Text

Form.allMenus:=New collection()
$all:=ds.MenuItems.all().orderBy("store.name asc, name asc")
For each ($m; $all)
	Form.allMenus.push(New object("id"; $m.id; "label"; $m.orderLabel))
End for each 

Form.favSel1:=Null
Form.favSel2:=Null
Form.favSel3:=Null
Form.settingsID:=""

$settings:=ds.AppSettings.all().first()
If ($settings#Null)
	Form.settingsID:=$settings.id
	$fid:=$settings.favoriteMenu1
	If ($fid#"")
		For ($j; 0; Form.allMenus.length-1)
			If (Form.allMenus[$j].id=$fid)
				Form.favSel1:=Form.allMenus[$j]
			End if 
		End for 
	End if 
	$fid:=$settings.favoriteMenu2
	If ($fid#"")
		For ($j; 0; Form.allMenus.length-1)
			If (Form.allMenus[$j].id=$fid)
				Form.favSel2:=Form.allMenus[$j]
			End if 
		End for 
	End if 
	$fid:=$settings.favoriteMenu3
	If ($fid#"")
		For ($j; 0; Form.allMenus.length-1)
			If (Form.allMenus[$j].id=$fid)
				Form.favSel3:=Form.allMenus[$j]
			End if 
		End for 
	End if 
End if
```

## Calls

