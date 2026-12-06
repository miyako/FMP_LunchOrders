# Method: `OrderRequest_submit`

| | |
|---|---|
| File | `Project/Sources/Methods/OrderRequest_submit.4dm` |
| Signature | _(none)_ |

## Description

Creates one 依頼 record per cart row for the selected user, dated today. Must run inside the OrderRequest form.

## Source

```4d
var $o : cs.OrdersEntity
var $menu : cs.MenuItemsEntity
var $uid : Text
var $i : Integer
var $count : Integer

If (Form.selectedUserItem=Null)
	ALERT("依頼者を選択してください。")
	return 
End if 
If (Form.selectedUserItem.id="")
	ALERT("依頼者を選択してください。")
	return 
End if 
If (Form.cart.length=0)
	ALERT("メニューを選択してください。")
	return 
End if 
$uid:=Form.selectedUserItem.id

For ($i; 0; Form.cart.length-1)
	$menu:=ds.MenuItems.get(Form.cart[$i].menuID)
	If ($menu#Null)
		$o:=ds.Orders.new()
		$o.id:=Generate UUID
		$o.userID:=$uid
		$o.menuID:=$menu.id
		$o.price:=$menu.price
		$o.orderDate:=Current date
		$o.isSettled:=False
		$o.storeName:=$menu.storeName
		$o.itemName:=$menu.name
		$o.createdAt:=Stamp_Now()
		$o.modifiedAt:=$o.createdAt
		$o.save()
		$count:=$count+1
	End if 
End for 

Form.cart:=New collection()
OrderRequest_refreshCart()
ALERT(String($count)+" 件の注文を受け付けました。")
```

## Calls

- `OrderRequest_refreshCart()`
- `Stamp_Now()`
