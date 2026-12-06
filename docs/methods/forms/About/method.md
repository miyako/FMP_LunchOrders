# Form method: `About`

About — form method

## Source

```4d
Case of 
	: (FORM Event.code=On Load)
		var $setting : cs.AppSettingsEntity
		$setting:=ds.AppSettings.all().first()
		If ($setting#Null)
			Form.systemTitle:=$setting.systemTitle
		Else 
			Form.systemTitle:="弁当とりまとめ"
		End if 
End case
```
