# EV Instrument Cluster HMI (CAN-based, Linux)

A personal, industry-style practice project for an electric-vehicle instrument
cluster HMI driven by simulated CAN signals. The planned stack is C++17 and
Qt/QML on Ubuntu, with layered design, requirements traceability, static
analysis, automated tests, CI, and versioned releases.

> **Disclaimer:** This personal project is inspired by modern Indian EV
> cockpits. It is not affiliated with or endorsed by Mahindra or any other
> OEM. All signals and DBC definitions will be original to this project.

> **Project status:** This repository currently contains the initial project
> scaffold and Qt starter application. The CAN gateway, simulator, HMI
> features, tests, and CI described below are planned; they are not yet
> implemented. Build and test results are intentionally not reported until
> measured.

## Planned v0.1 scope

- Display speed, gear, battery SoC, range, and tell-tales on a 1920x720 cluster
- DBC-driven CAN decoding over SocketCAN (`vcan0`, with real `can0` as a goal)
- Signal timeout handling: hold the last value after 2 missed cycles, mark it
  invalid after 5, and recover on the first valid frame
- Drive state machine: Off, Ready, Drive, and Fault
- Priority-based alerts, including low battery and CAN loss
- ECU simulators with fault injection for frame loss, bad values, and bus-off

## Architecture

**Planned data flow**

```text
vcan0 -> CanGateway -> SignalMonitor/Cache -> IVehicleService (IPC)
      -> Logic (DriveStateMachine, AlertManager) -> ViewModels -> QML UI
```

| Layer | Planned modules | Pattern |
|---|---|---|
| Gateway | CanGateway, DbcDecoder, SignalMonitor | Adapter, Observer |
| Service | IVehicleService, IpcServer/IpcClient | Facade, Dependency Injection |
| Logic | DriveStateMachine, AlertManager | State, Observer |
| UI | QML, ViewModels | MVVM |

See [docs/HLD.md](docs/HLD.md) and [docs/LLD/](docs/LLD/) for the architecture
documents as they are developed.

## Repository layout

```text
cmake/      CMake toolchain, sanitizer, and coverage configuration
dbc/        DBC definitions
docs/       Requirements, design, interfaces, tests, and traceability
src/        Gateway, service, logic, diagnostics, UI, and common code
sim/        ECU simulator
test/       Unit, mock, integration, and system tests
ci/         Continuous integration configuration
packaging/  Release packaging
```

## Getting started

### Prerequisites

The current Qt starter application requires CMake, a C++17 compiler, and Qt 5
or Qt 6 with the Core and Quick components. The planned CAN workflow will also
require `can-utils`, `python-can`, GoogleTest, `clang-tidy`, `cppcheck`, and
Python 3.

### Build the current Qt starter application

```bash
cmake -S . -B build
cmake --build build
```

The CAN gateway, simulator, and cluster runtime are not implemented yet, so
their planned run and test commands are not available.

## Quality gates

Planned quality checks include:

- `clang-format`, `clang-tidy`, and `cppcheck`; see
  [CODING_STANDARD.md](CODING_STANDARD.md)
- GoogleTest unit tests and gcov/lcov coverage
- ASan/UBSan builds in CI
- Requirement traceability in [docs/traceability.csv](docs/traceability.csv)

No test, coverage, or static-analysis results have been measured yet.

## Development workflow

The intended workflow is issue-linked feature branches, pull-request review,
CI checks, and versioned releases. Branch names, commit conventions, and the
release process are not established yet.

## Requirements and tests

The following are examples of planned requirements, not implemented or
verified behavior. Requirement IDs and test cases will be maintained in the
project traceability and test documents.

| Req | Planned behavior | Planned test |
|---|---|---|
| REQ-BAT-001 | Show SoC; hold on 2 missed frames; show `--` after 5 | TC-BAT-001..003 |
| REQ-SPD-001 | Show speed from CAN and update every cycle | TC-SPD-001 |

## Hardware roadmap

- [ ] Raspberry Pi 4 (aarch64) cross-build
- [ ] USB-CAN adapter on `can0`
- [ ] systemd services for gateway and HMI

## Results

Metrics will be filled in after measurement. No results are available yet.

| Metric | v0.1 | v1.0 |
|---|---|---|
| Unit test count | — | — |
| Branch coverage (logic) | — | — |
| Static analysis findings | — | — |
| Cold start to first frame | — | — |

## Roadmap

- **v0.1:** Signal pipeline and cluster
- **v1.0:** C++17 refinements, Strategy/Command patterns, sanitizers, fuzzing,
  climate, charging, and software-update modules

## License

MIT (a `LICENSE` file has not yet been added).
