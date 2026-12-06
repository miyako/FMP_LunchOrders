# Method: `MenuItems_reload`

| | |
|---|---|
| File | `Project/Sources/Methods/MenuItems_reload.4dm` |
| Signature | _(none)_ |

## Description

Refreshes the MenuItems list. Must run inside the MenuItems form.

## Source

```4d
Form.items:=ds.MenuItems.all().orderBy("store.name asc, name asc")
Form.countText:=String(Form.items.length)+" 品"
Form.selectedItem:=Null
```

## Calls

