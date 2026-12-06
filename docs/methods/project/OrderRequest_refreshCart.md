# Method: `OrderRequest_refreshCart`

| | |
|---|---|
| File | `Project/Sources/Methods/OrderRequest_refreshCart.4dm` |
| Signature | _(none)_ |

## Description

Rebuilds the cart list and total inside the OrderRequest form.

## Source

```4d
var $total : Integer
var $i : Integer

For ($i; 0; Form.cart.length-1)
	$total:=$total+Form.cart[$i].price
End for 
Form.totalText:="合計 ¥"+String($total)
Form.cartCount:=String(Form.cart.length)+" 点"
```

## Calls

