If (Form.item#Null)
	If (CONFIRM("このメニューを削除しますか？"))
		Form.item.drop()
		CANCEL
	End if 
End if 
