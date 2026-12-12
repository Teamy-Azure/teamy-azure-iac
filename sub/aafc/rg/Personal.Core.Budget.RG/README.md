# Personal subscription budget alerts

Two independent sibling roots manage monthly subscription spend alerts for
subscription `6cb7032f-2437-4f5e-91e8-676cb67e5444`:

| Root | Owns | State key suffix |
| --- | --- | --- |
| `resource_group/` | `Personal.Core.Budget.RG` in `canadacentral` | `resource_group.tfstate` |
| `budget/` | Global email Action Group (`personal-billing-email`) and `$200` monthly subscription budget (`50%` Actual, `80%` Actual, `100%` Forecasted) | `budget.tfstate` |

Both backends use `personalcorestatefile/statefiles` under
`resource-groups/Personal.Core.Budget.RG/`. Deploy `resource_group/` first, then
`budget/`.
