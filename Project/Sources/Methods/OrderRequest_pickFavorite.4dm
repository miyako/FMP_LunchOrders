// Adds favorite #$index (1-3) to the cart. Must run inside OrderRequest form.

#DECLARE($index : Integer)

var $fav : Object

If (($index<1) | ($index>Form.favItems.length))
	return 
End if 
$fav:=Form.favItems[$index-1]
If ($fav.id#"")
	OrderRequest_addMenu(ds.MenuItems.get($fav.id))
End if 
