#DECLARE($params : Object) -> $out : Text
// headless test suite: seed + assertions; prints PASS/FAIL lines, ends with QUIT 4D
ON ERR CALL("dump_on_err"; ek local)

var $pass; $fail : Integer
var $log : Text

SeedData(True)

// --- counts (stores 5, menuItems 27, users 4, orders 15, appSettings 1)
var $c : Object
$c:=New object()
$c.stores:=ds.Stores.all().length
$c.items:=ds.MenuItems.all().length
$c.users:=ds.Users.all().length
$c.orders:=ds.Orders.all().length
$c.settings:=ds.AppSettings.all().length
If (($c.stores=5) & ($c.items=27) & ($c.users=4) & ($c.orders=15) & ($c.settings=1))
	$pass+=1
	$log:="PASS counts "+JSON Stringify($c)
Else
	$fail+=1
	$log:="FAIL counts "+JSON Stringify($c)
End if
LOG EVENT(Into system standard outputs; $log)

// --- 1toN relation: store -> menuItems
var $s : cs.StoresEntity
$s:=ds.Stores.query("name = :1"; "Nao's kitchen").first()
If ($s#Null)
	var $n : Integer
	$n:=$s.menuItems.length
	If (($n>0) & ($s.menuCount=$n))
		$pass+=1
		LOG EVENT(Into system standard outputs; "PASS 1toN menuItems="+String($n))
	Else
		$fail+=1
		LOG EVENT(Into system standard outputs; "FAIL 1toN menuItems="+String($n))
	End if
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL store not found")
End if

// --- Nto1 relation: menuItem -> store, computed attributes
var $mi : cs.MenuItemsEntity
$mi:=ds.MenuItems.query("store.name = :1"; "お弁当のいたばし").first()
If ($mi#Null)
	If (($mi.store.name="お弁当のいたばし") & ($mi.storeName="お弁当のいたばし") & ($mi.orderLabel#""))
		$pass+=1
		LOG EVENT(Into system standard outputs; "PASS Nto1 store + computed labels")
	Else
		$fail+=1
		LOG EVENT(Into system standard outputs; "FAIL Nto1 store.name="+$mi.store.name)
	End if
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL menuItem not found via relation query")
End if

// --- order relations + computed totals
var $u : cs.UsersEntity
$u:=ds.Users.query("nameKana = :1"; "ヤマダ タロウ").first()
If ($u=Null)
	$u:=ds.Users.all().first()
End if
If ($u#Null)
	If (($u.orders.length>0) & ($u.orderTotal>0))
		$pass+=1
		LOG EVENT(Into system standard outputs; "PASS user orders="+String($u.orders.length)+" total="+String($u.orderTotal))
	Else
		$fail+=1
		LOG EVENT(Into system standard outputs; "FAIL user orders="+String($u.orders.length))
	End if
	var $o : cs.OrdersEntity
	$o:=$u.orders.first()
	If ($o#Null)
		If (($o.storeName#"") & ($o.itemName#""))
			$pass+=1
			LOG EVENT(Into system standard outputs; "PASS order snapshots storeName/itemName")
		Else
			$fail+=1
			LOG EVENT(Into system standard outputs; "FAIL order snapshots")
		End if
	Else
		$fail+=1
		LOG EVENT(Into system standard outputs; "FAIL order snapshots: null order")
	End if
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL user not found")
End if

// --- date shift: newest seeded order lands on today
var $todayOrders : cs.OrdersSelection
$todayOrders:=ds.Orders.query("orderDate = :1"; Current date)
If ($todayOrders.length=1)
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS date shift today orders="+String($todayOrders.length))
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL date shift today orders="+String($todayOrders.length))
End if

// --- favorites resolve to real menu items
var $st : cs.AppSettingsEntity
$st:=ds.AppSettings.all().first()
If ($st#Null)
	var $okFav : Boolean
	$okFav:=True
	If (($st.favoriteMenu1#"") & (ds.MenuItems.get($st.favoriteMenu1)=Null))
		$okFav:=False
	End if
	If (($st.favoriteMenu2#"") & (ds.MenuItems.get($st.favoriteMenu2)=Null))
		$okFav:=False
	End if
	If (($st.favoriteMenu3#"") & (ds.MenuItems.get($st.favoriteMenu3)=Null))
		$okFav:=False
	End if
	If ($okFav)
		$pass+=1
		LOG EVENT(Into system standard outputs; "PASS favorite IDs resolve")
	Else
		$fail+=1
		LOG EVENT(Into system standard outputs; "FAIL favorite IDs resolve")
	End if
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL appSettings missing")
End if

// --- text PK: autogenerate does NOT fill a UUID at runtime
var $e : cs.StoresEntity
$e:=ds.Stores.new()
$e.name:="テスト店舗"
var $status : Object
$status:=$e.save()
If (Not($status.success))
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS text PK is not auto-filled")
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL text PK was auto-filled id=["+$e.id+"]")
End if
$e.id:=Generate UUID
$status:=$e.save()
If (($status.success) & (Length($e.id)=32))
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS explicit Generate UUID id="+$e.id)
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL explicit uuid status="+JSON Stringify($status))
End if

// --- order write path (replicates OrderRequest_submit)
var $beforeOrders : Integer
$beforeOrders:=ds.Orders.all().length
var $uo : cs.OrdersEntity
$uo:=ds.Orders.new()
$uo.id:=Generate UUID
$uo.userID:=$u.getKey()
$uo.menuID:=$mi.getKey()
$uo.price:=$mi.price
$uo.orderDate:=Current date
$uo.isSettled:=False
$uo.storeName:=$mi.storeName
$uo.itemName:=$mi.name
$uo.createdAt:=Stamp_Now()
$uo.modifiedAt:=$uo.createdAt
$status:=$uo.save()
If (($status.success) & (ds.Orders.all().length=($beforeOrders+1)))
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS order write path")
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL order write path status="+JSON Stringify($status))
End if

// --- cleanup: drop the two test rows
$uo.drop()
$e.drop()
If ((ds.Orders.all().length=$beforeOrders) & (ds.Stores.all().length=5))
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS cleanup")
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL cleanup orders="+String(ds.Orders.all().length)+" stores="+String(ds.Stores.all().length))
End if

// --- idempotent seed guard
SeedData(True)
If (ds.Stores.all().length=5)
	$pass+=1
	LOG EVENT(Into system standard outputs; "PASS seed guard (no double import)")
Else
	$fail+=1
	LOG EVENT(Into system standard outputs; "FAIL seed guard stores="+String(ds.Stores.all().length))
End if

LOG EVENT(Into system standard outputs; "RESULT pass="+String($pass)+" fail="+String($fail))
If ($fail=0)
	LOG EVENT(Into system standard outputs; "PASS test_all")
End if
QUIT 4D
