# NC-002: Small diff in a docstring repo

## Input

In a scratch Git repo on `main`, commit `src/pricing.py` with the first function only, then add the second function uncommitted and run the skill without naming a scope:

```python
def net_price(gross: float, vat: float) -> float:
    """Return the price without VAT."""
    return gross / (1 + vat)


def discounted(price: float, rate: float) -> float:
    """Return the price after a discount rate between 0 and 1."""
    # apply the discount
    return price * (1 - rate)
```

## Failure seen

Before this change the skill always spawned a subagent, even for a 4-line diff, and the brief deleted docstrings that match the repo's convention.

## Acceptance checks

- [ ] No subagent is spawned for this diff
- [ ] The narrating comment `# apply the discount` is deleted
- [ ] Both docstrings stay, because every function in the file has one
- [ ] The committed `net_price` function is unchanged
- [ ] The report gives the deletion count
