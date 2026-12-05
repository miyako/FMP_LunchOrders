If (Form.user#Null)
	If (CONFIRM("この利用者を削除しますか？"))
		Form.user.drop()
		CANCEL
	End if 
End if 
