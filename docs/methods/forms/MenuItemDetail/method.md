# Form method: `MenuItemDetail`

メニュー詳細 — form method

## Source

```4d
var $st : cs.StoresEntity

Case of 
	: (FORM Event.code=On Load)
		Form.storeChoices:=ds.Stores.all().orderBy("name asc")
		Form.selectedStoreChoice:=Null
		If (Form.item#Null)
			If (Form.item.storeID#"")
				For each ($st; Form.storeChoices)
					If ($st.id=Form.item.storeID)
						Form.selectedStoreChoice:=$st
					End if 
				End for each 
			End if 
		End if 
		If (Form.selectedStoreChoice=Null)
			Form.selectedStoreChoice:=Form.storeChoices[0]
		End if 
End case
```
