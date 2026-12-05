// MenuItemsEntity — computed attributes for the メニューマスタ table

Class extends Entity

// c_店舗名 (FileMaker stored calculation)
Function get storeName() : Text
	If (This.store#Null)
		return This.store.name
	End if 
	return ""

// c_商品名店舗名 (FileMaker stored calculation)
Function get displayLabel() : Text
	return This.name+"（"+This.storeName+"）"

// order label as shown on the order screen: 商品名（店舗名）（¥価格）
Function get orderLabel() : Text
	return This.name+"（"+This.storeName+"）（¥"+String(This.price)+"）"
