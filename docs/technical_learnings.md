# Technical Learnings

## 1. Resource sharing and area

Sharing arithmetic hardware can reduce duplicated logic. In the recorded results, the shared ALU uses 70 LUTs compared with 92 LUTs for the normal ALU. This is approximately a 23.9% reduction in LUT count.

## 2. Fewer LUTs do not guarantee lower power

The shared ALU has fewer LUTs, but its reported dynamic power is 6 mW compared with 4 mW for the normal ALU. Power depends on switching activity, capacitance, voltage, and frequency, not just logic-cell count.

## 3. Clock enable versus gated clock

A sequential block such as:

```verilog
always @(posedge clk) begin
    if (rst)
        q <= 1'b0;
    else if (en)
        q <= d;
end
```

uses a synchronous reset and a clock-enable condition. It does not create a gated clock. When `en` is low, the register retains its previous value.

## 4. Synchronous reset

A reset tested inside a `posedge clk` process is synchronous. The reset takes effect at the active clock edge, rather than immediately when the reset input changes.

## 5. Operand isolation has implementation overhead

Operand isolation can reduce unnecessary transitions in internal logic when disabled, but the isolation muxes and control logic can add hardware. The current results show 98 LUTs and 6 mW dynamic power for the operand-isolation variant, so a power improvement has not been demonstrated in this experiment.

## 6. Static and dynamic power

Dynamic power is associated with circuit switching and is commonly related to activity factor, capacitance, voltage, and frequency. Static power is the baseline power associated with the device. In the recorded reports, static power is 104 mW and dominates the total estimate.

## 7. Timing reports need context

WNS, WHS, and WPWS describe different timing checks. Positive values in the recorded summaries are useful, but complete timing closure should only be claimed after reviewing all required clocks, path groups, unconstrained paths, and timing constraints.

## 8. Simulation, synthesis, implementation, and power analysis are different stages

- **Simulation:** checks functional behavior for the applied testbench stimulus.
- **Synthesis:** converts RTL into a mapped logic representation and reports resource estimates.
- **Implementation:** places and routes the mapped design on the target device.
- **Timing analysis:** checks whether paths satisfy the applied timing constraints.
- **Power analysis:** estimates power based on the design, device, constraints, and switching activity assumptions.

## Interview discussion points

- Why can resource sharing reduce LUT count?
- What extra muxing can resource sharing introduce?
- Why does lower area not necessarily mean lower dynamic power?
- What is the difference between a clock enable and a gated clock?
- What is the difference between synchronous and asynchronous reset?
- Why is activity data useful for power estimation?
- What does WNS indicate, and why should unconstrained paths be checked?
- Why might operand isolation fail to reduce power in a particular implementation?

## Before publishing

Verify the operation list and opcode mapping against the final RTL, attach the actual reports and waveforms, and update any missing resource or verification results. These notes describe the currently recorded project results and should not replace the original tool reports.
