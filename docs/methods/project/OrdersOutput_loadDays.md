# Method: `OrdersOutput_loadDays`

| | |
|---|---|
| File | `Project/Sources/Methods/OrdersOutput_loadDays.4dm` |
| Signature | _(none)_ |

## Description

Loads the distinct order dates (newest first) into the day picker listbox. Must run inside the OrdersOutput form.

## Source

```4d
var $o : cs.OrdersEntity
var $seen : Collection
var $d : Date
var $labels : Collection

Form.dayList:=New collection()
$seen:=New collection()
$labels:=New collection()
For each ($o; ds.Orders.all().orderBy("orderDate desc"))
	$d:=$o.orderDate
	If ($seen.indexOf($d)<0)
		$seen.push($d)
		Form.dayList.push(New object("date"; $d; "label"; String($d;"M月")+String(Day of($d))+"日 ("+OrdersOutput_weekday($d)+")"))
	End if 
End for each 
Form.selectedDay:=Form.dayList[0]
```

## Calls

- `OrdersOutput_weekday()`
