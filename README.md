# Basys3-Signed-Calculator
Verilog-based signed 4-bit calculator on the Digilent Basys 3 FPGA with addition, subtraction, multiplication, and seven-segment display.

## Overview

A signed arithmetic calculator implemented in Verilog HDL on the Digilent Basys 3 FPGA development board.

The calculator performs addition, subtraction, and multiplication using signed 4-bit two's complement inputs and displays the result on a seven-segment display.

## Features

- Signed 4-bit input numbers
- Addition
- Subtraction
- Multiplication
- Two's complement arithmetic
- Binary-to-decimal conversion
- Multiplexed seven-segment display

## Hardware

- Digilent Basys 3 FPGA Development Board
- Xilinx Artix-7 FPGA

## Development Tools

- AMD Xilinx Vivado
- Verilog HDL

## What I Learned

- RTL design using Verilog
- Signed binary arithmetic
- Finite State Machines (FSM)
- Binary-to-BCD conversion
- Seven-segment display multiplexing
- FPGA synthesis and implementation
- Hardware debugging

## Project Demonstration

The calculator has been tested on the Basys 3 FPGA board.

Example:

`-8 × -8 = 64`

## Project Status

Working prototype. Improvements and additional testing are ongoing.

## Hardware Controls

The green-marked switches in the image are used to enter the binary values for the two 4-bit signed numbers.

<img width="749" height="615" alt="image" src="https://github.com/user-attachments/assets/89c59983-bcd5-41dd-a6a6-f469954cf1c5" />

### Input Selection

- Use the switches (yelow boxes) to select the binary numbers.
- The green LEDs indicate the binary values selected by the input switches.
- When a switch is turned ON, the corresponding green LED turns ON, representing binary 1.
- When a switch is turned OFF, the corresponding green LED turns OFF, representing binary 0.
- The LEDs provide a visual indication of the 4-bit binary numbers entered using the switches.
- Press the middle push button to confirm/select the number.
- Left (L) Push Button – Addition (+): Press the left push button to perform addition.
- Right (R) Push Button – Subtraction (−): Press the right push button to perform subtraction.
- Up (U) Push Button – Multiplication (×): Press the upper push button to perform multiplication.
- Once an arithmetic operation push button is pressed, the calculator automatically performs the selected operation.
- The calculated result is automatically displayed on the seven-segment display.
- No additional button press is required to display the result.

### Arithmetic Operations
After entering the two numbers, use the push buttons to select the operation:

| Push Button | Operation |
|---|---|
| Left (BTNL) | Addition (+) |
| Right (BTNR) | Subtraction (-) |
| Up (BTNU) | Multiplication (×) |

### Output
The calculation result is displayed on the Basys 3 seven-segment display.

### Example
`-8 × -8 = 64`



<img width="518" height="422" alt="image" src="https://github.com/user-attachments/assets/c83fc688-35c7-4bbf-a2dd-6b6bc0e9518b" />



## Author

FPGA and Digital Design Learner

