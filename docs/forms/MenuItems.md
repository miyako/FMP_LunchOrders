# Form: MenuItems

![MenuItems](../screenshots/menuitems.png)

| | |
|---|---|
| Title | `メニュー一覧` |
| Destination | `detailScreen` |
| Color scheme | `system` |
| Canvas | 720 x 524 |

## Description

メニュー一覧 — form method

## Objects

| Object | Type | Position | Data source | Events |
|---|---|---|---|---|
| `headerRect` | rectangle | 0,0 720x56 |  |  |
| `headerTitle` | text | 20,14 400x28 | text: メニュー一覧 |  |
| `countText` | input | 560,14 140x26 | Form.countText |  |
| `itemsList` | listbox | 20,72 680x380 | Form.items | onDoubleClick → `ObjectMethods/itemsList.4dm` |
| `btnAdd` | button | 20,470 140x34 | メニューを追加 | onClick → `ObjectMethods/btnAdd.4dm` |

### `itemsList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colIname` | `This.name` | 商品名 | False |
| `colIstore` | `This.storeName` | 店舗 | False |
| `colIprice` | `This.price` | 価格 | False |
| `colIfav` | `This.isFavorite` | おすすめ | False |

## Form variables

- `Form.countText`
- `Form.items`
- `Form.selectedItem`

## Object methods

### `btnAdd`

```4d
var $it : cs.MenuItemsEntity
$it:=ds.MenuItems.new()
$it.id:=Generate UUID
OpenWindow("MenuItemDetail"; "メニューを追加"; New object("item"; $it); True)
MenuItems_reload()
```

### `itemsList`

```4d
Case of 
	: (FORM Event.code=On Double Clicked)
		If (Form.selectedItem#Null)
			OpenWindow("MenuItemDetail"; String(Form.selectedItem.name); New object("item"; Form.selectedItem); True)
			MenuItems_reload()
		End if 
End case
```
