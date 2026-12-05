# FMP_LunchOrders — 弁当とりまとめ

4D port of the Claris FileMaker sample app **0102 弁当取りまとめ**
(<https://content.claris.com/jpapps/0102>), targeting **4D 21.2 LTS**.

The original `.fmp12` is **not** redistributed; it lives in `Source/`
(git-ignored) for reference only. All sample data was extracted with
`fmp2json`/`fmp2sqlite` and is re-seeded from `Resources/sampleData.json`,
which keeps the original FileMaker UUIDs so foreign keys line up with the dump.

## Run

```bash
# headless test suite (seeds a fresh data file, prints PASS/FAIL, quits)
tool4d --project=Project/FMP_LunchOrders.4DProject \
       --data=/path/to/FMP_LunchOrders.4DD --create-data \
       --startup-method=test_all --skip-onstartup

# interactive: open the project in 4D 21.2; On Startup seeds sample data
# on first launch and opens the 弁当とりまとめ menu window.
```

## Layout

| Path | Contents |
|------|----------|
| `Project/Sources/catalog.4DCatalog` | Stores, MenuItems, Users, Orders, AppSettings + relations |
| `Project/Sources/Classes/` | ORDA entity classes with the FileMaker calculated fields as getters |
| `Project/Sources/Forms/` | Menu hub, OrderRequest, Stores/StoreDetail, MenuItems/MenuItemDetail, Users/UserDetail, Favorites, OrdersOutput, About |
| `Project/Sources/Methods/` | project methods (OrderRequest_*, OrdersOutput_*, *_reload, SeedData, test_all, screenshot chain) |
| `Resources/sampleData.json` | seed data generated from the .fmp12 dump |
| `docs/` | port mapping notes, runtime screenshots, findings |

See `docs/Port-mapping.md` for the FileMaker → 4D field/form mapping and
`docs/FINDINGS.md` for 4D 21.2 runtime findings encountered during the port.
