# Method: `OrderRequest_clearCart`

| | |
|---|---|
| File | `Project/Sources/Methods/OrderRequest_clearCart.4dm` |
| Signature | _(none)_ |

## Description

クリア — empties the cart inside the OrderRequest form.

## Source

```4d
Form.cart:=New collection()
OrderRequest_refreshCart()
```

## Calls

- `OrderRequest_refreshCart()`
