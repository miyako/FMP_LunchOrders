If (Form.store#Null)
	If (CONFIRM("この店舗を削除しますか？"))
		Form.store.drop()
		CANCEL
	End if 
End if 
