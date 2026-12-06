# Form: StoreDetail

![StoreDetail](../screenshots/storedetail.png)

| | |
|---|---|
| Title | `店舗` |
| Destination | `detailScreen` |
| Color scheme | `system` |
| Canvas | 720 x 552 |

## Description

店舗詳細 — form method

## Objects

| Object | Type | Position | Data source | Events |
|---|---|---|---|---|
| `headerRect` | rectangle | 0,0 720x56 |  |  |
| `headerTitle` | text | 20,14 400x28 | text: 店舗 |  |
| `l_name` | text | 20,64 300x20 | text: 店舗名 |  |
| `lblMenus` | text | 360,68 120x20 | text: メニュー |  |
| `menuCount` | input | 560,70 140x22 | Form.menuCount |  |
| `f_name` | input | 20,88 300x26 | Form.store.name |  |
| `menusList` | listbox | 360,96 340x380 | Form.menus |  |
| `l_orderMethod` | text | 20,120 300x20 | text: 注文方法 |  |
| `f_orderMethod` | input | 20,144 300x26 | Form.store.orderMethod |  |
| `l_contact` | text | 20,176 300x20 | text: 連絡先 |  |
| `f_contact` | input | 20,200 300x26 | Form.store.contact |  |
| `l_businessHours` | text | 20,232 300x20 | text: 営業時間 |  |
| `f_businessHours` | input | 20,256 300x26 | Form.store.businessHours |  |
| `l_closedDays` | text | 20,288 300x20 | text: 定休日 |  |
| `f_closedDays` | input | 20,312 300x26 | Form.store.closedDays |  |
| `l_notes` | text | 20,344 300x20 | text: 備考 |  |
| `f_notes` | input | 20,368 300x26 | Form.store.notes |  |
| `btnSave` | button | 20,410 90x34 | 保存 | onClick → `ObjectMethods/btnSave.4dm` |
| `btnDelete` | button | 120,410 90x34 | 削除 | onClick → `ObjectMethods/btnDelete.4dm` |
| `btnClose` | button | 620,500 80x32 | 閉じる |  |

### `menusList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colMName` | `This.name` | 商品名 | False |
| `colMPrice` | `This.price` | 価格 | False |
| `colMFav` | `This.isFavorite` | おすすめ | False |

## Form variables

- `Form.menuCount`
- `Form.menus`
- `Form.selectedMenu`
- `Form.store`

## Object methods

### `btnDelete`

```4d
If (Form.store#Null)
	CONFIRM("この店舗を削除しますか？"; "削除"; "キャンセル")
	If (OK=1)
		Form.store.drop()
		CANCEL
	End if 
End if
```

### `btnSave`

```4d
If (Form.store#Null)
	Form.store.modifiedAt:=Stamp_Now()
	Form.store.save()
	ALERT("保存しました。")
End if
```
