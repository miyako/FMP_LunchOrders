# `MenuItemsEntity`

| | |
|---|---|
| Class | `cs.MenuItemsEntity` |
| Table | `MenuItems` |
| File | `Project/Sources/Classes/MenuItemsEntity.4dm` |

## Description

MenuItemsEntity — computed attributes for the メニューマスタ table

## Fields

| Field | Type code |
|---|---|
| `id` | Text (UUID) (10) |
| `storeID` | Text (UUID) (10) |
| `name` | Text (14) |
| `notes` | Text (14) |
| `price` | Integer (4) |
| `photo` | Blob? (12) |
| `isFavorite` | Boolean (1) |
| `createdAt` | Text (14) |
| `modifiedAt` | Text (14) |

## Computed members

| Member | Kind | Description |
|---|---|---|
| `storeName` | getter | c_店舗名 (FileMaker stored calculation) |
| `displayLabel` | getter | c_商品名店舗名 (FileMaker stored calculation) |
| `orderLabel` | getter | order label as shown on the order screen: 商品名（店舗名）（¥価格） |
