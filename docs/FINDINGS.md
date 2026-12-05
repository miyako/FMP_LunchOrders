# FINDINGS — 4D 21.2 LTS (100695) notes from the FMP_LunchOrders port

Runtime-verified on tool4d and the full 4D GUI. Build: 4D 21.2 LTS 100695,
macOS. Companion to the reference port's FINDINGS (FMP_MachineInspection).

## 1. Collections are 0-based — including `JSON Parse` output

`New collection("a";"b")` → `[0]`="a", `.length`=2, `.indexOf("b")`=1.
`JSON Parse` arrays are also 0-based: `$data.orders[15]` on a 15-element
array raises `-10713 Index in collection is out of range` while `[0]` is the
first element. Porting loops must use `For each` or `0 … length-1`.
(Already documented in `4dlang/references/pitfalls.md`; re-confirmed that it
applies to `JSON Parse` results too.)

Corollary: `Collection.indexOf` returns a **0-based** position (`-1` when
absent) — matches the dropdown `{values;index;currentValue}` convention where
`index` is 1-based-with-0=unset and the selected label is `values[index-1]`.

## 2. `For each` closes with `End for each`, not `End for`

`For ($i;…)` → `End for`; `For each ($e;…)` → `End for each`. Mixing them
gives `Missing trailer` / `if without end if` cascades in check-syntax.

## 3. `EXECUTE METHOD` cannot call value-returning factories (skill asset bug)

The `4dcli` asset `dialog_screenshot_with_data.4dm` does
`EXECUTE METHOD(factory; $form; $formName)` expecting the factory to return
the form-data object. On 21.2 this cannot work:

- Passing an **Object** argument → error `54 Argument types are incompatible`
  at the call site (method never runs).
- Even with scalar args, `EXECUTE METHOD` returns its **first argument**,
  not the method's `return` value (verified: `EXECUTE METHOD("m";"a";"b")`
  yields `"a"`).

Workaround shipped in this project: `Methods/dialog_screenshot_factory.4dm`
calls the fixed project method `capture_factory($formName):Object` directly
(same param protocol minus the factory segment:
`FormName:Page:lang:/path.png`). **Proposed skill fix:** document that
factories must be invoked by direct call, or change the asset to dispatch
through a fixed method name.

## 4. GUI 4D + `--startup-method`: an error means "hang", not exit

If the startup method raises an error (or never reaches `QUIT 4D`), the GUI
process keeps running with no windows — indistinguishable from a hang, and
`kill -9` leaves the `.4DD` needing recovery (next open shows a MESSAGE
dialog that tool4d intercepts and aborts with exit 1 and no stdout).
Always: fresh `--create-data` data file per capture run, one capture per
process, generous timeout, and check the PNG exists rather than the exit code.

Also observed: `tool4d --create-data` intermittently fails the first
`fromCollection` with dbmg `1088 Index is invalid or missing` while indexes
build; a rerun on a fresh file passes — looks like an index-build race.

## 5. Date formatting traps

- `String(d;"M月D日")` does **not** produce day-of-month: `D` yields the
  **day of year** (2026-12-05 → "12月339日"). Use
  `String(d;"M月")+String(Day of(d))+"日"`.
- `Day of week` is not a command; weekday number is `Day number(d)`
  (1–7, Sunday=1).
- `Date("2022-02-07")` parses ISO `yyyy-mm-dd` fine.

## 6. Text PKs need explicit `Generate UUID`

`autogenerate="true"` on a Text PK does not fill a value at runtime:
`entity.save()` fails with dbmg `1116 Mandatory field is Null` until
`entity.id:=Generate UUID` (32 hex chars, no hyphens). test_all asserts both
halves of this behaviour.

## 7. UI verification status

- `test_all` (tool4d, headless): **12/12 PASS** — counts, 1toN/Nto1 relations,
  computed getters, date shift, favorites resolution, text-PK behaviour,
  order write path, cleanup, seed guard.
- All 11 forms captured at runtime with live data (`docs/screenshots/`),
  OCR-verified: hub buttons, store-filtered menu list, cart labels, entity
  detail forms (StoreDetail/MenuItemDetail/UserDetail) with correct records.
- **Not verified headlessly:** actual mouse selection inside collection
  listboxes (`currentItemSource` two-way binding) and button clicks. The
  bindings follow the same pattern as the reference port; residual risk noted.
