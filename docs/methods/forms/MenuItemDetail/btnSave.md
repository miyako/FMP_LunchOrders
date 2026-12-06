# Object method: `MenuItemDetail.btnSave`

_(no description)_

## Source

```4d
If (Form.item#Null)
	If (Form.selectedStoreChoice#Null)
		ALERT("店舗を選択してください。")
	Else
		Form.item.storeID:=Form.selectedStoreChoice.id
		Form.item.modifiedAt:=Stamp_Now()
		Form.item.save()
		ALERT("保存しました。")
	End if 
End if
```
