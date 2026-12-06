# Form: MenuItemDetail

![MenuItemDetail](../screenshots/menuitemdetail.png)

| | |
|---|---|
| Title | `メニュー` |
| Destination | `detailScreen` |
| Color scheme | `system` |
| Canvas | 720 x 552 |

## Description

メニュー詳細 — form method

## Objects

| Object | Type | Position | Data source | Events |
|---|---|---|---|---|
| `headerRect` | rectangle | 0,0 720x56 |  |  |
| `headerTitle` | text | 20,14 400x28 | text: メニュー |  |
| `l_name` | text | 20,64 300x20 | text: 商品名 |  |
| `f_name` | input | 20,88 300x26 | Form.item.name |  |
| `l_price` | text | 20,120 120x20 | text: 価格 |  |
| `f_price` | input | 20,144 120x26 | Form.item.price |  |
| `l_notes` | text | 20,176 300x20 | text: 備考 |  |
| `f_notes` | input | 20,200 300x26 | Form.item.notes |  |
| `l_store` | text | 20,234 120x20 | text: 店舗 |  |
| `storeList` | listbox | 20,258 300x120 | Form.storeChoices |  |
| `favCheck` | checkbox | 20,390 120x30 | Form.item.isFavorite | onClick → `ObjectMethods/favCheck.4dm` |
| `btnSave` | button | 20,430 90x34 | 保存 | onClick → `ObjectMethods/btnSave.4dm` |
| `btnDelete` | button | 120,430 90x34 | 削除 | onClick → `ObjectMethods/btnDelete.4dm` |
| `btnClose` | button | 620,500 80x32 | 閉じる |  |

### `storeList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colSName` | `This.name` | 店舗 | False |

## Form variables

- `Form.item`
- `Form.selectedStoreChoice`
- `Form.storeChoices`

## Object methods

### `btnDelete`

```4d
If (Form.item#Null)
	CONFIRM("このメニューを削除しますか？"; "削除"; "キャンセル")
	If (OK=1)
		Form.item.drop()
		CANCEL
	End if 
End if
```

### `btnSave`

```4d
If (Form.item#Null)
	If (Form.selectedStoreChoice#Null)
		ALERT("店舗を選択してください。")
	Else
		Form.item.storeID:=Form.selectedStoreChoice.id
		Form.item.modifiedAt:=Stamp_Now()
		Form.item.save()
		ALERT("保存しました。")
	End if 
End if
```

### `favCheck`

checkbox bound to Form.item.isFavorite; nothing extra needed

```4d

```
