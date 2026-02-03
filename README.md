# Clock Divider to the Required Frequency
The **clk_divider** module is designed to divide the input clock frequency `clk` to a specified value, determined by instantiation parameters.

Typical applications:
+ Generating slow clock signals (LEDs, FSMs, timers);
+ Frequency reduction for interfaces;
+ Generating enable pulses with a fixed period.

Clone the Repo:
```
git clone https://github.com/pletnevAE/clk_divider_to_freq.git
```

## Architecture
The module implements a synchronous counter that:
+ counts the clock cycles of the input signal `clk`;
+ resets when a specified value is reached;
+ changes the state of the output signal `clk_out`.

This generates an output signal with a specified period.

## Interface
### Parameters:
+ `CLK_FREQUENCY` - `clk` frequency;
+ `REQ_FREQUENCY` - `sclk` required frequency.
### Input Signals:
+ `clk` - Clock Signal;
+ `rst_n` - Asynchronous Active-Low Reset.
### Output Signals:
+ `sclk` - Signal with required frequency.

## Utilization
The project was synthesized for the FPGA 10M50DAF484C6GES on the DE10-Lite board. For `CLK_FREQUENCY = 50000000` and `REQ_FREQUENCY = 100` the following values ​​were obtained:
| FPGA | LUT | FF | Fmax, MHz | Hold Slack, ns | Setup Slack, ns |
|:--:|:--:|:--:|:--:|:--:|:--:|
| 10M50DAF484C6GES | 32 | 19 | 351.12 | 0.331 | 17.152 |

## Simulation
The testbench.sv file checks the `sclk` signal frequency based on a signal sample. The simulation was performed in Modelsim 10.6d. Upon successful testing, the following message will be displayed in the console:
```
Frequency check PASSED!
```