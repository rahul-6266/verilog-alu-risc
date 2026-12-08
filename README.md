# verilog-alu-risc

Synthesizable, parameterized **32-bit RISC-style ALU** in Verilog supporting ADD, SUB, AND, OR, XOR, SLL, SRL, and signed SLT with zero and carry flags.

## Modules
- `rtl/alu32.v` — Parameterized 32-bit ALU (`WIDTH`)
- `tb/tb_alu32.v` — Self-checking testbench covering all 8 operations

## Simulation (Icarus Verilog)

```bash
iverilog -g2012 -Wall -o sim.vvp rtl/alu32.v tb/tb_alu32.v
vvp sim.vvp
```

## License
MIT
