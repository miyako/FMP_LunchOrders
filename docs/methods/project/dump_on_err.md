# Method: `dump_on_err`

| | |
|---|---|
| File | `Project/Sources/Methods/dump_on_err.4dm` |
| Signature | _(none)_ |

## Description

called by test_all's ON ERR CALL

## Source

```4d
var $first : Object
ON ERR CALL(""; ek local)
$first:=Last errors[0]
LOG EVENT(Into system standard outputs; "failed in "+Error method+":"+String(Error line)+" ("+String($first.errCode)+"): "+$first.message)
```

## Calls

