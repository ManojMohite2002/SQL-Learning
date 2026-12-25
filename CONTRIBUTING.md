# Add a lesson

1. Choose a stable numbered folder under modules, or a descriptive folder under business-scenarios.
2. Copy the [lesson template](templates/lesson.md) into README.md and add one read-only statement in query.sql. Include explicit ordering for multiple rows.
3. Independently calculate the expected rows as an array of arrays in expected.json. Follow [this example](modules/01-select/expected.json).
4. Run `node scripts/check.mjs --show`. The runner discovers both collections and compares values and row order.
5. Update the [index](README.md), totals and [roadmap](ROADMAP.md). Use fictional data only.
