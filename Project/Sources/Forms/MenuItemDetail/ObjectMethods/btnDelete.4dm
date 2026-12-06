If (Form.item#Null)
	CONFIRM("このメニューを削除しますか？"; "削除"; "キャンセル")
	If (OK=1)
		Form.item.drop()
		CANCEL
	End if 
End if 
