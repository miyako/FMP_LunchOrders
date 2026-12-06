# `UsersEntity`

| | |
|---|---|
| Class | `cs.UsersEntity` |
| Table | `Users` |
| File | `Project/Sources/Classes/UsersEntity.4dm` |

## Description

UsersEntity — computed attributes for the 利用者 table

## Fields

| Field | Type code |
|---|---|
| `id` | Text (UUID) (10) |
| `name` | Text (14) |
| `nameKana` | Text (14) |
| `notes` | Text (14) |
| `employeeNo` | Text (UUID) (10) |
| `department` | Text (14) |
| `createdAt` | Text (14) |
| `modifiedAt` | Text (14) |

## Computed members

| Member | Kind | Description |
|---|---|---|
| `displayLabel` | getter | c_氏名管理番号所属 (FileMaker stored calculation): 氏名 + 管理番号 + 所属部署 |
| `orderTotal` | getter | c_依頼総額 (FileMaker stored calculation): sum of all order prices |
| `unsettledTotal` | getter | c_依頼未精算額 (FileMaker stored calculation): sum of unsettled order prices |
