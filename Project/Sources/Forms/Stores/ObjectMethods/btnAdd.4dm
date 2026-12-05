var $s : cs.StoresEntity
$s:=ds.Stores.new()
$s.id:=Generate UUID
OpenWindow("StoreDetail"; "店舗を追加"; New object("store"; $s); True)
Stores_reload()
