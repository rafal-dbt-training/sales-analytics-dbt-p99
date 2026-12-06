# Sales Analytics — Collaboration Review Guide

## Branch and Review Rules

- Use feature/<short-description> for project changes.
- Changes reach main through a pull request and peer review.
- Do not commit secrets, private keys or generated dbt artifacts.
- A Git merge does not execute dbt or deploy production objects.

## Focused dbt Review

1. Verify that fct_order preserves the valid-order rule and region column.
2. Verify that assert_sales_region_kpis checks the published regional mart.
3. Confirm that existing tests and expected RAW warnings are retained.

## One Risk Worth Reviewing

A change to the customer join in models/marts/fct_order.sql could incorrectly include order 1006; review the join and tests/assert_sales_valid_order_ids.sql.