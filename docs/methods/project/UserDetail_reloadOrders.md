# Method: `UserDetail_reloadOrders`

| | |
|---|---|
| File | `Project/Sources/Methods/UserDetail_reloadOrders.4dm` |
| Signature | _(none)_ |

## Description

Refreshes the order list of the user being edited. Must run inside the UserDetail form.

## Source

```4d
If (Form.user#Null)
	Form.orders:=Form.user.orders.orderBy("orderDate desc, createdAt desc")
	Form.orderCount:=String(Form.orders.length)+" 件"
Else
	Form.orders:=New collection()
	Form.orderCount:="0 件"
End if
Form.selectedOrder:=Null
```

## Calls

