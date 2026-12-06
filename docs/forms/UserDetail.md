# Form: UserDetail

![UserDetail](../screenshots/userdetail.png)

| | |
|---|---|
| Title | `利用者` |
| Destination | `detailScreen` |
| Color scheme | `system` |
| Canvas | 720 x 552 |

## Description

利用者詳細 — form method

## Objects

| Object | Type | Position | Data source | Events |
|---|---|---|---|---|
| `headerRect` | rectangle | 0,0 720x56 |  |  |
| `headerTitle` | text | 20,14 400x28 | text: 利用者 |  |
| `l_name` | text | 20,64 300x20 | text: 氏名 |  |
| `lblOrders` | text | 360,68 120x20 | text: 依頼履歴 |  |
| `orderCount` | input | 560,70 140x22 | Form.orderCount |  |
| `f_name` | input | 20,88 300x26 | Form.user.name |  |
| `ordersList` | listbox | 360,96 340x380 | Form.orders |  |
| `l_nameKana` | text | 20,120 300x20 | text: 氏名カナ |  |
| `f_nameKana` | input | 20,144 300x26 | Form.user.nameKana |  |
| `l_employeeNo` | text | 20,176 200x20 | text: 管理番号 |  |
| `f_employeeNo` | input | 20,200 200x26 | Form.user.employeeNo |  |
| `l_department` | text | 20,232 300x20 | text: 所属部署 |  |
| `f_department` | input | 20,256 300x26 | Form.user.department |  |
| `l_notes` | text | 20,288 300x20 | text: 備考 |  |
| `f_notes` | input | 20,312 300x26 | Form.user.notes |  |
| `btnSave` | button | 20,360 90x34 | 保存 | onClick → `ObjectMethods/btnSave.4dm` |
| `btnDelete` | button | 120,360 90x34 | 削除 | onClick → `ObjectMethods/btnDelete.4dm` |
| `btnClose` | button | 620,500 80x32 | 閉じる |  |

### `ordersList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colODate` | `This.dateLabel` | 日付 | False |
| `colOItem` | `This.itemName` | 商品 | False |
| `colOStore` | `This.storeName` | 店舗 | False |
| `colOPrice` | `This.price` | 価格 | False |
| `colOSettled` | `This.settledLabel` | 精算 | False |

## Form variables

- `Form.orderCount`
- `Form.orders`
- `Form.selectedOrder`
- `Form.user`

## Object methods

### `btnDelete`

```4d
If (Form.user#Null)
	CONFIRM("この利用者を削除しますか？"; "削除"; "キャンセル")
	If (OK=1)
		Form.user.drop()
		CANCEL
	End if 
End if
```

### `btnSave`

```4d
If (Form.user#Null)
	Form.user.modifiedAt:=Stamp_Now()
	Form.user.save()
	ALERT("保存しました。")
End if
```
