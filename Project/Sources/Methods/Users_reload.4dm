// Refreshes the Users list. Must run inside the Users form.

Form.users:=ds.Users.all().orderBy("nameKana asc")
Form.countText:=String(Form.users.length)+" 名"
Form.selectedUser:=Null
