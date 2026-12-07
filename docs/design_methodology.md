# Design Methodology

## Objective

The objective is to implement and compare multiple 8-bit ALU RTL architectures, then evaluate their functional behavior and FPGA implementation metrics.

## Development flow

1. Write the RTL for each architecture.
2. Create a corresponding testbench.
3. Simulate the design and inspect the waveform.
4. Synthesize each design for the same target FPGA.
5. Review resource utilization reports.
6. Review timing reports.
7. Review estimated power reports.
8. Record the results under consistent conditions and compare the trade-offs.

## Target platform and tools

* FPGA part: `xc7z020clg484-1` (Zynq-7000)
* FPGA design tool: Xilinx Vivado 2018.3
* Simulation tools used: Vivado XSim and ModelSim/QuestaSim
* RTL language: Verilog HDL

## Sequential design behavior

The baseline ALU uses a positive-edge-triggered sequential process with a synchronous active-high reset and an enable condition. Conceptually:

```verilog
always @(posedge clk) begin
    if (rst)
        alu\\\_out <= 8'b0;
    else if (en)
        alu\\\_out <= alu\\\_comb;
end
```

Because reset is checked inside `always @(posedge clk)`, it is synchronous. Because `en` controls whether the register updates, it is a clock enable, not a generated or gated clock.

## Resource-sharing approach

The shared architecture selects operands and carry input so that arithmetic operations can reuse a common arithmetic datapath. This can reduce duplicated logic, but selection logic and muxing also contribute to implementation cost.

## Operand-isolation approach

The operand-isolation variant gates internal data and opcode signals with the enable condition. The purpose is to limit switching activity in portions of the combinational datapath while disabled. The effectiveness must be judged from activity-aware power analysis, not assumed from the RTL structure alone.

## Fair comparison requirements

For a meaningful comparison, use the same:

* FPGA part and speed grade
* Clock constraints and timing constraints
* Synthesis and implementation settings
* Input stimulus and representative operating workload
* Power-analysis settings and activity assumptions

Where possible, use simulation activity data such as SAIF or VCD for power estimation. Record the activity coverage and report assumptions. If activity data is unavailable, label power values as tool-estimated results and avoid treating small differences as definitive.

## Reproducibility checklist

* \[x] Confirm the final RTL files used for each run.
* \[x ] Confirm all testbenches pass.
* \[x ] Use the same FPGA part for every variant.
* \[x ] Apply equivalent clock and I/O constraints where appropriate.
* \[x ] Save synthesis, timing, and power reports.
* \[x ] Record Vivado version and relevant run settings.
* \[x ] Record whether switching activity came from SAIF/VCD or tool defaults.

