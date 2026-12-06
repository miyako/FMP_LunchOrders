# Object method: `MenuItems.itemsList`

_(no description)_

## Source

```4d
Case of 
	: (FORM Event.code=On Double Clicked)
		If (Form.selectedItem#Null)
			OpenWindow("MenuItemDetail"; String(Form.selectedItem.name); New object("item"; Form.selectedItem); True)
			MenuItems_reload()
		End if 
End case
```
