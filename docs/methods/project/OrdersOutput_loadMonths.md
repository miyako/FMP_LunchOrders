# Method: `OrdersOutput_loadMonths`

| | |
|---|---|
| File | `Project/Sources/Methods/OrdersOutput_loadMonths.4dm` |
| Signature | _(none)_ |

## Description

Loads the distinct order months (newest first) and the user list. Must run inside the OrdersOutput form.

## Source

```4d
var $o : cs.OrdersEntity
var $u : cs.UsersEntity
var $seen : Collection
var $key : Text
var $m1; $next : Date

Form.monthList:=New collection()
$seen:=New collection()
For each ($o; ds.Orders.all().orderBy("orderDate desc"))
	$key:=String($o.orderDate;"yyyy-MM")
	If ($seen.indexOf($key)<0)
		$seen.push($key)
		$m1:=Date($key+"-01")
		$next:=Add to date($m1; 0; 1; 0)
		Form.monthList.push(New object("key"; $key; "next"; $next; "label"; String($o.orderDate;"yyyy年M月")))
	End if 
End for each 
Form.selectedMonth:=Form.monthList[0]

Form.userList:=New collection()
For each ($u; ds.Users.all().orderBy("nameKana asc"))
	Form.userList.push(New object("id"; $u.id; "label"; $u.displayLabel))
End for each 
Form.selectedUser:=Null
```

## Calls

