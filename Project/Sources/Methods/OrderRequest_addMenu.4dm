// Adds a menu item to the order cart. $menu is a cs.MenuItemsEntity.
// Must run inside the OrderRequest form.

#DECLARE($menu : cs.MenuItemsEntity)

var $row : Object

If ($menu=Null)
	return 
End if 
$row:=New object()
$row.menuID:=$menu.id
$row.label:=$menu.orderLabel
$row.price:=$menu.price
$row.priceText:="¥"+String($menu.price)
Form.cart.push($row)
OrderRequest_refreshCart()
