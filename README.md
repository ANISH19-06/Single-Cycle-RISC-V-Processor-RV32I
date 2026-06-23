# Single-Cycle RISC-V Processor Design (RV32I) Using Verilog HDL

## 📌 Project Overview

This project presents the design and functional verification of a 32-bit Single-Cycle RISC-V processor based on the RV32I instruction architecture using Verilog Hardware Description Language (HDL).

The processor is designed using a modular RTL approach and performs the fundamental stages of instruction execution, including Instruction Fetch (IF), Instruction Decode (ID), Execute (EX), and Write Back (WB) within a single clock cycle.

The design has been simulated and verified using Xilinx Vivado, ensuring correct instruction execution, ALU operation selection, control signal generation, and register write-back functionality.

---

## 🎯 Objectives

- Design a 32-bit RISC-V processor using Verilog HDL.
- Implement a modular single-cycle processor architecture.
- Understand RISC-V instruction decoding and datapath operation.
- Verify processor functionality using RTL simulation.
- Analyze ALU operations and processor control signals.

---

## 🏗️ Processor Architecture

The proposed processor consists of the following modules:

### 1. Program Counter (PC)
- Stores the address of the current instruction.
- Updates the instruction address on every clock cycle.
- Implements asynchronous reset functionality.

### 2. Instruction Memory
- Stores pre-defined RISC-V machine instructions.
- Provides instruction data based on the Program Counter address.
- Uses word-aligned memory access.

### 3. Control Unit
- Decodes the instruction opcode.
- Generates necessary control signals such as:
  - RegWrite
  - ALUSrc
  - ALUOp

### 4. Register File
- Contains 32 general-purpose registers.
- Provides two asynchronous read ports.
- Provides one synchronous write port.
- Maintains x0 as a constant zero register.

### 5. ALU Control Unit
- Decodes funct3 and funct7 fields.
- Generates ALU selection signals for different operations.

### 6. Arithmetic Logic Unit (ALU)
Performs arithmetic and logical operations:

| ALU Operation | Description |
|---------------|-------------|
| ADD | Addition |
| SUB | Subtraction |
| MUL | Multiplication |
| AND | Bitwise AND |
| OR | Bitwise OR |
| XOR | Bitwise XOR |
| NOR | Bitwise NOR |
| NOT | Bitwise NOT |
| SLL | Shift Left Logical |
| SRL | Shift Right Logical |

---

## 🔹 RISC-V Instruction Format

The project focuses on R-type RV32I instruction execution.

R-Type Instruction Format:

```
| funct7 | rs2 | rs1 | funct3 | rd | opcode |
| 7 bits | 5 bits | 5 bits | 3 bits | 5 bits | 7 bits |
```

Example:

```
ADD x3, x1, x2
x3 = x1 + x2
```

---

## ⚙️ Design Flow

1. RISC-V ISA Understanding
2. RTL Design using Verilog HDL
3. Individual Module Verification
4. Top-Level Processor Integration
5. Functional Simulation using Xilinx Vivado
6. Waveform Analysis and Debugging

---

## 🖥️ Simulation and Verification

The processor was verified through RTL simulation in Xilinx Vivado.

The simulation validates:

- Correct Program Counter increment (PC + 4)
- Proper instruction fetch mechanism
- Accurate opcode decoding
- Correct ALU operation selection
- Proper register read/write operations
- Zero flag generation
- Signed overflow detection
- Error-free waveform transitions

---

## 📊 Features

- 32-bit RISC-V processor architecture
- Modular Verilog HDL implementation
- Single-cycle execution model
- R-type instruction support
- Custom ALU extensions (NOR and NOT)
- Zero and Overflow flag generation
- Easy scalability for future enhancements

---

## ⚠️ Current Limitations

- Supports only R-type instruction implementation.
- Does not include Load/Store instructions.
- Branch and jump instructions are not implemented.
- No pipelining architecture.
- Performance is limited by single-cycle critical path delay.

---

## 🚀 Future Enhancements

Future improvements can include:

- Complete RV32I instruction implementation.
- Data memory integration.
- Load and Store instruction support.
- Branch and jump implementation.
- Five-stage pipelined RISC-V architecture.
- FPGA implementation and hardware testing.
- Performance and power optimization.

---

## 🛠️ Tools Used

- Verilog HDL
- Xilinx Vivado
- XSim Simulator
- RTL Design Methodology

---

## 📂 Project Structure

```
RISC-V-Processor/
│
├── ALU.v
├── ALU_Control.v
├── Control_Unit.v
├── Register_File.v
├── Instruction_Memory.v
├── Program_Counter.v
├── Top_Module.v
├── Testbench.v
├── Simulation_Results/
└── README.md
```

---

## 🎓 Learning Outcomes

This project provides practical experience in:

- RISC-V processor architecture
- Digital system design
- Verilog HDL programming
- RTL design and verification
- Processor datapath and control logic
- VLSI design methodology

---

## 👥 Author

**Anish V S**  
Department of Electronics and Communication Engineering  
R.M.K College of Engineering and Technology, Thiruvallur, India

---

## 📜 License

This project is developed for educational and research purposes.

---

⭐ If you found this project useful, consider giving it a star on GitHub!
