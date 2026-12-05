// Japanese weekday name for a date: 日月火水木金土 (Day number: Sunday=1..Saturday=7)

#DECLARE($d : Date) : Text

var $names : Collection
var $dow : Integer

$names:=New collection("日"; "月"; "火"; "水"; "木"; "金"; "土")
$dow:=Day number($d)
return $names[$dow-1]
