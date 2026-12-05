// 注文する — form method

Case of 
	: (FORM Event.code=On Load)
		Form.cart:=New collection()
		Form.selectedMenu:=Null
		OrderRequest_loadMenus()
		OrderRequest_refreshCart()
End case 
