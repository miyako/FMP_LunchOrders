# Form: Favorites

![Favorites](../screenshots/favorites.png)

| | |
|---|---|
| Title | `オススメ設定` |
| Destination | `detailScreen` |
| Color scheme | `system` |
| Canvas | 720 x 548 |

## Description

オススメ設定 — form method

## Objects

| Object | Type | Position | Data source | Events |
|---|---|---|---|---|
| `headerRect` | rectangle | 0,0 720x56 |  |  |
| `headerTitle` | text | 20,14 400x28 | text: オススメ設定 |  |
| `note` | text | 20,72 680x20 | text: オススメの商品を3つまで選びます。注文画面にボタンとして表示されます。 |  |
| `favList1` | listbox | 140,104 560x92 | Form.allMenus |  |
| `lblFav1` | text | 20,110 120x20 | text: オススメ1 |  |
| `favList2` | listbox | 140,204 560x92 | Form.allMenus |  |
| `lblFav2` | text | 20,210 120x20 | text: オススメ2 |  |
| `favList3` | listbox | 140,304 560x92 | Form.allMenus |  |
| `lblFav3` | text | 20,310 120x20 | text: オススメ3 |  |
| `btnSave` | button | 20,412 120x40 | 保存 | onClick → `ObjectMethods/btnSave.4dm` |
| `btnClose` | button | 620,496 80x32 | 閉じる |  |

### `favList1` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colFav1` | `This.label` | オススメ1 | False |

### `favList2` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colFav2` | `This.label` | オススメ2 | False |

### `favList3` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colFav3` | `This.label` | オススメ3 | False |

## Form variables

- `Form.allMenus`
- `Form.favSel1`
- `Form.favSel2`
- `Form.favSel3`

## Object methods

### `btnSave`

```4d
Favorites_save()
```
