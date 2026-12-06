# Form: OrderRequest

![OrderRequest](../screenshots/orderrequest.png)

| | |
|---|---|
| Title | `注文する` |
| Destination | `detailScreen` |
| Color scheme | `system` |
| Canvas | 720 x 620 |

## Description

注文する — form method

## Objects

| Object | Type | Position | Data source | Events |
|---|---|---|---|---|
| `headerRect` | rectangle | 0,0 720x56 |  |  |
| `headerTitle` | text | 20,14 400x28 | text: 注文する |  |
| `lblUser` | text | 20,68 120x20 | text: 依頼者 |  |
| `lblStore` | text | 260,68 160x20 | text: 店舗で絞り込み |  |
| `userList` | listbox | 20,92 220x160 | Form.userList |  |
| `storeList` | listbox | 260,92 440x92 | Form.storeList | onClick → `ObjectMethods/storeList.4dm` |
| `lblMenu` | text | 260,190 120x20 | text: メニュー |  |
| `menuList` | listbox | 260,214 440x180 | Form.menus | onDoubleClick → `ObjectMethods/menuList.4dm` |
| `lblFav` | text | 20,272 120x20 | text: お気に入り |  |
| `btnFav1` | button | 20,298 72x34 | ★1 | onClick → `ObjectMethods/btnFav1.4dm` |
| `btnFav2` | button | 100,298 72x34 | ★2 | onClick → `ObjectMethods/btnFav2.4dm` |
| `btnFav3` | button | 180,298 72x34 | ★3 | onClick → `ObjectMethods/btnFav3.4dm` |
| `lblCart` | text | 260,406 120x20 | text: 注文リスト |  |
| `cartList` | listbox | 260,430 440x96 | Form.cart |  |
| `totalText` | input | 260,534 220x24 | Form.totalText |  |
| `cartCount` | input | 490,534 120x24 | Form.cartCount |  |
| `btnAddMenu` | button | 260,566 90x34 | 追加 | onClick → `ObjectMethods/btnAddMenu.4dm` |
| `btnClear` | button | 360,566 90x34 | クリア | onClick → `ObjectMethods/btnClear.4dm` |
| `btnSubmit` | button | 560,566 140x34 | 注文を確定 | onClick → `ObjectMethods/btnSubmit.4dm` |

### `userList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colUser` | `This.label` | 依頼者 | False |

### `storeList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colStore` | `This.label` | 店舗 | False |

### `menuList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colName` | `This.name` | 商品名 | False |
| `colStore` | `This.storeName` | 店舗 | False |
| `colPrice` | `This.price` | 価格 | False |

### `cartList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colItem` | `This.label` | 商品 | False |
| `colCartPrice` | `This.priceText` | 価格 | False |

## Form variables

- `Form.cart`
- `Form.cartCount`
- `Form.menus`
- `Form.selectedMenu`
- `Form.selectedStoreItem`
- `Form.selectedUserItem`
- `Form.storeList`
- `Form.totalText`
- `Form.userList`

## Object methods

### `btnAddMenu`

```4d
OrderRequest_addMenu(Form.selectedMenu)
```

### `btnClear`

```4d
OrderRequest_clearCart()
```

### `btnFav1`

```4d
OrderRequest_pickFavorite(1)
```

### `btnFav2`

```4d
OrderRequest_pickFavorite(2)
```

### `btnFav3`

```4d
OrderRequest_pickFavorite(3)
```

### `btnSubmit`

```4d
OrderRequest_submit()
```

### `menuList`

```4d
If (FORM Event.code=On Double Clicked)
	OrderRequest_addMenu(Form.selectedMenu)
End if
```

### `storeList`

```4d
OrderRequest_applyStoreFilter()
```
