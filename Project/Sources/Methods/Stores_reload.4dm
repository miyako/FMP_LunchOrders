// Refreshes the Stores list. Must run inside the Stores form.

Form.stores:=ds.Stores.all().orderBy("name asc")
Form.countText:=String(Form.stores.length)+" 店舗"
Form.selectedStore:=Null
