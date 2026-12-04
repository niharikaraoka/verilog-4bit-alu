# 4-Bit Arithmetic Logic Unit (ALU)

## Overview
This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

The ALU performs eight arithmetic and logical operations based on a 3-bit opcode.

## Features
- 4-bit input operands A and B
- 3-bit operation selector
- 4-bit result output
- Carry output for addition
- Combinational logic design

## Supported Operations

| Opcode | Operation |
|:---:|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | Bitwise AND |
| 011 | Bitwise OR |
| 100 | Bitwise XOR |
| 101 | Bitwise NOT A |
| 110 | Logical left shift |
| 111 | Logical right shift |

## Project Structure

```text
verilog-4bit-alu/
├── src/
│   └── alu.v
├── testbench/
│   └── alu_tb.v
├── docs/
│   └── alu_simulation.wcfg
├── verilog_4bit_alu/
│   └── verilog_4bit_alu.xpr
├── .gitignore
└── README.md
```

## Tools Used
- Verilog HDL
- Xilinx Vivado
- Visual Studio Code
- Git and GitHub

## Module Interface

| Signal | Direction | Width | Description |
|---|---|---|---|
| A | Input | 4-bit | First operand |
| B | Input | 4-bit | Second operand |
| opcode | Input | 3-bit | Selects ALU operation |
| result | Output | 4-bit | Operation result |
| carry_out | Output | 1-bit | Carry generated during addition |

## Simulation
1. Open the Vivado project.
2. Verify the design and testbench sources.
3. Set `alu_tb` as the simulation top module.
4. Run Behavioral Simulation.
5. Observe the waveform and console output.

## Verification
- Tested all eight ALU operations.
- Tested addition with A = 5 and B = 3.
- Tested carry generation with A = 15 and B = 1.

## Learning Objectives
- Understand Verilog module design.
- Implement combinational logic using case statements.
- Develop Verilog testbenches.
- Verify RTL designs using behavioral simulation.
- Learn basic Git and GitHub workflows.

## Future Improvements
- Add zero and overflow flags.
- Extend the ALU to 8-bit or 16-bit operations.
- Implement additional arithmetic operations.

## Author
Niharika Rao