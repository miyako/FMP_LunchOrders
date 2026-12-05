Case of 
	: (FORM Event.code=On Double Clicked)
		If (Form.selectedUser#Null)
			OpenWindow("UserDetail"; String(Form.selectedUser.name); New object("user"; Form.selectedUser); True)
			Users_reload()
		End if 
End case 
