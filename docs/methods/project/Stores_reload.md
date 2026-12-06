# Method: `Stores_reload`

| | |
|---|---|
| File | `Project/Sources/Methods/Stores_reload.4dm` |
| Signature | _(none)_ |

## Description

Refreshes the Stores list. Must run inside the Stores form.

## Source

```4d
Form.stores:=ds.Stores.all().orderBy("name asc")
Form.countText:=String(Form.stores.length)+" 店舗"
Form.selectedStore:=Null
```

## Calls

