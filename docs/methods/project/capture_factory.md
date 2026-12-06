# Method: `capture_factory`

| | |
|---|---|
| File | `Project/Sources/Methods/capture_factory.4dm` |
| Signature | `$formName : Text` |

## Description

returns the form data object for dialog_screenshot_with_data captures

## Source

```4d
Case of
	: ($formName="StoreDetail")
		return New object("store"; ds.Stores.query("name = :1"; "Nao's kitchen").first())
	: ($formName="MenuItemDetail")
		return New object("item"; ds.MenuItems.all().orderBy("name asc").first())
	: ($formName="UserDetail")
		return New object("user"; ds.Users.all().orderBy("nameKana asc").first())
End case
return {}
```

## Calls

