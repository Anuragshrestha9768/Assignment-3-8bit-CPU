# FPGA CPU Instruction Set 

## Overview

This document describes the complete 8-bit instruction set architecture for the 3_class CPU design. The CPU implements a simple 8-bit processor with 8 general-purpose registers, an ALU, and a 3-stage instruction execution pipeline.

## Architecture Summary

- **Data Width**: 8-bit
- **Register File**: 8 registers (R0-R7)
- **Instruction Memory**: 256 bytes
- **ALU Operations**: ADD, AND, OR, XOR, NOT, INC, DEC
- **Instruction Classes**: Register-to-Register Move, Immediate Load, ALU Operations
- **Execution States**: DECODE, FETCH_IMM, EXECUTE

---

## 1. Instruction Encoding

The CPU uses a 2-bit opcode field in the most significant bits:

| Bits | Field | Description |
|------|-------|-------------|
| [7:6] | Opcode | Instruction class (00, 01, 10, 11) |
| [5:3] | Register Selector | Destination register or operand register |
| [2:0] | Source/ALU Op | Source register or ALU operation code |

---

## 2. Register File

The CPU has 8 registers accessible at addresses [2:0]:

| Register | Address | Description |
|----------|---------|-------------|
| R0 (ACC) | 3'b000 | Accumulator - Primary working register |
| R1 | 3'b001 | General Purpose Register 1 |
| R2 | 3'b010 | General Purpose Register 2 |
| R3 | 3'b011 | General Purpose Register 3 |
| R4 | 3'b100 | General Purpose Register 4 |
| R5 | 3'b101 | General Purpose Register 5 |
| R6 (G) | 3'b110 | **Hard-wired constant = 8'd1** (Read-only) |
| R7 (H) | 3'b111 | **Hard-wired constant = 8'd0** (Read-only) |

**Note**: R6 and R7 are hard-wired constants and cannot be modified by write operations.

---

## 3. Instruction Set

### 3.1 Opcode `00` — Register-to-Register Move

**Format**: `00 DDD SSS`

**Operation**: `MOV Rd ← Rs` (Copy value from source to destination)

**Execution**: 1 cycle

| Instruction | Hex | Binary | Meaning |
|-------------|-----|--------|---------|
| MOV R0 ← R0 | 0x00 | 00000000 | Copy R0 to R0 (NOP) |
| MOV R0 ← R1 | 0x01 | 00000001 | Copy R1 to ACC |
| MOV R0 ← R2 | 0x02 | 00000010 | Copy R2 to ACC |
| MOV R0 ← R3 | 0x03 | 00000011 | Copy R3 to ACC |
| MOV R0 ← R4 | 0x04 | 00000100 | Copy R4 to ACC |
| MOV R0 ← R5 | 0x05 | 00000101 | Copy R5 to ACC |
| MOV R0 ← R6 | 0x06 | 00000110 | Copy 1 to ACC |
| MOV R0 ← R7 | 0x07 | 00000111 | Copy 0 to ACC |
| MOV R1 ← R0 | 0x08 | 00001000 | Copy ACC to R1 |
| MOV R1 ← R1 | 0x09 | 00001001 | Copy R1 to R1 |
| MOV R1 ← R2 | 0x0A | 00001010 | Copy R2 to R1 |
| MOV R1 ← R3 | 0x0B | 00001011 | Copy R3 to R1 |
| MOV R1 ← R4 | 0x0C | 00001100 | Copy R4 to R1 |
| MOV R1 ← R5 | 0x0D | 00001101 | Copy R5 to R1 |
| MOV R1 ← R6 | 0x0E | 00001110 | Copy 1 to R1 |
| MOV R1 ← R7 | 0x0F | 00001111 | Copy 0 to R1 |
| MOV R2 ← R0 | 0x10 | 00010000 | Copy ACC to R2 |
| MOV R2 ← R1 | 0x11 | 00010001 | Copy R1 to R2 |
| MOV R2 ← R2 | 0x12 | 00010010 | Copy R2 to R2 |
| MOV R2 ← R3 | 0x13 | 00010011 | Copy R3 to R2 |
| MOV R2 ← R4 | 0x14 | 00010100 | Copy R4 to R2 |
| MOV R2 ← R5 | 0x15 | 00010101 | Copy R5 to R2 |
| MOV R2 ← R6 | 0x16 | 00010110 | Copy 1 to R2 |
| MOV R2 ← R7 | 0x17 | 00010111 | Copy 0 to R2 |
| MOV R3 ← R0 | 0x18 | 00011000 | Copy ACC to R3 |
| MOV R3 ← R1 | 0x19 | 00011001 | Copy R1 to R3 |
| MOV R3 ← R2 | 0x1A | 00011010 | Copy R2 to R3 |
| MOV R3 ← R3 | 0x1B | 00011011 | Copy R3 to R3 |
| MOV R3 ← R4 | 0x1C | 00011100 | Copy R4 to R3 |
| MOV R3 ← R5 | 0x1D | 00011101 | Copy R5 to R3 |
| MOV R3 ← R6 | 0x1E | 00011110 | Copy 1 to R3 |
| MOV R3 ← R7 | 0x1F | 00011111 | Copy 0 to R3 |
| MOV R4 ← R0 | 0x20 | 00100000 | Copy ACC to R4 |
| MOV R4 ← R1 | 0x21 | 00100001 | Copy R1 to R4 |
| MOV R4 ← R2 | 0x22 | 00100010 | Copy R2 to R4 |
| MOV R4 ← R3 | 0x23 | 00100011 | Copy R3 to R4 |
| MOV R4 ← R4 | 0x24 | 00100100 | Copy R4 to R4 |
| MOV R4 ← R5 | 0x25 | 00100101 | Copy R5 to R4 |
| MOV R4 ← R6 | 0x26 | 00100110 | Copy 1 to R4 |
| MOV R4 ← R7 | 0x27 | 00100111 | Copy 0 to R4 |
| MOV R5 ← R0 | 0x28 | 00101000 | Copy ACC to R5 |
| MOV R5 ← R1 | 0x29 | 00101001 | Copy R1 to R5 |
| MOV R5 ← R2 | 0x2A | 00101010 | Copy R2 to R5 |
| MOV R5 ← R3 | 0x2B | 00101011 | Copy R3 to R5 |
| MOV R5 ← R4 | 0x2C | 00101100 | Copy R4 to R5 |
| MOV R5 ← R5 | 0x2D | 00101101 | Copy R5 to R5 |
| MOV R5 ← R6 | 0x2E | 00101110 | Copy 1 to R5 |
| MOV R5 ← R7 | 0x2F | 00101111 | Copy 0 to R5 |
| MOV R6 ← R0 | 0x30 | 00110000 | Copy ACC to R6 (ignored - R6 is constant 1) |
| MOV R6 ← R1 | 0x31 | 00110001 | Copy R1 to R6 (ignored) |
| MOV R6 ← R2 | 0x32 | 00110010 | Copy R2 to R6 (ignored) |
| MOV R6 ← R3 | 0x33 | 00110011 | Copy R3 to R6 (ignored) |
| MOV R6 ← R4 | 0x34 | 00110100 | Copy R4 to R6 (ignored) |
| MOV R6 ← R5 | 0x35 | 00110101 | Copy R5 to R6 (ignored) |
| MOV R6 ← R6 | 0x36 | 00110110 | Copy R6 to R6 |
| MOV R6 ← R7 | 0x37 | 00110111 | Copy R7 to R6 (ignored) |
| MOV R7 ← R0 | 0x38 | 00111000 | Copy ACC to R7 (ignored - R7 is constant 0) |
| MOV R7 ← R1 | 0x39 | 00111001 | Copy R1 to R7 (ignored) |
| MOV R7 ← R2 | 0x3A | 00111010 | Copy R2 to R7 (ignored) |
| MOV R7 ← R3 | 0x3B | 00111011 | Copy R3 to R7 (ignored) |
| MOV R7 ← R4 | 0x3C | 00111100 | Copy R4 to R7 (ignored) |
| MOV R7 ← R5 | 0x3D | 00111101 | Copy R5 to R7 (ignored) |
| MOV R7 ← R6 | 0x3E | 00111110 | Copy R6 to R7 (ignored) |
| MOV R7 ← R7 | 0x3F | 00111111 | Copy R7 to R7 |

---

### 3.2 Opcode `01` — Immediate Load

**Format**: `01 DDD XXX` followed by 8-bit immediate value

**Operation**: `MOV Rd ← IMM` (Load immediate value into destination register)

**Execution**: 2 cycles (Decode + Fetch IMM, Execute)

| Instruction | Hex | Binary | Meaning |
|-------------|-----|--------|---------|
| MOV R0 ← IMM | 0x40 | 01000*** | Load immediate into ACC |
| MOV R1 ← IMM | 0x48 | 01001*** | Load immediate into R1 |
| MOV R2 ← IMM | 0x50 | 01010*** | Load immediate into R2 |
| MOV R3 ← IMM | 0x58 | 01011*** | Load immediate into R3 |
| MOV R4 ← IMM | 0x60 | 01100*** | Load immediate into R4 |
| MOV R5 ← IMM | 0x68 | 01101*** | Load immediate into R5 |
| MOV R6 ← IMM | 0x70 | 01110*** | Load immediate into R6 (ignored - R6 is constant 1) |
| MOV R7 ← IMM | 0x78 | 01111*** | Load immediate into R7 (ignored - R7 is constant 0) |

**Example**:
```
Address 0x00: 0x40  (MOV R0 ← IMM)
Address 0x01: 0x0A  (IMM = 10)
Result: ACC = 10
```

---

### 3.3 Opcode `10` — ALU Operations

**Format**: `10 RRR OOO`

**Operation**: Perform ALU operation and store result in Accumulator (R0)

**Execution**: 1 cycle

#### ALU Operation Codes

| Code | Operation | Description | Syntax |
|------|-----------|-------------|--------|
| 001 | ADD | Add | `ACC ← ACC + Reg` |
| 010 | INC | Increment by 1 | `ACC ← ACC + 1` |
| 011 | DEC | Decrement by 1 | `ACC ← ACC - 1` |
| 100 | XOR | Bitwise XOR | `ACC ← ACC ^ Reg` |
| 101 | AND | Bitwise AND | `ACC ← ACC & Reg` |
| 110 | OR | Bitwise OR | `ACC ← ACC \| Reg` |
| 111 | NOT | Bitwise NOT | `ACC ← ~ACC` |
| 000 | NULL | Reserved | No operation |

#### 3.3.1 ADD Operations

| Instruction | Hex | Binary | Meaning |
|-------------|-----|--------|---------|
| ADD R0 | 0x81 | 10000001 | ACC ← ACC + R0 |
| ADD R1 | 0x89 | 10001001 | ACC ← ACC + R1 |
| ADD R2 | 0x91 | 10010001 | ACC ← ACC + R2 |
| ADD R3 | 0x99 | 10011001 | ACC ← ACC + R3 |
| ADD R4 | 0xA1 | 10100001 | ACC ← ACC + R4 |
| ADD R5 | 0xA9 | 10101001 | ACC ← ACC + R5 |
| ADD R6 | 0xB1 | 10110001 | ACC ← ACC + 1 (using R6 constant) |
| ADD R7 | 0xB9 | 10111001 | ACC ← ACC + 0 (using R7 constant) |

#### 3.3.2 INC Operations

| Instruction | Hex | Binary | Meaning |
|-------------|-----|--------|---------|
| INC | 0x82 | 10000010 | ACC ← ACC + 1 |
| INC | 0x8A | 10001010 | ACC ← ACC + 1 |
| INC | 0x92 | 10010010 | ACC ← ACC + 1 |
| INC | 0x9A | 10011010 | ACC ← ACC + 1 |
| INC | 0xA2 | 10100010 | ACC ← ACC + 1 |
| INC | 0xAA | 10101010 | ACC ← ACC + 1 |
| INC | 0xB2 | 10110010 | ACC ← ACC + 1 |
| INC | 0xBA | 10111010 | ACC ← ACC + 1 |

#### 3.3.3 DEC Operations

| Instruction | Hex | Binary | Meaning |
|-------------|-----|--------|---------|
| DEC | 0x83 | 10000011 | ACC ← ACC - 1 |
| DEC | 0x8B | 10001011 | ACC ← ACC - 1 |
| DEC | 0x93 | 10010011 | ACC ← ACC - 1 |
| DEC | 0x9B | 10011011 | ACC ← ACC - 1 |
| DEC | 0xA3 | 10100011 | ACC ← ACC - 1 |
| DEC | 0xAB | 10101011 | ACC ← ACC - 1 |
| DEC | 0xB3 | 10110011 | ACC ← ACC - 1 |
| DEC | 0xBB | 10111011 | ACC ← ACC - 1 |

#### 3.3.4 XOR Operations

| Instruction | Hex | Binary | Meaning |
|-------------|-----|--------|---------|
| XOR R0 | 0x84 | 10000100 | ACC ← ACC ^ R0 |
| XOR R1 | 0x8C | 10001100 | ACC ← ACC ^ R1 |
| XOR R2 | 0x94 | 10010100 | ACC ← ACC ^ R2 |
| XOR R3 | 0x9C | 10011100 | ACC ← ACC ^ R3 |
| XOR R4 | 0xA4 | 10100100 | ACC ← ACC ^ R4 |
| XOR R5 | 0xAC | 10101100 | ACC ← ACC ^ R5 |
| XOR R6 | 0xB4 | 10110100 | ACC ← ACC ^ 1 (using R6 constant) |
| XOR R7 | 0xBC | 10111100 | ACC ← ACC ^ 0 = ACC (using R7 constant) |

#### 3.3.5 AND Operations

| Instruction | Hex | Binary | Meaning |
|-------------|-----|--------|---------|
| AND R0 | 0x85 | 10000101 | ACC ← ACC & R0 |
| AND R1 | 0x8D | 10001101 | ACC ← ACC & R1 |
| AND R2 | 0x95 | 10010101 | ACC ← ACC & R2 |
| AND R3 | 0x9D | 10011101 | ACC ← ACC & R3 |
| AND R4 | 0xA5 | 10100101 | ACC ← ACC & R4 |
| AND R5 | 0xAD | 10101101 | ACC ← ACC & R5 |
| AND R6 | 0xB5 | 10110101 | ACC ← ACC & 1 (using R6 constant) |
| AND R7 | 0xBD | 10111101 | ACC ← ACC & 0 = 0 (using R7 constant) |

#### 3.3.6 OR Operations

| Instruction | Hex | Binary | Meaning |
|-------------|-----|--------|---------|
| OR R0 | 0x86 | 10000110 | ACC ← ACC \| R0 |
| OR R1 | 0x8E | 10001110 | ACC ← ACC \| R1 |
| OR R2 | 0x96 | 10010110 | ACC ← ACC \| R2 |
| OR R3 | 0x9E | 10011110 | ACC ← ACC \| R3 |
| OR R4 | 0xA6 | 10100110 | ACC ← ACC \| R4 |
| OR R5 | 0xAE | 10101110 | ACC ← ACC \| R5 |
| OR R6 | 0xB6 | 10110110 | ACC ← ACC \| 1 (using R6 constant) |
| OR R7 | 0xBE | 10111110 | ACC ← ACC \| 0 = ACC (using R7 constant) |

#### 3.3.7 NOT Operations

| Instruction | Hex | Binary | Meaning |
|-------------|-----|--------|---------|
| NOT | 0x87 | 10000111 | ACC ← ~ACC |
| NOT | 0x8F | 10001111 | ACC ← ~ACC |
| NOT | 0x97 | 10010111 | ACC ← ~ACC |
| NOT | 0x9F | 10011111 | ACC ← ~ACC |
| NOT | 0xA7 | 10100111 | ACC ← ~ACC |
| NOT | 0xAF | 10101111 | ACC ← ~ACC |
| NOT | 0xB7 | 10110111 | ACC ← ~ACC |
| NOT | 0xBF | 10111111 | ACC ← ~ACC |

---

### 3.4 Opcode `11` — Reserved

**Format**: `11 XXX XXX`

**Operation**: NULL (Reserved for future expansion)

| Range | Hex Range | Meaning |
|-------|-----------|---------|
| Reserved | 0xC0 - 0xFF | **NULL** - Reserved for future use |

---

## 4. CPU Module Descriptions

### 4.1 Module: `imem`
**Purpose**: Instruction memory (256 bytes)
**Inputs**:
- `addr [7:0]`: Memory address
**Outputs**:
- `data [7:0]`: Instruction data at address

### 4.2 Module: `control`
**Purpose**: Control unit - decodes instructions and generates control signals
**Inputs**:
- `clk`: Clock signal
- `code [7:0]`: Instruction to decode
**Outputs**:
- `imm [7:0]`: Immediate value
- `regsel1 [2:0]`: First register select (direct to ALU operand 2)
- `regsel2 [2:0]`: Second register select (through mux to ALU operand 1)
- `writereg [2:0]`: Destination register for write-back
- `writeenable`: Write enable signal
- `aluop [2:0]`: ALU operation selector
- `compmux`: 2's complement mux control
- `immux`: Immediate mux control
- `pcen`: Program counter enable

### 4.3 Module: `refile`
**Purpose**: Register file with hard-wired constants
**Inputs**:
- `clk`: Clock signal
- `readreg1 [2:0]`: First read register address
- `readreg2 [2:0]`: Second read register address
- `writereg [2:0]`: Write register address
- `writedata [7:0]`: Data to write
- `writeenable`: Write enable
**Outputs**:
- `regout1 [7:0]`: Data from readreg1
- `regout2 [7:0]`: Data from readreg2

### 4.4 Module: `eight_bit_alu`
**Purpose**: 8-bit ALU with carry output
**Inputs**:
- `a [7:0]`: Operand 1
- `b [7:0]`: Operand 2
- `sel [2:0]`: Operation selector
**Outputs**:
- `o [7:0]`: Result
- `c`: Carry flag

### 4.5 Module: `pc_adder`
**Purpose**: Increment program counter by 1
**Inputs**:
- `pc_in [7:0]`: Current PC
**Outputs**:
- `pc_out [7:0]`: PC + 1

### 4.6 Module: `compi`
**Purpose**: 2's complement converter
**Inputs**:
- `a [7:0]`: Input value
**Outputs**:
- `b [7:0]`: 2's complement of input

### 4.7 Module: `compmux`
**Purpose**: Select between original and 2's complement
**Inputs**:
- `a [7:0]`: 2's complement value
- `b [7:0]`: Original value
- `compmux`: Select signal
**Outputs**:
- `result [7:0]`: Selected value

### 4.8 Module: `immux`
**Purpose**: Select between immediate value and register
**Inputs**:
- `imm [7:0]`: Immediate value
- `regout1 [7:0]`: Register value
- `immux`: Select signal
**Outputs**:
- `alu_a [7:0]`: Selected ALU operand

---

## 5. Execution States

The CPU uses a 3-state execution cycle:

| State | Name | Duration | Description |
|-------|------|----------|-------------|
| S_DECODE | Decode | 1 cycle | Decode instruction, set control signals |
| S_FETCH_IMM | Fetch Immediate | 1 cycle | Fetch immediate value (only for Opcode 01) |
| S_EXECUTE | Execute | 1 cycle | Execute instruction, write result |

**Note**: The Program Counter (PC) is held during the S_EXECUTE state to allow stable write-back to the register file.

---

## 6. Control Signals

| Signal | Width | Description |
|--------|-------|-------------|
| `imm` | [7:0] | 8-bit immediate value |
| `regsel1` | [2:0] | Address of first read register → Direct ALU OPERAND2 |
| `regsel2` | [2:0] | Address of second read register → Through mux to ALU OPERAND1 |
| `writereg` | [2:0] | Destination register for write-back |
| `writeenable` | 1-bit | Write enable (active during S_EXECUTE) |
| `aluop` | [2:0] | ALU operation selector |
| `compmux` | 1-bit | 2's complement mux control |
| `immux` | 1-bit | Immediate mux control |
| `pcen` | 1-bit | Program Counter enable (inactive during S_EXECUTE) |

---

## 7. Hard-Wired Constants

The register file includes two special registers:

| Register | Value | Purpose |
|----------|-------|---------|
| R6 (G) | 0x01 | Constant 1 - Used for INC, ADD 1, OR 1, etc. |
| R7 (H) | 0x00 | Constant 0 - Used for pass-through, DEC, NOT, etc. |

These registers are **read-only** and ignore write attempts.

---

## 8. ALU Operations Reference

### 8.1 Binary Operations

| Operation | Implementation | Carry Flag |
|-----------|----------------|------------|
| ADD | Standard 8-bit addition | Yes (if overflow) |
| AND | Bitwise AND | No |
| OR | Bitwise OR | No |
| XOR | Bitwise XOR | No |

### 8.2 Unary Operations

| Operation | Implementation | Description |
|-----------|----------------|-------------|
| INC | Uses R6 (constant 1) | Increment by 1 |
| DEC | Uses 2's complement of R6 | Decrement by 1 |
| NOT | Bitwise NOT | 1's complement |

---

## 9. Example Programs

### Example 1: Add Two Values
```
Address 0x00: 0x48  (MOV R1 ← IMM)
Address 0x01: 0x05  (IMM = 5)
Address 0x02: 0x50  (MOV R2 ← IMM)
Address 0x03: 0x03  (IMM = 3)
Address 0x04: 0x01  (MOV R0 ← R1)  ; ACC = 5
Address 0x05: 0x91  (ADD R2)       ; ACC = 5 + 3 = 8
```

### Example 2: Increment Accumulator
```
Address 0x00: 0x40  (MOV R0 ← IMM)
Address 0x01: 0x10  (IMM = 16)
Address 0x02: 0x82  (INC)          ; ACC = 17
Address 0x03: 0x92  (INC)          ; ACC = 18
```

### Example 3: Bitwise Operations
```
Address 0x00: 0x40  (MOV R0 ← IMM)
Address 0x01: 0xFF  (IMM = 255)
Address 0x02: 0x87  (NOT)          ; ACC = 0
Address 0x03: 0x50  (MOV R2 ← IMM)
Address 0x04: 0x0F  (IMM = 15)
Address 0x05: 0x85  (AND R0)       ; ACC = 0 & 15 = 0
```

### Example 4: Complete Test Program
The provided `imem.v` includes a comprehensive test program:
```
0x00: 0x40  ; MOV R0 ← 0x0A (ACC = 10)
0x01: 0x0A
0x02: 0x48  ; MOV R1 ← 0x05 (R1 = 5)
0x03: 0x05
0x04: 0x11  ; MOV R2 ← R1   (R2 = 5)
0x05: 0x89  ; ADD R1        (ACC = 15)
0x06: 0x92  ; INC           (ACC = 16)
0x07: 0x9B  ; DEC           (ACC = 15)
0x08: 0x58  ; MOV R3 ← 0xF0 (R3 = 240)
0x09: 0xF0
0x0A: 0x9C  ; XOR R3        (ACC = 255)
0x0B: 0x60  ; MOV R4 ← 0x0F (R4 = 15)
0x0C: 0x0F
0x0D: 0xA5  ; AND R4        (ACC = 15)
0x0E: 0x68  ; MOV R5 ← 0xAA (R5 = 170)
0x0F: 0xAA
0x10: 0xAE  ; OR R5         (ACC = 175)
0x11: 0xBF  ; NOT           (ACC = 80)
```

---

## 10. Simulation and Testing

### Running the Testbench
The CPU includes a comprehensive testbench (`cpu_tb.v`) that runs the program in `imem.v` and displays register values:

```bash
iverilog -o cpu_tb cpu_tb.v cpu.v imem.v immux.v pc_adder.v reg.v comp.v compmux.v control.v eight.v
vvp cpu_tb
```

Or use your preferred Verilog simulator with the provided files.

### Expected Output
```
Time    PC   Inst   ACC    R1    R2    R3    R4    R5
============================================================
    5    0    40      0     0     0     0     0     0
   15    1    0A     10     0     0     0     0     0
   25    2    48     10     0     0     0     0     0
   35    3    05     10     5     0     0     0     0
   45    4    11     10     5     0     0     0     0
   55    5    89     10     5     5     0     0     0
   65    6    92     15     5     5     0     0     0
   75    7    9B     16     5     5     0     0     0
   85    8    58     15     5     5     0     0     0
   95    9    F0     15     5     5   240     0     0
  105   10    9C     15     5     5   240     0     0
  115   11    60    255     5     5   240     0     0
  125   12    0F    255     5     5   240    15     0
  135   13    A5     15     5     5   240    15     0
  145   14    68     15     5     5   240    15     0
  155   15    AA     15     5     5   240    15   170
  165   16    AE    175     5     5   240    15   170
  175   17    BF     80     5     5   240    15   170
  185   18    00     80     5     5   240    15   170
```

---

## 11. Instruction Encoding Summary

| Opcode | Bits [7:6] | Format | Cycles | Description |
|--------|------------|--------|--------|-------------|
| `00` | 2'b00 | `00 DDD SSS` | 1 | MOV Rd ← Rs |
| `01` | 2'b01 | `01 DDD XXX` | 2 | MOV Rd ← IMM |
| `10` | 2'b10 | `10 RRR OOO` | 1 | ALU Operations (result → ACC) |
| `11` | 2'b11 | `11 XXX XXX` | - | **NULL** (Reserved) |

---

## 12. Important Notes

1. **Register R0** is the Accumulator (ACC) and is the target of all ALU operations
2. **Registers R6 and R7** are hard-wired constants (1 and 0) and cannot be modified
3. **Two-cycle instructions** (MOV Rd ← IMM) require the immediate value in the following instruction byte
4. **Carry flag** is generated by the ALU but not used in control flow decisions
5. **NULL instructions** (Opcode 11) are reserved for future expansion
6. The PC is held during S_EXECUTE state to ensure stable register write-back

---

## 13. File List

| File | Description |
|------|-------------|
| `imem.v` | Instruction memory with test program |
| `immux.v` | Immediate value multiplexer |
| `pc_adder.v` | Program counter incrementer |
| `reg.v` | Register file with hard-wired constants |
| `comp.v` | 2's complement converter |
| `compmux.v` | 2's complement selector |
| `control.v` | Main control unit |
| `cpu.v` | Top-level CPU module |
| `cpu_tb.v` | Testbench for simulation |
| `eight.v` | 8-bit ALU |

---
