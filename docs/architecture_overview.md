# Architecture Overview

## Project: Optimised Shared ALU

This project studies different RTL architectures for an 8-bit Arithmetic Logic Unit (ALU). The designs are compared using functional simulation, FPGA synthesis, timing analysis, and estimated power analysis.

## Architecture variants

### 1. Normal ALU

The baseline design implements the ALU operations using the original datapath structure. The sequential interface includes `clk`, `rst`, and `en`.

- `clk`: positive-edge-triggered clock
- `rst`: synchronous active-high reset
- `en`: clock-enable condition for updating the registered output

The enable condition in the sequential process holds the previous output when `en` is low. This is a clock-enable implementation; it should not be described as a gated-clock design.

### 2. Shared ALU

The shared architecture reuses arithmetic hardware for operations such as addition, subtraction, increment, and decrement by selecting suitable operands and carry input. The intention is to reduce duplicated arithmetic logic.

The synthesis results show fewer LUTs and slices than the baseline design. The measured power estimate, however, was slightly higher, illustrating that resource reduction does not automatically guarantee lower dynamic power.

### 3. Clock-and-reset ALU

This variant uses a clock and reset interface without the explicit `en` input used by the baseline. Its output register therefore follows the update behavior implemented in its RTL on each active clock edge, except during reset.

The exact operation mapping and detailed datapath should be documented from the final RTL source before publication.

### 4. Operand-isolation ALU

This variant introduces internal isolated operand and opcode signals:

```verilog
assign a_iso  = en ? a       : 8'b0;
assign b_iso  = en ? b       : 8'b0;
assign op_iso = en ? op_code : 4'b0;
```

When `en` is low, these internal signals are driven to zero. This experiment investigates whether reducing unnecessary internal switching can improve power behavior. In the current reported results, the LUT count increased and the estimated dynamic power did not decrease.

## Architecture comparison summary

| Variant | Main design idea |
|---|---|
| Normal ALU | Baseline ALU with clock, synchronous reset, and enable |
| Shared ALU | Reuse arithmetic hardware to reduce duplicated logic |
| Clock-and-reset ALU | Clocked ALU with reset and no explicit enable input |
| Operand-isolation ALU | Force internal operands and opcode to zero when disabled |

## Design details to add after final RTL review

- Exact list of supported operations and opcode mapping
- Datapath/block diagrams
- Arithmetic carry/borrow behavior
- Signed versus unsigned operation behavior
- Reset and enable timing details
- Any differences between the simulation and synthesis source versions
