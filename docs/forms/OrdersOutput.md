# Form: OrdersOutput

![OrdersOutput](../screenshots/ordersoutput.png)

| | |
|---|---|
| Title | `集計出力` |
| Destination | `detailScreen` |
| Color scheme | `system` |
| Canvas | 720 x 514 |

## Description

集計出力 — form method

## Objects

| Object | Type | Position | Data source | Events |
|---|---|---|---|---|
| `headerRect` | rectangle | 0,0 720x56 |  |  |
| `headerTitle` | text | 20,14 400x28 | text: 集計出力 |  |
| `lblDay` | text | 20,72 120x20 | text: 日別集計 |  |
| `lblMonth` | text | 360,72 200x20 | text: 月別・利用者別集計 |  |
| `dayList` | listbox | 20,96 320x140 | Form.dayList | onClick → `ObjectMethods/dayList.4dm` |
| `lblMonthPick` | text | 360,110 60x20 | text: 月 |  |
| `lblUserPick` | text | 530,110 60x20 | text: 利用者 |  |
| `monthList` | listbox | 360,134 150x88 | Form.monthList | onClick → `ObjectMethods/monthList.4dm` |
| `userPickList` | listbox | 530,134 170x88 | Form.userList | onClick → `ObjectMethods/userPickList.4dm` |
| `monthTitle` | input | 360,230 340x22 | Form.monthTitle |  |
| `dayTitle` | input | 20,248 320x22 | Form.dayTitle |  |
| `monthRowsList` | listbox | 360,258 340x190 | Form.monthRows |  |
| `dayRowsList` | listbox | 20,276 320x180 | Form.dayRows |  |
| `monthTotalText` | input | 360,458 340x24 | Form.monthTotalText |  |
| `dayTotalText` | input | 20,470 320x24 | Form.dayTotalText |  |

### `dayList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colDay` | `This.label` | 日付 | False |

### `dayRowsList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colDS` | `This.store` | 店舗 | False |
| `colDI` | `This.item` | 商品 | False |
| `colDC` | `This.count` | 数 | False |
| `colDT` | `This.total` | 金額 | False |

### `monthList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colMonth` | `This.label` | 月 | False |

### `userPickList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colUPick` | `This.label` | 利用者 | False |

### `monthRowsList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colMDate` | `This.date` | 日付 | False |
| `colMItem` | `This.item` | 商品 | False |
| `colMStore` | `This.store` | 店舗 | False |
| `colMPrice` | `This.price` | 価格 | False |
| `colMSettled` | `This.settled` | 精算 | False |

## Form variables

- `Form.dayList`
- `Form.dayRows`
- `Form.dayTitle`
- `Form.dayTotalText`
- `Form.monthList`
- `Form.monthRows`
- `Form.monthTitle`
- `Form.monthTotalText`
- `Form.selectedDay`
- `Form.selectedMonth`
- `Form.selectedUser`
- `Form.userList`

## Object methods

### `dayList`

```4d
If (FORM Event.code=On Clicked)
	OrdersOutput_buildDay()
End if
```

### `monthList`

```4d
If (FORM Event.code=On Clicked)
	OrdersOutput_buildMonth()
End if
```

### `userPickList`

```4d
If (FORM Event.code=On Clicked)
	OrdersOutput_buildMonth()
End if
```
