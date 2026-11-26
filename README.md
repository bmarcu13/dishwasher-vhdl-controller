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

`Memory` is an alternate ROM/RAM wrapper outside the `Circuit` hierarchy. It maps a ROM output to its own `ROM_DATA_BUS` input and has two drivers on `RAM_DIN`.

## State and timing behavior

Asserting `RST` sends `ControlUnit` to state 0. The process runs on events on `RST`, `PAUSE`, `SL`, `SR`, and `OK`. It has no clock-edge condition and does not read `PAUSE`. The selections use wrapping indices, and the controller has no elapsed-time counters.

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

Preset confirmation schedules `ROM_ADDR` after 2 ns and the current `ROM_DATA_BUS` value on `RAM_DIN` after 5 ns. The code assigns `RAM_WE` high immediately and low after 10 ns. Since the ROM reads on a clock edge and the right-hand side of the `RAM_DIN` assignment is evaluated at confirmation, the value scheduled for `RAM_DIN` can be from the previous address. Manual confirmations advance the state without writing parameters to RAM.

## Simulation sources

| Simulation top | Stimulus |
| --- | --- |
| `circuit_testbench` | Drives the integrated design with a 2 ns clock period, reset, two `SL` pulses, and preset confirmation. Inspect `DBG_STATE`, `ROM_ADDR`, `ROM_DATA_BUS`, and the RAM signals inside `Circuit`. |
| `uc_testbench` | Exercises the control unit with reset, two `SR` pulses, and preset confirmation. Its clock generator is commented out and its memory data inputs are undriven. |
| `tb_rom` | Attempts to exercise ROM reads and a RAM write. Its ROM instance maps a nonexistent `RST` port, and its RAM component declaration omits the RAM entity's `RST` input. The ROM port mismatch blocks this bench. |

The VHDL benches provide stimulus for waveform inspection and contain no assertions.

## Repository layout

```text
Proiect_PSN_Vivado.xpr                       Vivado project
Proiect_PSN_Vivado.srcs/
  sources_1/new/                             VHDL design sources
  sim_1/new/                                 VHDL testbenches
```
