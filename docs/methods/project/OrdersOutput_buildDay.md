# Method: `OrdersOutput_buildDay`

| | |
|---|---|
| File | `Project/Sources/Methods/OrdersOutput_buildDay.4dm` |
| Signature | _(none)_ |

## Description

Builds the per-store, per-item aggregation for the picked day. Must run inside the OrdersOutput form.

## Source

```4d
var $day : Date
var $o : cs.OrdersEntity
var $key : Text
var $keys : Collection
var $rows : Collection
var $pos : Integer
var $grand : Integer

If (Form.selectedDay=Null)
	return 
End if 
$day:=Form.selectedDay.date

$keys:=New collection()
$rows:=New collection()
$grand:=0
For each ($o; ds.Orders.query("orderDate = :1"; $day).orderBy("storeName asc, itemName asc"))
	$key:=$o.storeName+"|"+$o.itemName
	$pos:=$keys.indexOf($key)
	If ($pos<0)
		$keys.push($key)
		$rows.push(New object("store"; $o.storeName; "item"; $o.itemName; "count"; 1; "total"; $o.price))
	Else
		$rows[$pos].count:=$rows[$pos].count+1
		$rows[$pos].total:=$rows[$pos].total+$o.price
	End if 
	$grand:=$grand+$o.price
End for each 

Form.dayRows:=$rows
Form.dayTotalText:="合計 ¥"+String($grand)+"（"+String($rows.length)+" 品目）"
Form.dayTitle:="日別集計: "+String($day;"yyyy年M月")+String(Day of($day))+"日（"+OrdersOutput_weekday($day)+"）"
```

## Calls

- `OrdersOutput_weekday()`
