# Backup & Photo Archive Storage Estimator · ARA 3587

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="logo">

**Estimates cards and backups for archived photos: gigabytes, per-card load and archive total.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Estimates cards and backups for archived photos: gigabytes, per-card load and archive total. The demo is offline and deterministic: same input, same output, every time.

- Size in GB is frames times MB: no mystery, just multiplication.
- Two cards and two backups is a floor, not a luxury, for irreplaceable frames.
- Format cards in the camera that will use them, after the backup is verified.
- Your photos stay on your machine here: nothing is uploaded, ever.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:35870> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Frames / photos** = `1000.0`
- **MB per frame** = `30.0`
- **Cards** = `2.0`
- **Backup copies** = `2.0`

Outputs:

- **Total size (GB)**: `30.0`
- **GB per card**: `15.0`
- **Frames per 64 GB card**: `2133.33`
- **Archive total with backups (GB)**: `90.0`

```console
$ ./bin/ara3587 demo
Backup & Photo Archive Storage Estimator
{"agent": "ara3587", "name": "Backup & Photo Archive Storage Estimator", "inputs": [1000.0, 30.0, 2.0, 2.0], "result": [30.0, 15.0, 2133.33, 90.0]}
$ ./bin/ara3587 calculate 1000.0 30.0 2.0 2.0 3
```

![Headline figure by variant](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3587","port":35870}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your numbers never leave this machine.

## Honest limits

Planning aid, not a light meter: exposure math is exact for the model (EV, stops, equivalent pairs), but real scenes, metering and taste decide the frame. Storage and print figures are estimates - verify backups and test prints. Your photos never leave this machine.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math, variant factor, validation, trilingual page, linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (35xx · Photography, Light & Image).
