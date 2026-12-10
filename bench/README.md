# bench/

The suite itself. Documentation lives at the repository root:

- [`../README.md`](../README.md) — what it is, quickstart, file map
- [`../docs/WHY.md`](../docs/WHY.md) — problem statement, the benchmark landscape, positioning
- [`../docs/PRECISION.md`](../docs/PRECISION.md) — comparing NVFP4 / MXFP4 / FP8 on your own GPU
- [`../docs/METHOD.md`](../docs/METHOD.md) — the measurement method, metric by metric

`oif-bench.sh` resolves its repository root as the parent of this directory and reads
`versions.env` from there, so this layout must be preserved.
