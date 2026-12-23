# 03 JulixPlot

A figure you pan, zoom and orbit: a step-response fit with its residual and cost surface, drawn with [JulixPlot](https://github.com/paperboatlab/JulixPlot.jl) (pinned in `Manifest.toml`) and saved as SVG. JulixPlot's example for [Paperboat Julix](https://github.com/paperboatlab/julix).

**Docs:** <https://paperboatlab.org/apps/julix/>

## Run

```sh
paperboat app open julix .
```

Open `main.jl` and run it (F5), or a cell at a time (Ctrl Enter). Without Julix:
`julia --project=. -e 'import Pkg; Pkg.instantiate()'`, then `julia --project=. main.jl`.

## Check

```sh
paperboat example check .
```

The script writes `out/results.toml`; the check compares it with `golden.json`.
