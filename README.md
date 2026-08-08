Single-Port RAM using Verilog HDL

Overview

This project implements a Single-Port Random Access Memory (RAM) using Verilog HDL. The RAM supports synchronous write and asynchronous read operations. A testbench is included to verify the functionality through simulation.

Features

- Verilog HDL implementation
- 8-bit data width
- 16 memory locations
- Synchronous write operation
- Asynchronous read operation
- Simple and easy-to-understand design
- Testbench for functional verification

RAM Specifications

Parameter| Value
Memory Type| Single-Port RAM
Data Width| 8 bits
Address Width| 4 bits
Memory Depth| 16 Locations
Write Operation| Synchronous
Read Operation| Asynchronous

Project Structure

RAM-Verilog-Project/
│── ram.v
│── ram_tb.v
│── README.md
│── waveform.png
│── simulation_results.png

Tools Used

- Verilog HDL
- ModelSim / Vivado Simulator
- GitHub

How to Simulate

1. Open ModelSim or Vivado.
2. Create a new project.
3. Add "ram.v" and "ram_tb.v".
4. Compile the files.
5. Run the simulation.
6. View the waveform and verify the output.

Test Cases

- Write "0x55" to address "0"
- Write "0xAA" to address "1"
- Read data from address "0"
- Read data from address "1"

Expected Output

Address 0 = 55
Address 1 = AA

Applications

- FPGA-based memory design
- Embedded systems
- Digital electronics
- Computer architecture
- Educational and academic projects

Future Enhancements

- Dual-Port RAM implementation
- Parameterized memory size
- Memory initialization from a file
- Read/Write enable control
- Error detection and correction

Author

Golla Saileela

License

This project is released under the MIT License and is free to use for learning and educational purposes.
