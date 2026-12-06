# Object method: `Stores.storesList`

_(no description)_

## Source

```4d
Case of 
	: (FORM Event.code=On Double Clicked)
		If (Form.selectedStore#Null)
			OpenWindow("StoreDetail"; String(Form.selectedStore.name); New object("store"; Form.selectedStore); True)
			Stores_reload()
		End if 
End case
```
