If (Form.user#Null)
	Form.user.modifiedAt:=Stamp_Now()
	Form.user.save()
	ALERT("保存しました。")
End if 
