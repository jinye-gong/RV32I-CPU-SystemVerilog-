# RV32I CPU (SystemVerilog)

## English Description

### Overview
This repository contains a **SystemVerilog** implementation of a **32-bit RISC-V RV32I CPU**, including a datapath and an FSM-based controller. The design integrates an SRAM interface with **byte-enable** and **ready/latency behavior**, and is verified via simulation and (optionally) FPGA deployment.

### Repository Structure
- `rtl/`: CPU and system RTL
  - `processor_dp.sv`: datapath
  - `processor_controller.sv`: controller (FSM)
  - `alu.sv` / `rf.sv` / `imm_gen.sv` / `programcounter.sv`
  - `memory_controller.sv` / `sram_memory.sv`
  - `processor_top.sv` / `processorandmemory.sv` / `completesystem.sv`
  - `processormemory_tb.sv` / `memory_tb.sv`: system-level testbenches (depending on project setup)
- `tb/`: module-level testbenches
- `CPU_FINAL_VERSION/`: Vivado project (FPGA top, SRAM IP, constraints, simulation scripts)

### Supported Instructions (RV32I Subset)
Implements common RV32I instruction types (refer to RTL for exact coverage):
- R-type / I-type ALU ops
- Loads/Stores (SB/SH/SW, LB/LH/LW, etc.)
- Branches (BEQ/BNE/BLT/BGE/BLTU/BGEU)
- Jumps (JAL/JALR)
- U-type (LUI/AUIPC)

## 中文介绍

### 项目简介
本项目实现了一个基于 **SystemVerilog** 的 **RISC-V RV32I 32 位 CPU**，包含 datapath（数据通路）与 controller（控制器 FSM），并集成支持 byte-enable 与 ready/latency 行为的 SRAM，用于仿真与（可选）FPGA 上板验证。

### 目录结构
- `rtl/`：CPU 与系统 RTL
  - `processor_dp.sv`：datapath
  - `processor_controller.sv`：controller（FSM）
  - `alu.sv` / `rf.sv` / `imm_gen.sv` / `programcounter.sv`
  - `memory_controller.sv` / `sram_memory.sv`
  - `processor_top.sv` / `processorandmemory.sv` / `completesystem.sv`
  - `processormemory_tb.sv` / `memory_tb.sv`：系统级 testbench（如工程设置）
- `tb/`：模块级 testbench
- `CPU_FINAL_VERSION/`：Vivado 工程（含 FPGA 顶层、SRAM IP、约束与仿真脚本）

### 支持指令（RV32I 子集）
覆盖 RV32I 常用指令类型（以 RTL 实现为准）：
- R-type / I-type ALU
- Load/Store（SB/SH/SW、LB/LH/LW 等）
- Branch（BEQ/BNE/BLT/BGE/BLTU/BGEU）
- Jump（JAL/JALR）
- U-type（LUI/AUIPC）
