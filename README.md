# 4-Bit Ripple Carry Adder (Verilog)

A beginner-friendly **EE / VLSI** project that builds a **4-bit binary adder** out of four **1-bit full adders** using Verilog HDL.

## What Does It Do?

Computers add numbers in binary (0s and 1s). This circuit takes two 4-bit numbers (`a` and `b`, each from `0` to `15`) and a carry-in bit (`cin`), then outputs their 4-bit `sum` and a carry-out bit (`cout`).

## How It Works

1. `full_adder.v` adds three single bits (`a`, `b`, `cin`) using basic logic gates (`XOR`, `AND`, `OR`).
   - `sum = a ^ b ^ cin`
   - `cout = (a & b) | (b & cin) | (a & cin)`
2. `ripple_carry_adder_4bit.v` connects four full adders side by side. The carry out from one bit feeds into the carry in of the next bit.
3. `tb_adder.v` tests five example additions and prints the results.

## Files in This Repo

- `full_adder.v` — 1-bit full adder module
- `ripple_carry_adder_4bit.v` — 4-bit ripple carry adder module
- `tb_adder.v` — testbench to run and check the circuit
- `.gitignore` — hides temporary simulation files

## How to Run It

### Easiest Way (Online, No Install)
1. Go to **EDA Playground** in your browser.
2. Select **Icarus Verilog** as the simulator.
3. Paste `full_adder.v` and `ripple_carry_adder_4bit.v` into the **Design** box, and `tb_adder.v` into the **Testbench** box.
4. Click **Run** to see the addition results.

### On Your Computer (Icarus Verilog)
```bash
iverilog -o adder.vvp full_adder.v ripple_carry_adder_4bit.v tb_adder.v
vvp adder.vvp
```

To view the signal waveforms (if GTKWave is installed):
```bash
gtkwave adder.vcd
```

## How to Upload to GitHub

```bash
git init
git add .
git commit -m "Add 4-bit ripple carry adder in Verilog"
git branch -M main
git remote add origin https://github.com/<your-username>/4bit-ripple-carry-adder-verilog.git
git push -u origin main
```

## Next Steps to Try

- Change the test values in `tb_adder.v` and check the output.
- Try building an **8-bit adder** by chaining two 4-bit adders together.
- Add a **subtractor** mode using XOR gates and two's complement.
