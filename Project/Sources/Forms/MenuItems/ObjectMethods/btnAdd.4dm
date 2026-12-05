var $it : cs.MenuItemsEntity
$it:=ds.MenuItems.new()
$it.id:=Generate UUID
OpenWindow("MenuItemDetail"; "メニューを追加"; New object("item"; $it); True)
MenuItems_reload()
