Optimised Shared ALU – 8-Bit RTL Design and PPA Analysis



Project Overview



This project focuses on the RTL design, functional verification, synthesis, and performance analysis of an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL.



Four ALU design approaches are implemented and compared to understand how architectural decisions affect FPGA resource utilization, timing performance, and estimated power consumption.



The main objective is to investigate hardware resource sharing and operand isolation while evaluating their practical benefits and trade-offs.



Project Objectives



\- Design an 8-bit ALU using Verilog HDL.

\- Implement and compare multiple RTL architectures.

\- Explore arithmetic resource sharing to reduce hardware utilization.

\- Study clock, reset, and enable control.

\- Implement operand isolation to investigate switching activity.

\- Verify functionality using Verilog testbenches.

\- Analyze synthesis, timing, and power reports using Xilinx Vivado.



Design Architectures



1\. Normal ALU



\- Conventional ALU implementation.

\- Separate operation logic selected through control signals.

\- Includes clock, synchronous reset, and enable control.

\- Used as the baseline architecture for comparison.



2\. Optimised Shared ALU



\- Shares arithmetic hardware across multiple arithmetic operations.

\- Uses operand selection and carry-input control.

\- Reduces duplicated arithmetic logic.

\- Evaluates the effect of resource sharing on area and timing.



3\. Clock and Reset Controlled ALU



\- Implements sequential output control using clock and reset.

\- Does not use an explicit enable input.

\- Used to study the effect of different sequential control structures.



4\. Operand Isolation ALU



\- Uses enable-controlled operand isolation.

\- Isolates internal operands and operation control signals when disabled.

\- Investigates the potential reduction in unnecessary switching activity.

\- Evaluates the additional logic overhead introduced by isolation.



FPGA Implementation Details



Parameter| Configuration

HDL| Verilog

Design width| 8-bit

FPGA tool| Xilinx Vivado 2018.3

FPGA family| Zynq-7000

Target device| xc7z020clg484-1

Functional simulation| Vivado XSim / ModelSim



PPA Analysis



The following results were collected from the Vivado reports.



Resource Utilization



Parameter| Normal ALU| Shared ALU| Clock/Reset ALU| Operand Isolation

Slice LUTs| 92| 70| 91| 98

Slice Registers| 8| 8| 8| Not confirmed

Slices| 29| 25| 29| Not confirmed

F7 Muxes| 4| 2| 4| Not confirmed

F8 Muxes| 1| 0| 1| Not confirmed



Power Analysis




Parameter    | Normal ALU |  Shared ALU | Clock/Reset ALU | Operand Isolation
Total Power  |	108 mW	    | 110 mW	     | 111 mW	         | 111 mW
Dynamic Power|	 4 mW	     | 6 mW	       | 6 mW           	| 6 mW
Static Power	| 104 mW	    | 104 mW	     | 104 mW	         |104 mW




Timing Analysis



Parameter	| Normal ALU	|  Shared ALU	 | Clock/Reset ALU	| Operand Isolation
 WNS	     |+0.027 ns 	 |+0.117 ns 	   |+0.095 ns 	      |+0.123 ns
WHS	      |+0.102 ns	  | +0.022 ns	   |+0.114 ns	       |+0.146 ns
WPWS	     |+4.500 ns	  |+4.500 ns	    |+4.500 ns	       |+4.500 ns



Note: Operand-isolation resource counts are not included because they have not yet been confirmed.



Key Results and Observations



Resource Sharing



\- The shared ALU reduced Slice LUT utilization from 92 to 70.

\- This represents approximately a 23.9% reduction in LUT count compared with the normal ALU.

\- Slice utilization reduced from 29 to 25, approximately 13.8%.

\- F7 mux utilization reduced from 4 to 2.



Timing



\- The shared ALU achieved a WNS of +0.117 ns compared with +0.027 ns for the normal ALU.

\- The operand isolation design reported the highest WNS among the four implementations.

\- All reported WNS and WHS values were positive under the applied timing constraints.



Power



\- The normal ALU reported the lowest estimated total and dynamic power.

\- The shared and operand-isolation designs did not demonstrate a reduction in estimated dynamic power in these reports.

\- Static power remained approximately 104 mW across the designs.



Important observation: Reducing logic utilization does not automatically reduce dynamic power. Switching activity, capacitance, operating frequency, and implementation conditions also influence power consumption.



Verification and Analysis Workflow



1\. Develop RTL modules for each ALU architecture.

2\. Create separate testbenches for functional verification.

3\. Simulate the designs and inspect waveform outputs.

4\. Synthesize each architecture using Vivado.

5\. Review FPGA resource utilization reports.

6\. Analyze timing reports, including WNS, WHS, and WPWS.

7\. Review estimated power reports.

8\. Compare the results and document the architectural trade-offs.



Repository Structure



Optimised\_Shared\_Alu/

│

├── rtl/

│   ├── normal\_alu.v

│   ├── shared\_alu.v

│   ├── clock\_reset\_alu.v

│   └── operand\_isolation\_alu.v

│

├── testbench/

│   ├── tb\_normal\_alu.v

│   ├── tb\_shared\_alu.v

│   ├── tb\_clock\_reset\_alu.v

│   └── tb\_operand\_isolation\_alu.v

│

├── waveforms/

│

├── reports/

│   ├── synthesis/

│   ├── timing/

│   └── power/

│

├── docs/

│   ├── architecture\_overview.md

│   ├── design\_methodology.md

│   ├── ppa\_analysis.md

│   ├── verification\_summary.md

│   └── technical\_learnings.md

│

├── README.md

└── .gitignore



Update filenames and folder contents to match the actual repository before publishing.



Technical Learnings



Through this project, I explored:



\- RTL coding and sequential logic design using Verilog.

\- Arithmetic hardware sharing and resource optimization.

\- Clock enable versus gated-clock concepts.

\- Synchronous reset implementation.

\- Operand isolation and switching activity.

\- FPGA synthesis and resource utilization.

\- Setup timing, hold timing, and timing slack.

\- Dynamic power versus static power.

\- Trade-offs between area, timing, and power.

\- The importance of comparing architectures under consistent implementation conditions.



Future Improvements



\- Perform power analysis using realistic switching activity data from SAIF or VCD files.

\- Compare additional RTL architectures under identical constraints.

\- Investigate further area optimization techniques.

\- Improve verification with systematic test coverage.

\- Explore post-implementation timing and power analysis.



Conclusion



This project demonstrates that RTL architecture has a significant influence on FPGA implementation results.



The shared ALU achieved the lowest reported LUT utilization and fewer slices, while the normal ALU produced the lowest estimated power. The operand isolation experiment also highlighted that additional isolation logic does not necessarily result in lower power.



The project provided practical experience in Verilog RTL design, functional verification, FPGA synthesis, timing analysis, power estimation, and hardware optimization.



\---



Tools and Technologies



"Verilog HDL" · "Xilinx Vivado 2018.3" · "ModelSim" · "FPGA" · "RTL Design" · "Synthesis" · "Timing Analysis" · "Power Analysis"



Author: Rajesh Achari



GitHub: https://github.com/rajeshachari-123

