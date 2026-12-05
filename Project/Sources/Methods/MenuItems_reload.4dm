// Refreshes the MenuItems list. Must run inside the MenuItems form.

Form.items:=ds.MenuItems.all().orderBy("store.name asc, name asc")
Form.countText:=String(Form.items.length)+" 品"
Form.selectedItem:=Null
