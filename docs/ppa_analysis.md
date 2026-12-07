# PPA Analysis

PPA means Power, Performance, and Area. This document records the currently available implementation results for the four ALU variants.

## Target device

`xc7z020clg484-1` (Zynq-7000)

## Reported results

| Metric | Normal ALU | Shared ALU | Clock-and-reset ALU | Operand-isolation ALU |
|---|---:|---:|---:|---:|
| Total on-chip power | 108 mW | 110 mW | 111 mW | 111 mW |
| Dynamic power | 4 mW | 6 mW | 6 mW | 6 mW |
| Device static power | 104 mW | 104 mW | 104 mW | 104 mW |
| Slice LUTs | 92 | 70 | 91 | 98 |
| Slice registers | 8 | 8 | 8 | Not confirmed |
| Slices | 29 | 25 | 29 | Not confirmed |
| F7 muxes | 4 | 2 | 4 | Not confirmed |
| F8 muxes | 1 | 0 | 1 | Not confirmed |
| WNS | +0.027 ns | +0.117 ns | +0.095 ns | +0.123 ns |
| WHS | +0.102 ns | +0.022 ns | +0.114 ns | +0.146 ns |
| WPWS | +4.500 ns | +4.500 ns | +4.500 ns | +4.500 ns |

*Operand-isolation slice, register, and mux counts were not available in the recorded results and are intentionally left unreported.*

## Area observations

The shared ALU uses 70 LUTs compared with 92 LUTs in the normal ALU. This is a reduction of approximately 23.9% in LUT count. The reported slice count decreases from 29 to 25, approximately 13.8%.

These results are consistent with the goal of reducing duplicated arithmetic hardware through resource sharing.

## Timing observations

All four reported WNS values are positive. The shared ALU has a reported WNS of +0.117 ns, while the operand-isolation variant has +0.123 ns. WHS and WPWS are also listed above for completeness.

Positive slack for the reported checks is encouraging, but it does not by itself prove that every timing requirement is satisfied. Confirm the complete timing summary, clock constraints, unconstrained paths, and relevant path groups before claiming full timing closure.

## Power observations

The normal ALU has a reported dynamic power of 4 mW. The other three variants each have a reported dynamic power of 6 mW. Device static power is reported as 104 mW for all four variants.

The shared architecture reduces LUT usage, but its reported dynamic power is not lower than the baseline. The operand-isolation experiment also does not show a reduction in the current estimated dynamic power and uses more LUTs than the baseline.

Dynamic power is influenced by switching activity, capacitance, voltage, and frequency. Fewer LUTs do not necessarily mean lower dynamic power. Static power is a device-level component and forms most of the reported total in these results.

## Current interpretation

- **Best reported LUT usage:** Shared ALU (70 LUTs).
- **Best reported slice usage among variants with confirmed data:** Shared ALU (25 slices).
- **Lowest reported dynamic and total power:** Normal ALU (4 mW dynamic; 108 mW total).
- **Operand isolation:** No power reduction is demonstrated by the current report; additional activity-aware analysis is needed.

## Important comparison limitations

The values above are the results supplied for this project. Before using them as a formal benchmark, verify that each run used equivalent constraints, implementation settings, workloads, and power-analysis assumptions. Confirm whether SAIF/VCD switching activity was supplied and whether activity coverage was comparable. Do not claim that a small power difference is caused by an RTL change unless the analysis conditions support that conclusion.

## Further measurements to record

- LUTs, flip-flops, slices, muxes, and other relevant resources for every variant
- Maximum frequency or critical-path delay under the same constraints
- Complete setup and hold timing summaries
- Dynamic, static, and total power
- Switching activity source and coverage
- Vivado run identifiers and report dates
