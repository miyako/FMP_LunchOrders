If (Form.user#Null)
	CONFIRM("この利用者を削除しますか？"; "削除"; "キャンセル")
	If (OK=1)
		Form.user.drop()
		CANCEL
	End if 
End if 
