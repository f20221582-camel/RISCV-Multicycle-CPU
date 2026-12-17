# Computer Architecture & RTL Design Portfolio

> **What:** A microcoded multicycle RV32I CPU in Verilog, built up across a series of Computer Architecture labs (gates, adders, FSMs, 32-bit ALU, register file, control ROM and microsequencer).
>
> **Result:** Runs `add`, `addi`, `lw`, `sw` and `bne`; each lab is checked with its own testbench and VCD waveforms (in `artefacts/`).
>
> **Run:** `./compile.sh` (needs Icarus Verilog), then open the `.vcd` files in GTKWave or VaporView.
>
> **Course:** Computer Architecture, BITS Pilani, Jan to May 2026.

## 📌 Overview
This repository contains a comprehensive series of laboratory assignments focused on digital systems design, hardware description languages, and RISC-V processor architecture. The projects demonstrate a progression from basic gate-level modeling to the structural design and execution of a multicycle bus-based RISC-V CPU. 

## 🛠️ Technologies & Tools
* **Hardware Description Language:** Verilog HDL
* **Low-Level Programming:** RISC-V Assembly
* **Simulation & Debugging:** Icarus Verilog, VaporView (VCD Waveforms)
* **Web Simulators:** RISC-V Web Simulator

---

## 📂 Project Structure & Laboratory Modules

### Lab 1: Verilog Modeling Styles and Hierarchical Design
* Implemented a 1-bit full adder using structural, dataflow, and behavioral modeling.
* Designed a 4-bit ripple-carry adder and extended it to support subtraction using two's complement logic.

### Lab 2: Sequential Verilog Foundations
* Developed positive-edge-triggered D flip-flops with synchronous and asynchronous resets.
* Designed 8-bit registers, shift registers, and up-counters to understand clocked behavior and state updates.
* Implemented a Finite State Machine (FSM) to control a sequential adder/subtractor system.

### Lab 3: RISC-V Assembly & Instruction Architecture
* Wrote non-trivial RISC-V assembly programs involving register-level and immediate arithmetic.
* Manually encoded assembly instructions into 32-bit machine code and decoded machine code back into assembly.
* Reverse-engineered and debugged machine code executing a Fibonacci sequence algorithm.

### Lab 4: Structural Design of a 32-bit ALU
* Designed a structural, timing-aware 32-bit Arithmetic Logic Unit (ALU).
* Implemented addition, subtraction, logical operations, shifting, and signed/unsigned comparison (SLT/SLTU).
* Applied a canonical delay budget across combinational submodules to analyze critical paths and signal propagation.

### Lab 5: Structural Register File & ALU Control
* Constructed a 32-bit register file with discrete registers and a 5-to-32 write enable decoder.
* Developed combinational logic for ALU control signals based on hierarchical RISC-V instruction fields.
* Integrated components to trace and execute single R-Type instructions from instruction fetch to write-back.

### Lab 7: Multicycle RISC-V CPU Design
* Implemented the control circuit and microcoded ROM for a multicycle bus-based RISC-V CPU.
* Designed a microsequencer to determine the next microprogram counter based on datapath inputs.
* Wrote microcode for instruction fetch and execution of various instructions (`add`, `addi`, `lw`, `sw`, `bne`), and verified the multi-cycle CPU via testbenches.
