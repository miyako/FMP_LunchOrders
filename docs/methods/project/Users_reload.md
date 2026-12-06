# Method: `Users_reload`

| | |
|---|---|
| File | `Project/Sources/Methods/Users_reload.4dm` |
| Signature | _(none)_ |

## Description

Refreshes the Users list. Must run inside the Users form.

## Source

```4d
Form.users:=ds.Users.all().orderBy("nameKana asc")
Form.countText:=String(Form.users.length)+" 名"
Form.selectedUser:=Null
```

## Calls

