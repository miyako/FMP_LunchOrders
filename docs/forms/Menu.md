# Form: Menu

![Menu](../screenshots/menu.png)

| | |
|---|---|
| Title | `弁当とりまとめ` |
| Destination | `detailScreen` |
| Color scheme | `system` |
| Canvas | 720 x 374 |

## Description

Menu — hub form method

## Objects

| Object | Type | Position | Data source | Events |
|---|---|---|---|---|
| `headerRect` | rectangle | 0,0 720x56 |  |  |
| `headerTitle` | text | 20,14 400x28 | text: 弁当とりまとめ |  |
| `subTitle` | text | 0,64 720x22 | text: 弁当の注文・店舗・利用者を管理します |  |
| `btnOrder` | button | 60,110 180x44 | 注文する | onClick → `ObjectMethods/btnOrder.4dm` |
| `btnStores` | button | 300,110 180x44 | 店舗一覧 | onClick → `ObjectMethods/btnStores.4dm` |
| `btnMenuItems` | button | 60,170 180x44 | メニュー一覧 | onClick → `ObjectMethods/btnMenuItems.4dm` |
| `btnUsers` | button | 300,170 180x44 | 利用者一覧 | onClick → `ObjectMethods/btnUsers.4dm` |
| `btnFav` | button | 60,230 180x44 | オススメ設定 | onClick → `ObjectMethods/btnFav.4dm` |
| `btnOutput` | button | 300,230 180x44 | 集計出力 | onClick → `ObjectMethods/btnOutput.4dm` |
| `btnAbout` | button | 270,310 180x44 | このアプリについて | onClick → `ObjectMethods/btnAbout.4dm` |

## Object methods

### `btnAbout`

```4d
OpenWindow("About"; "このアプリについて"; New object(); False)
```

### `btnFav`

```4d
OpenWindow("Favorites"; "オススメ設定"; New object(); False)
```

### `btnMenuItems`

```4d
OpenWindow("MenuItems"; "メニュー一覧"; New object(); False)
```

### `btnOrder`

```4d
OpenWindow("OrderRequest"; "注文する"; New object(); False)
```

### `btnOutput`

```4d
OpenWindow("OrdersOutput"; "集計出力"; New object(); False)
```

### `btnStores`

```4d
OpenWindow("Stores"; "店舗一覧"; New object(); False)
```

### `btnUsers`

```4d
OpenWindow("Users"; "利用者一覧"; New object(); False)
```
