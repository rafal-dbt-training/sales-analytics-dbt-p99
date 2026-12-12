#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <dbt_project_object> <target>" >&2
  exit 2
fi

object="$1"
target="$2"

case "$target" in
  ci|prod) ;;
  *)
    echo "Unsupported target: $target" >&2
    exit 2
    ;;
esac

GATE_TESTS=(assert_sales_valid_order_ids assert_sales_totals assert_sales_region_kpis assert_sales_published_mart assert_monthly_kpis)

listed="$(snow dbt execute -x "$object" list \
  --resource-type test --select "${GATE_TESTS[@]}" \
  --target "$target" --output name)"

printf '%s\n' "$listed"

for test_name in "${GATE_TESTS[@]}"; do
  if ! printf '%s\n' "$listed" | grep -Fxq "$test_name"; then
    echo "Missing or disabled release test: $test_name" >&2
    exit 1
  fi
done

snow dbt execute -x "$object" test \
  --select "${GATE_TESTS[@]}" --target "$target" --warn-error