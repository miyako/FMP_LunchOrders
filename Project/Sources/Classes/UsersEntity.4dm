// UsersEntity — computed attributes for the 利用者 table

Class extends Entity

// c_氏名管理番号所属 (FileMaker stored calculation): 氏名 + 管理番号 + 所属部署
Function get displayLabel() : Text
	return This.name+" "+This.employeeNo+" "+This.department

// c_依頼総額 (FileMaker stored calculation): sum of all order prices
Function get orderTotal() : Integer
	var $total : Integer
	var $o : cs.OrdersEntity
	For each ($o; This.orders)
		$total:=$total+$o.price
	End for each 
	return $total

// c_依頼未精算額 (FileMaker stored calculation): sum of unsettled order prices
Function get unsettledTotal() : Integer
	var $total : Integer
	var $o : cs.OrdersEntity
	For each ($o; This.orders)
		If (Not($o.isSettled))
			$total:=$total+$o.price
		End if 
	End for each 
	return $total
