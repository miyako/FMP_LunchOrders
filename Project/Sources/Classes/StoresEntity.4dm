// StoresEntity — computed attributes for the 店舗マスタ table

Class extends Entity

Function get displayLabel() : Text
	return This.name

// number of menu items sold by this store
Function get menuCount() : Integer
	return This.menuItems.length

// contact + hours one-liner for list display
Function get infoLabel() : Text
	return This.contact+" / "+This.businessHours
