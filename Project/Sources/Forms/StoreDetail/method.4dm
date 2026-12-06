// 店舗詳細 — form method

var $store : cs.StoresEntity

Case of 
	: (FORM Event.code=On Load)
		$store:=Form.store
		If ($store#Null)
			If ($store.id="")
				// new record placeholder
			End if 
		End if 
		StoreDetail_reloadMenus()
End case 
