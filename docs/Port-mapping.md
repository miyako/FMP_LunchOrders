# Port mapping — 弁当取りまとめ (FMP 0102) → 4D

Source: `Source/弁当取りまとめ.fmp12` (Claris sample app 0102), dumped with
fmp2json/fmp2sqlite. Original record UUIDs are preserved as primary keys.

## Tables

| FileMaker table | 4D table | Notes |
|---|---|---|
| 店舗マスタ stores | `Stores` | orderMethod, legacyOrderMethod ("1" only for Nao's kitchen), contact, closedDays, businessHours, notes |
| メニューマスタ menuItems | `MenuItems` | storeID FK, price, isFavorite (flgオススメ), photo container (not exported) |
| 利用者 users | `Users` | name, nameKana, employeeNo, department |
| 依頼 orders | `Orders` | userID/menuID FKs, price snapshot, orderDate, isSettled, storeName/itemName snapshots |
| アプリケーション設定 appSettings | `AppSettings` | systemTitle, favoriteMenu1..3 FKs, logo container (not exported) |

Relations: MenuItems N→1 Stores (`store`/`menuItems`), Orders N→1 Users
(`user`/`orders`), Orders N→1 MenuItems (`menu`/`orderLines`).

## Calculated fields → entity getters

| FileMaker calc | 4D |
|---|---|
| c_店舗名 (menuItems) | `MenuItemsEntity.storeName` |
| c_商品名店舗名 | `MenuItemsEntity.displayLabel` / `orderLabel` |
| c_氏名管理番号所属 (users) | `UsersEntity.displayLabel` |
| c_依頼総額 / c_依頼未精算額 | `UsersEntity.orderTotal` / `unsettledTotal` |
| order date label / settled label | `OrdersEntity.dateLabel` / `settledLabel` |

## Forms

| FileMaker screen | 4D form |
|---|---|
| メニュー hub | `Menu` |
| 注文入力 (store filter, user, favorites, cart, submit) | `OrderRequest` |
| 店舗一覧 / 詳細 | `Stores` / `StoreDetail` |
| メニュー一覧 / 詳細 | `MenuItems` / `MenuItemDetail` |
| 利用者一覧 / 詳細 (order history) | `Users` / `UserDetail` |
| オススメ設定 (3 pickers) | `Favorites` |
| 集計 (daily per store/item, monthly per user) | `OrdersOutput` |
| About | `About` |

## Data notes

- `依頼日` is shifted by `Current date − 2022-06-24` at seed time so the newest
  order lands on today and the aggregation screens are live on first launch.
- Timestamps (作成情報/修正情報タイムスタンプ) are stored as ISO-8601 text via
  `Stamp_Now()` (local time; `Timestamp()` would give UTC).
- Container fields (写真, ロゴ) were not exported by fmptools and are omitted.
