# Method: `OrdersOutput_buildMonth`

| | |
|---|---|
| File | `Project/Sources/Methods/OrdersOutput_buildMonth.4dm` |
| Signature | _(none)_ |

## Description

Builds the per-user monthly order list and total for the picked month+user. Must run inside the OrdersOutput form.

## Source

```4d
var $m1; $next : Date
var $o : cs.OrdersEntity
var $userID : Text
var $rows : Collection
var $grand : Integer

If (Form.selectedMonth=Null)
	return 
End if 
If (Form.selectedUser=Null)
	return 
End if 
If (Form.selectedUser.id="")
	return 
End if 
$m1:=Date(Form.selectedMonth.key+"-01")
$next:=Form.selectedMonth.next
$userID:=Form.selectedUser.id

$rows:=New collection()
$grand:=0
For each ($o; ds.Orders.query("orderDate >= :1 and orderDate < :2 and userID = :3"; $m1; $next; $userID).orderBy("orderDate asc"))
	$rows.push(New object("date"; String($o.orderDate;"M月")+String(Day of($o.orderDate))+"日"; "item"; $o.itemName; "store"; $o.storeName; "price"; $o.price; "settled"; $o.isSettled))
	$grand:=$grand+$o.price
End for each 

Form.monthRows:=$rows
Form.monthTotalText:="合計 ¥"+String($grand)+"（"+String($rows.length)+" 件）"
Form.monthTitle:=Form.selectedUser.label+" — "+Form.selectedMonth.label
```

## Calls

