# Entity-Relationship Diagram

## Data Model Overview

```
Seeds (Raw Layer)                Staging                    Intermediate                 Marts
═══════════════                  ═══════                    ════════════                 ═════

┌──────────────┐    ┌─────────────────┐
│ raw_customers│───>│  stg_customers  │──────────────────────────────────┐
└──────────────┘    └─────────────────┘                                  │
                                                                        ▼
                                                    ┌────────────────────────────┐
                                                    │  int_customer_order_history │
                                                    └─────────────┬──────────────┘
                                                                  │
                                                                  ▼
                                                    ┌──────────────────┐
                                                    │  dim_customers   │
                                                    └──────────────────┘

┌──────────────┐    ┌─────────────────┐
│  raw_orders  │───>│   stg_orders    │──┐
└──────────────┘    └─────────────────┘  │          ┌──────────────────┐
                                         ├─────────>│    fct_orders    │
┌──────────────┐    ┌─────────────────┐  │          └──────────────────┘
│ raw_payments │───>│  stg_payments   │──┘                  ▲
└──────────────┘    └─────────────────┘                     │
                                         ┌─────────────────────────────────┐
                                         │ int_orders_pivoted_to_payments  │
                                         └─────────────────────────────────┘

┌──────────────┐    ┌─────────────────┐             ┌──────────────────┐
│ raw_products │───>│  stg_products   │────────────>│  dim_products    │
└──────────────┘    └─────────────────┘             └──────────────────┘
```

## Key Relationships

| From | To | Join Key | Cardinality |
|------|-----|----------|-------------|
| stg_orders | stg_customers | customer_id | Many-to-One |
| stg_payments | stg_orders | order_id | Many-to-One |
| fct_orders | dim_customers | customer_id | Many-to-One |
| int_orders_pivoted_to_payments | stg_payments | order_id | One-to-Many (aggregated) |
| int_customer_order_history | stg_orders | customer_id | One-to-Many (aggregated) |
