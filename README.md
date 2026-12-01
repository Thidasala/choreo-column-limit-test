# column-limit-test

Lab service for testing how many entries the Choreo Configure & Deploy form accepts
in array configurables (plain `string[]`, `record[]` with nested `columns`, and a single
record with a `columns` array).

- `GET /counts`: number of entries that reached the runtime for each configurable
- `GET /values`: full configurable values
