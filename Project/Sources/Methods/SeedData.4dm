// Seeds the database from Resources/sampleData.json, which was generated from
// the original 弁当取りまとめ.fmp12 dump (fmp2json; see Documentation/Port-mapping.md).
// Record ids are the original FileMaker UUIDs, so foreign keys match the dump
// and the port can be verified against it. Runs only when the database is empty.
//
// 依頼日 is shifted by (Current date - 2022-06-24) so that the newest seeded
// order lands on today and the daily/monthly aggregation screens are live on
// first launch. The anchor is the latest 依頼日 in the source dump.

#DECLARE($silent : Boolean)

var $data : Object
var $file : 4D.File
var $offset : Integer
var $row : Object

If (ds.Stores.all().length>0)
	If (Not($silent))
		ALERT("サンプルデータは既に登録されています。")
	End if 
	return 
End if 

$file:=File("/RESOURCES/sampleData.json")
If (Not($file.exists))
	If (Not($silent))
		ALERT("sampleData.json が見つかりません。")
	End if
	return
End if

$data:=JSON Parse($file.getText())

// shift every seeded 依頼日 by one offset so the demo is live today
$offset:=Current date-Date("2022-06-24")
For each ($row; $data.orders)
	$row.orderDate:=Date($row.orderDate)+$offset
End for each 

// parents first: foreign keys are enforced (integrity reject)
ds.AppSettings.fromCollection($data.appSettings)
ds.Stores.fromCollection($data.stores)
ds.Users.fromCollection($data.users)
ds.MenuItems.fromCollection($data.menuItems)
ds.Orders.fromCollection($data.orders)

If (Not($silent))
	ALERT("サンプルデータを登録しました。")
End if 
