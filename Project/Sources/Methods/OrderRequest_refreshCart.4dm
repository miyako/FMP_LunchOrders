// Rebuilds the cart list and total inside the OrderRequest form.

var $total : Integer
var $i : Integer

For ($i; 0; Form.cart.length-1)
	$total:=$total+Form.cart[$i].price
End for 
Form.totalText:="合計 ¥"+String($total)
Form.cartCount:=String(Form.cart.length)+" 点"
