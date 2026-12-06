# `StoresEntity`

| | |
|---|---|
| Class | `cs.StoresEntity` |
| Table | `Stores` |
| File | `Project/Sources/Classes/StoresEntity.4dm` |

## Description

StoresEntity — computed attributes for the 店舗マスタ table

## Fields

| Field | Type code |
|---|---|
| `id` | Text (UUID) (10) |
| `name` | Text (14) |
| `orderMethod` | Text (14) |
| `legacyOrderMethod` | Text (14) |
| `contact` | Text (14) |
| `closedDays` | Text (14) |
| `businessHours` | Text (14) |
| `notes` | Text (14) |
| `createdAt` | Text (14) |
| `modifiedAt` | Text (14) |

## Computed members

| Member | Kind | Description |
|---|---|---|
| `displayLabel` | getter | — |
| `menuCount` | getter | number of menu items sold by this store |
| `infoLabel` | getter | contact + hours one-liner for list display |
