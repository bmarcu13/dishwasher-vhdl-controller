# Dishwasher Controller in VHDL

This project implements a dishwasher program selector in VHDL. It combines an input-driven state machine with a synchronous preset ROM and a 10-bit parameter register. The implemented sequence covers program selection and  ROM-to-register transfer attempt. The final state has no wash-cycle logic.

Originally developed in 2023 as part of the Digital Systems Design course at the Technical University of Cluj-Napoca. Published on GitHub in November 2026 for portfolio purposes.

## RTL architecture

| Module | Responsibility |
| --- | --- |
| `Circuit` | Vivado design top. Instantiates `ControlUnit`, `ROM`, and `RAM`. Its external ports are `CLK`, `RST`, `SL`, `SR`, `OK`, and `PAUSE`, all inputs. The 3-bit `DBG_STATE` signal stays inside the top level. |
| `ControlUnit` | Stores the current state and selection indices in process variables. Evaluates the selection inputs and drives `ROM_ADDR`, `RAM_DIN`, `RAM_WE`, and `DBG_STATE`. |
| `ROM` | Stores five fixed 10-bit presets. Reads a 3-bit address on the rising edge of `CLK`. The word at address 2 contains two `X` bits. |
| `RAM` | Implements a single 10-bit register initialized to zero. It captures `DIN` when `WE` is high at a rising clock edge and updates `DOUT` on every rising edge. Its `RST` port is unused. |

## State and timing behavior

Asserting `RST` sends `ControlUnit` to state 0, the initial state.

| State | Selection and transition |
| --- | --- |
| 0 · Reset | Releasing `RST` clears the selections and write enable, then enters state 1. |
| 1 · Mode | With `OK` low, `SL` or `SR` toggles preset/manual mode. `OK` high enters state 2 for preset mode or state 3 for manual mode. |
| 2 · Preset | `SL` and `SR` step through the five preset indices while `OK` is low. Confirmation schedules the transfer signals and enters state 7. |
| 3 · Manual temperature | `SL` and `SR` step through a three-value index. Confirmation enters state 4. |
| 4 · Manual time | `SL` and `SR` step through the same three-value index. Confirmation enters state 5. |
| 5 · Prewash selection | The implemented modulo-one selection evaluates to zero. Confirmation enters state 6. |
| 6 · Extra rinse selection | The implemented modulo-one selection evaluates to zero. Confirmation enters state 7. |
| 7 · End of selection | There is no state-specific action. Reset returns the controller to state 0. |

## Simulation sources

| Simulation top | Stimulus |
| --- | --- |
| `circuit_testbench` | Drives the integrated design with a 2 ns clock period, reset, two `SL` pulses, and preset confirmation. Inspect `DBG_STATE`, `ROM_ADDR`, `ROM_DATA_BUS`, and the RAM signals inside `Circuit`. |
| `uc_testbench` | Drives reset, two `SR` pulses, and preset confirmation in `ControlUnit`. Inspect `DBG_STATE` for state transitions and `ROM_ADDR` for the confirmed preset. |
| `tb_rom` | Reads all five ROM addresses and writes an all-ones word to RAM. Inspect `ROM_DATA_BUS` and `RAM_DOUT` in the waveform. |

The VHDL benches provide stimulus for waveform inspection.

## Repository layout

```text
Proiect_PSN_Vivado.xpr                       Vivado project
Proiect_PSN_Vivado.srcs/
  sources_1/new/                             VHDL design sources
  sim_1/new/                                 VHDL testbenches
```
