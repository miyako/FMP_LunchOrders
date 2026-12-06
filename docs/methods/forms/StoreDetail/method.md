# Form method: `StoreDetail`

店舗詳細 — form method

## Source

```4d
var $store : cs.StoresEntity

Case of 
	: (FORM Event.code=On Load)
		$store:=Form.store
		If ($store#Null)
			If ($store.id="")
			End if 
		End if 
		StoreDetail_reloadMenus()
End case
```
