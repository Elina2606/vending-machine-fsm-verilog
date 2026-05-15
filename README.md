# vending-machine-fsm-verilog
FSM-based Vending Machine Controller using Verilog HDL with ₹5 and ₹10 coin support, product selection, and change return logic.

# FSM-Based Vending Machine Using Verilog HDL

## Project Overview
This project implements a Finite State Machine (FSM)-based vending machine controller using Verilog HDL.

The vending machine:
- Accepts ₹5 and ₹10 coins
- Dispenses two products
- Returns ₹5 change when required

---

## Features
- FSM-based architecture
- Product selection support
- Coin accumulation logic
- Change return mechanism
- Verilog RTL implementation
- Simulation and verification

---

## Product Details

| Product | Select Signal | Price |
|----------|---------------|--------|
| Product 1 | sel = 0 | ₹10 |
| Product 2 | sel = 1 | ₹15 |

---

## Inputs and Outputs

### Inputs
- clk
- rst
- coin5
- coin10
- sel

### Outputs
- prod1
- prod2
- change5

---

## FSM States
- IDLE
- S5
- S10
- S15
- DISPENSE
- CHANGE

---

## Tools Used
- Vivado
- Verilog HDL
- ModelSim (optional)

---

## Simulation
The design was verified using a Verilog testbench with multiple test cases including:
- Exact amount insertion
- Insufficient balance
- Change return
- Product selection

---

#RTL_schematic
<img width="787" height="428" alt="image" src="https://github.com/user-attachments/assets/e6feab01-f6e5-4b8f-aeb8-c3de34da434a" />


#Simulation waveform
<img width="798" height="427" alt="image" src="https://github.com/user-attachments/assets/26a849c5-fafa-44d0-8ef5-d5f4eaec32be" />
#fsm state diagram
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/e1772a43-3e6e-45d9-8ad3-1b2dc159cbce" />

## Folder Structure

```text
rtl/             -> RTL design files
tb/              -> Testbench files
readme.md
waveform/        -> Simulation waveform images
rtl_schematic/   -> RTL synthesis screenshots
docs/            -> Documentation
constraints/     -> FPGA constraint files


