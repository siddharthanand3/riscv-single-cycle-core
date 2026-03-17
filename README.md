# 32-bit Single-Cycle RISC-V Processor Core (RV32I)

## 📌 Overview
This repository contains a from-scratch RTL implementation of a 32-bit single-cycle RISC-V processor based on the RV32I unprivileged instruction set architecture. It was designed, integrated, and verified using structural and behavioral Verilog.

This project demonstrates foundational computer architecture concepts, including datapath routing, control unit logic, memory interfacing, and hardware simulation.

## ⚙️ Architecture & Datapath
The core follows a classic single-cycle architecture with the following custom-built modules:
* **Program Counter (PC):** Handles instruction fetching and branch target resolution.
* **Instruction & Data Memories:** Separate memory modules (Harvard architecture) for instructions and variables.
* **Register File:** 32x32-bit general-purpose registers with a hardwired `x0`.
* **ALU:** Handles arithmetic (ADD, SUB) and logical (AND, OR) operations with a `Zero` flag for branching.
* **Immediate Generator:** Extracts and sign-extends immediate values for I-Type and S-Type instructions.
* **Control Unit:** Decodes opcodes and `funct3`/`funct7` fields to route data via multiplexers.



## 🛠️ Supported Instructions
The current Control Unit and Datapath support a subset of the RV32I base integer instruction set:
* **R-Type:** `add`, `sub`, `and`, `or`
* **I-Type:** `addi`, `lw` (Load Word)
* **S-Type:** `sw` (Store Word)
* **B-Type:** `beq` (Branch if Equal)

## 📊 Simulation Waveforms
The following GTKWave screenshot demonstrates the successful execution of machine code. It shows the processor fetching instructions, calculating `10 + 20 = 30` (Hex `1E`) in the ALU, saving the result to register `x3`, and subsequently storing that result into Data Memory at address `0`.

![Simulation Waveform Proof](waveform_proof.png)

## 🚀 How to Run the Simulation

**Prerequisites:** You will need [Icarus Verilog](http://iverilog.icarus.com/) and [GTKWave](https://gtkwave.sourceforge.net/) installed.

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/YourUsername/riscv-single-cycle.git](https://github.com/YourUsername/riscv-single-cycle.git)
   cd riscv-single-cycle