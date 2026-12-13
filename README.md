# 8 Bit CPU

Digital Tapeout fall capstone • 8-bit instructions and data • one TinyTapeout tile • target 50 MHz (20 ns)

**Status** — VS Code starter based on [TinyTapeout’s SKY Verilog template](https://github.com/TinyTapeout/ttsky-verilog-template). The wrapper still runs the example adder. CPU and SPI implementation are pending.

## Working together

Open **8 Bit CPU.code-workspace** in VS Code. Follow the [simulation setup](test/README.md), then use **Tasks → Run Test Task** or run `make` from `test/`. Start each change from an updated main branch.

```sh
git switch main
git pull --ff-only
git switch -c feature/alu
```

Replace the branch name with your feature. Commit the RTL and its tests together, push with `git push -u origin HEAD`, and open a pull request. Add each new RTL file under `src/` to both `info.yaml` and `PROJECT_SOURCES` in `test/Makefile`.

## Proposed architecture

```mermaid
flowchart TD
  MCU[Microcontroller] <-->|SPI| SPI[SPI slave and load/execute FSM]
  SPI -->|load| IM[Instruction memory, at least 4 bytes]
  SPI -->|run| PC[Program counter]
  PC --> IM
  IM --> D[Decoder]
  D -->|register selects| RF[Four 8-bit registers]
  RF --> ALU[ALU and shifter]
  D -->|operation and immediate| ALU
  ALU --> WB[Writeback mux]
  RF -->|MOV| WB
  WB --> RF
  RF -->|condition| PC
  D -->|jump offset| PC
  RF -->|readback| SPI
```

## Draft instruction set

Bits 7 through 5 select the operation. The remaining five bits depend on the instruction. The table follows the team whiteboard. JIF takes the remaining opcode provisionally.

| Opcode | Instruction | [4:3] | [2:1] | [0] | Proposed write |
| --- | --- | --- | --- | --- | --- |
| 000 | ADD | A | B | M | R0 |
| 001 | SUB | A | B | M | R0 |
| 010 | XOR | A | B | M | R0 |
| 011 | OR | A | B | M | R0 |
| 100 | MOV | source | destination | TBD | destination |
| 101 | SHL | register | amount[2:1] | amount[0] | same register |
| 110 | SHR | register | amount[2:1] | amount[0] | same register |
| 111 | JIF | condition register | offset[2:1] | offset[0] | PC only |

Two-bit register indices select R0 through R3. For example, if M=0 selects register operands, ADD R1, R2 encodes as `000 01 10 0` (0x0C) and writes the low byte of R1 + R2 to R0.

### Decisions before integration

- Agree on M polarity, immediate extension, MOV bit 0 and how to seed nonzero values after reset.
- Confirm R0 writeback for arithmetic, shift direction semantics and whether AND is expected (the brief lists addition twice).
- Define JIF condition, offset base, PC increment and end-of-program behavior.
- Agree on SPI pins, bit order, clock mode, synchronization, load/execute command and readback order.

## Suggested work split

| Area | First milestone |
| --- | --- |
| Datapath | ALU, shifter, register file and writeback tests |
| Control | Fetch, decode, PC and instruction storage for at least four instructions |
| SPI | Load a program, enable execution and return results over SPI |
| Verification | Check a dependent four-instruction program, then repeat through SPI |
| Physical design | Run LibreLane and inspect timing and area after integration |

## Physical results

Pending implementation. Record area, power, worst and total negative slack, failing endpoints, setup and hold at each corner, hold buffers and annotated layout here before submission.
