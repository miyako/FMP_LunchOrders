# Method: `OrderRequest_pickFavorite`

| | |
|---|---|
| File | `Project/Sources/Methods/OrderRequest_pickFavorite.4dm` |
| Signature | `$index : Integer` |

## Description

Adds favorite #$index (1-3) to the cart. Must run inside OrderRequest form.

## Source

```4d
var $fav : Object

If (($index<1) | ($index>Form.favItems.length))
	return 
End if 
$fav:=Form.favItems[$index-1]
If ($fav.id#"")
	OrderRequest_addMenu(ds.MenuItems.get($fav.id))
End if
```

## Calls

- `OrderRequest_addMenu()`
