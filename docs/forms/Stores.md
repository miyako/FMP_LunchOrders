# Form: Stores

![Stores](../screenshots/stores.png)

| | |
|---|---|
| Title | `店舗一覧` |
| Destination | `detailScreen` |
| Color scheme | `system` |
| Canvas | 720 x 524 |

## Description

店舗一覧 — form method

## Objects

| Object | Type | Position | Data source | Events |
|---|---|---|---|---|
| `headerRect` | rectangle | 0,0 720x56 |  |  |
| `headerTitle` | text | 20,14 400x28 | text: 店舗一覧 |  |
| `countText` | input | 560,14 140x26 | Form.countText |  |
| `storesList` | listbox | 20,72 680x380 | Form.stores | onDoubleClick → `ObjectMethods/storesList.4dm` |
| `btnAdd` | button | 20,470 120x34 | 店舗を追加 | onClick → `ObjectMethods/btnAdd.4dm` |

### `storesList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colName` | `This.name` | 店舗名 | False |
| `colMethod` | `This.orderMethod` | 注文方法 | False |
| `colContact` | `This.contact` | 連絡先 | False |
| `colHours` | `This.businessHours` | 営業時間 | False |

## Form variables

- `Form.countText`
- `Form.selectedStore`
- `Form.stores`

## Object methods

### `btnAdd`

```4d
var $s : cs.StoresEntity
$s:=ds.Stores.new()
$s.id:=Generate UUID
OpenWindow("StoreDetail"; "店舗を追加"; New object("store"; $s); True)
Stores_reload()
```

### `storesList`

```4d
Case of 
	: (FORM Event.code=On Double Clicked)
		If (Form.selectedStore#Null)
			OpenWindow("StoreDetail"; String(Form.selectedStore.name); New object("store"; Form.selectedStore); True)
			Stores_reload()
		End if 
End case
```
