# Method: `StoreDetail_reloadMenus`

| | |
|---|---|
| File | `Project/Sources/Methods/StoreDetail_reloadMenus.4dm` |
| Signature | _(none)_ |

## Description

Refreshes the menu list of the store being edited. Must run inside the StoreDetail form.

## Source

```4d
If (Form.store#Null)
	Form.menus:=Form.store.menuItems.orderBy("name asc")
	Form.menuCount:=String(Form.menus.length)+" 品"
Else
	Form.menus:=New collection()
	Form.menuCount:="0 品"
End if
Form.selectedMenu:=Null
```

## Calls

