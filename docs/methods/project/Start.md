# Method: `Start`

| | |
|---|---|
| File | `Project/Sources/Methods/Start.4dm` |
| Signature | `$params : Object` |

## Description

FMP_LunchOrders — 弁当取りまとめ (4D port of Claris sample app 0102) Startup entry point. See the 4dstartup skill for the pattern.

## Source

```4d
var $title : Text
var $window; $left; $top; $right; $bottom : Integer

If (Count parameters=0)
	CALL WORKER(1; Current method name; {})
	return 
End if 

$title:="弁当取りまとめ"

ARRAY LONGINT($windows; 0)
WINDOW LIST($windows)
var $i : Integer
For ($i; 1; Size of array($windows))
	$window:=$windows{$i}
	If (Window process($window)=Current process) && (Get window title($window)=$title)
		GET WINDOW RECT($left; $top; $right; $bottom; $window)
		SET WINDOW RECT($left; $top; $right; $bottom; $window)
		return 
	End if 
End for 

SeedData(True)

SET MENU BAR(1)
$window:=Open form window("Menu"; Plain form window; Horizontally centered; Vertically centered)
SET WINDOW TITLE($title; $window)
DIALOG("Menu"; $params; *)
```

## Calls

- `SeedData()`
