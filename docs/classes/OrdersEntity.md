# `OrdersEntity`

| | |
|---|---|
| Class | `cs.OrdersEntity` |
| Table | `Orders` |
| File | `Project/Sources/Classes/OrdersEntity.4dm` |

## Description

OrdersEntity — computed attributes for the 依頼 (orders) table

## Fields

| Field | Type code |
|---|---|
| `id` | Text (UUID) (10) |
| `userID` | Text (UUID) (10) |
| `menuID` | Text (UUID) (10) |
| `price` | Integer (4) |
| `orderDate` | Date (8) |
| `isSettled` | Boolean (1) |
| `storeName` | Text (14) |
| `itemName` | Text (14) |
| `createdAt` | Text (14) |
| `modifiedAt` | Text (14) |

## Computed members

| Member | Kind | Description |
|---|---|---|
| `displayLabel` | getter | — |
| `dateLabel` | getter | — |
| `settledLabel` | getter | — |
