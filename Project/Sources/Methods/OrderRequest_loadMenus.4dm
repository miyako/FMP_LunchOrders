// Loads the store/user pickers and the menu list for the OrderRequest form.
// Must run inside the OrderRequest form.

var $s : cs.StoresEntity
var $u : cs.UsersEntity
var $m : cs.MenuItemsEntity
var $all : Boolean

Form.storeList:=New collection(New object("id"; ""; "label"; "すべての店舗"))
For each ($s; ds.Stores.all().orderBy("name asc"))
	Form.storeList.push(New object("id"; $s.id; "label"; $s.name))
End for each 
Form.selectedStoreItem:=Form.storeList[0]

Form.userList:=New collection()
For each ($u; ds.Users.all().orderBy("nameKana asc"))
	Form.userList.push(New object("id"; $u.id; "label"; $u.displayLabel))
End for each 
Form.selectedUserItem:=Null

// favorite pickers: up to 3 items from AppSettings.favoriteMenu1..3
Form.favItems:=New collection()
var $settings : cs.AppSettingsEntity
$settings:=ds.AppSettings.all().first()
If ($settings#Null)
	var $fid : Text
	var $fm : cs.MenuItemsEntity
	$fid:=$settings.favoriteMenu1
	If ($fid#"")
		$fm:=ds.MenuItems.get($fid)
		If ($fm#Null)
			Form.favItems.push(New object("id"; $fm.id; "label"; $fm.orderLabel))
		End if 
	End if 
	$fid:=$settings.favoriteMenu2
	If ($fid#"")
		$fm:=ds.MenuItems.get($fid)
		If ($fm#Null)
			Form.favItems.push(New object("id"; $fm.id; "label"; $fm.orderLabel))
		End if 
	End if 
	$fid:=$settings.favoriteMenu3
	If ($fid#"")
		$fm:=ds.MenuItems.get($fid)
		If ($fm#Null)
			Form.favItems.push(New object("id"; $fm.id; "label"; $fm.orderLabel))
		End if 
	End if 
End if 

OrderRequest_applyStoreFilter()
