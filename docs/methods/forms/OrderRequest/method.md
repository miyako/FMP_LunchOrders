# Form method: `OrderRequest`

注文する — form method

## Source

```4d
Case of 
	: (FORM Event.code=On Load)
		Form.cart:=New collection()
		Form.selectedMenu:=Null
		OrderRequest_loadMenus()
		OrderRequest_refreshCart()
End case
```
