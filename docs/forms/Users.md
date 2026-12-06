# Form: Users

![Users](../screenshots/users.png)

| | |
|---|---|
| Title | `利用者一覧` |
| Destination | `detailScreen` |
| Color scheme | `system` |
| Canvas | 720 x 524 |

## Description

利用者一覧 — form method

## Objects

| Object | Type | Position | Data source | Events |
|---|---|---|---|---|
| `headerRect` | rectangle | 0,0 720x56 |  |  |
| `headerTitle` | text | 20,14 400x28 | text: 利用者一覧 |  |
| `countText` | input | 560,14 140x26 | Form.countText |  |
| `usersList` | listbox | 20,72 680x380 | Form.users | onDoubleClick → `ObjectMethods/usersList.4dm` |
| `btnAdd` | button | 20,470 140x34 | 利用者を追加 | onClick → `ObjectMethods/btnAdd.4dm` |

### `usersList` columns

| Column | Source | Header | Enterable |
|---|---|---|---|
| `colUname` | `This.name` | 氏名 | False |
| `colUkana` | `This.nameKana` | カナ | False |
| `colUno` | `This.employeeNo` | 管理番号 | False |
| `colUdept` | `This.department` | 所属 | False |
| `colUtotal` | `This.orderTotal` | 依頼総額 | False |

## Form variables

- `Form.countText`
- `Form.selectedUser`
- `Form.users`

## Object methods

### `btnAdd`

```4d
var $u : cs.UsersEntity
$u:=ds.Users.new()
$u.id:=Generate UUID
OpenWindow("UserDetail"; "利用者を追加"; New object("user"; $u); True)
Users_reload()
```

### `usersList`

```4d
Case of 
	: (FORM Event.code=On Double Clicked)
		If (Form.selectedUser#Null)
			OpenWindow("UserDetail"; String(Form.selectedUser.name); New object("user"; Form.selectedUser); True)
			Users_reload()
		End if 
End case
```
