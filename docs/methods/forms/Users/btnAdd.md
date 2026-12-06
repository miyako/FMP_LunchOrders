# Object method: `Users.btnAdd`

_(no description)_

## Source

```4d
var $u : cs.UsersEntity
$u:=ds.Users.new()
$u.id:=Generate UUID
OpenWindow("UserDetail"; "利用者を追加"; New object("user"; $u); True)
Users_reload()
```
