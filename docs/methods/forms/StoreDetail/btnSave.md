# Object method: `StoreDetail.btnSave`

_(no description)_

## Source

```4d
If (Form.store#Null)
	Form.store.modifiedAt:=Stamp_Now()
	Form.store.save()
	ALERT("保存しました。")
End if
```
