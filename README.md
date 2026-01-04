# tinygrad radar bench repo

This repo holds radar bench scripts for tinygrad (Lean backend).
Radar runs these scripts with two args:
1) path to the tinygrad repo clone
2) path to the JSONL output file

Scripts live under `scripts/`. They call `lake exe tg4_leanbench` in `lean4/`.

## Scripts
- `scripts/bench_all.sh`: run all benches
- `scripts/bench_buffer.sh`: suite `buffer`
- `scripts/bench_data.sh`: suite `data`
- `scripts/bench_tensor.sh`: suite `tensor`
- `scripts/bench_gpu.sh`: suite `gpu`

## Local run
```
./scripts/bench_gpu.sh /path/to/tinygrad /tmp/radar.jsonl
```

## Config templates
See `config/server.example.yaml` and `config/runner.example.yaml` for a starting point.
