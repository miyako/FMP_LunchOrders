// Refreshes the menu list of the store being edited.
// Must run inside the StoreDetail form.

If (Form.store#Null)
	Form.menus:=Form.store.menuItems.orderBy("name asc")
	Form.menuCount:=String(Form.menus.length)+" 品"
Else
	Form.menus:=New collection()
	Form.menuCount:="0 品"
End if
Form.selectedMenu:=Null
