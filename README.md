4-Bit ALU Design and Verification using Verilog HDL

Overview
This project implements a 4-bit combinational Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU performs multiple arithmetic and logical operations and generates standard processor status flags. Functional verification was carried out using a structured Verilog testbench and waveform analysis in ModelSim.

Features
Arithmetic Operations

1.Addition

2.Subtraction (2's complement method)

3.Logical Operations

4.AND

5.OR

6.XOR

Status Flags

Carry Flag (C)

Zero Flag (Z)

Negative Flag (N)

Overflow Flag (V)

Operation Select Encoding
sel	Operation
000	Addition
001	Subtraction
010	AND
011	OR
100	XOR
Design Architecture

The ALU architecture consists of:

4-bit Adder/Subtractor Unit

Logical Operation Blocks (AND, OR, XOR)

Multiplexer controlled by sel

Flag Generation Logic

All operations are computed in parallel, and the final result is selected using a multiplexer based on the control signal.

Verification Strategy

The testbench was designed to:

Apply multiple input test vectors

Validate arithmetic and logical correctness

Verify status flag behavior

Observe timing and transitions using waveform simulation

Simulation was performed in ModelSim, and outputs were verified across different input combinations.

Tools Used

Verilog HDL

ModelSim (Intel FPGA Starter Edition)

Learning Outcomes

RTL combinational logic design

Implementation of arithmetic using 2's complement

Overflow detection logic design

Testbench development

Functional verification using simulation waveforms

Future Improvements (Optional Enhancements)

Parameterized N-bit ALU design

Self-checking automated testbench

Expanded operation set (NOR, NAND, Shift operations)

Synthesis and FPGA implementation

Author

[VINIT KUBADE]

If you found this project useful, feel free to fork or star the repository.
