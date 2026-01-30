# RV32I CPU (SystemVerilog)

---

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
- `tb/`：模块级 testbench（如 `alu_tb.sv`）
- `CPU_FINAL_VERSION/`：Vivado 工程（含 FPGA 顶层、SRAM IP、约束与仿真脚本）

### 支持指令（RV32I 子集）
覆盖 RV32I 常用指令类型（以 RTL 实现为准）：
- R-type / I-type ALU
- Load/Store（SB/SH/SW、LB/LH/LW 等）
- Branch（BEQ/BNE/BLT/BGE/BLTU/BGEU）
- Jump（JAL/JALR）
- U-type（LUI/AUIPC）
