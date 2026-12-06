# Method: `OrderRequest_applyStoreFilter`

| | |
|---|---|
| File | `Project/Sources/Methods/OrderRequest_applyStoreFilter.4dm` |
| Signature | _(none)_ |

## Description

Rebuilds Form.menus from the store picked in the store listbox. Must run inside the OrderRequest form.

## Source

```4d
var $sid : Text

$sid:=""
If (Form.selectedStoreItem#Null)
	$sid:=Form.selectedStoreItem.id
End if 

If ($sid="")
	Form.menus:=ds.MenuItems.all().orderBy("store.name asc, name asc")
Else
	Form.menus:=ds.MenuItems.query("storeID = :1"; $sid).orderBy("name asc")
End if 
Form.selectedMenu:=Null
Form.menuCount:=String(Form.menus.length)+" 品"
```

## Calls

