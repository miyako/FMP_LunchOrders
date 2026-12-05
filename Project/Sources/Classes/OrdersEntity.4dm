// OrdersEntity — computed attributes for the 依頼 (orders) table

Class extends Entity

Function get displayLabel() : Text
	return This.storeName+" "+This.itemName+" ¥"+String(This.price)

Function get dateLabel() : Text
	return String(This.orderDate;"M月")+String(Day of(This.orderDate))+"日"

Function get settledLabel() : Text
	If (This.isSettled)
		return "済"
	End if 
	return "未"
