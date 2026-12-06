If (Form.store#Null)
	CONFIRM("この店舗を削除しますか？"; "削除"; "キャンセル")
	If (OK=1)
		Form.store.drop()
		CANCEL
	End if 
End if 
