// 集計出力 — form method

Case of 
	: (FORM Event.code=On Load)
		Form.dayRows:=New collection()
		Form.monthRows:=New collection()
		Form.dayTotalText:=""
		Form.monthTotalText:=""
		Form.dayTitle:=""
		Form.monthTitle:=""
		OrdersOutput_loadDays()
		OrdersOutput_loadMonths()
		OrdersOutput_buildDay()
End case 
