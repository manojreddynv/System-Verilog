# Moore FSM: `1110` Sequence Detector (SystemVerilog)

RTL design and functional verification of a **Moore Finite State Machine** implemented in **SystemVerilog (`.sv`)** to detect the serial bit sequence **`1110`**, simulated and verified on **EDA Playground**.

---

## Overview

In a **Moore FSM**, the output depends **strictly on the current state**. Because the output is decoded directly from the state registers, output transitions occur synchronously on the active clock edge—making the design inherently glitch-free, at the cost of requiring one extra state (`5` states total) and a one-clock-cycle latency on detection.

* **Target Sequence:** `1110` (Overlapping)
* **Design Language:** SystemVerilog (`.sv`)
* **Simulator:** EDA Playground / EPWave

---

## State Transition Table

| Current State | Encoding (`state`) | Next State (`din = 0`) | Next State (`din = 1`) | Output (`dout`) | Description |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **S0 (IDLE)** | `3'b000` | `S0` | `S1` | `0` | Reset / initial state |
| **S1 (`1`)** | `3'b001` | `S0` | `S2` | `0` | Detected `1` |
| **S2 (`11`)** | `3'b010` | `S0` | `S3` | `0` | Detected `11` |
| **S3 (`111`)** | `3'b011` | `S4` | `S3` | `0` | Detected `111` (stays in `S3` on `1`) |
| **S4 (`1110`)** | `3'b100` | `S0` | `S1` | `1` | Sequence `1110` detected |

---

## Simulation & Waveform

Verified on **EDA Playground** using **EPWave**:

![Moore 1110 Sequence Detector Waveform](./moore seqvence detector(overlapping)/waveform.png)

### Key Waveform Observations
* When the input `din` receives `1 -> 1 -> 1 -> 0` across four consecutive clock edges, the FSM transitions `S0 -> S1 -> S2 -> S3 -> S4`.
* `dout` goes **HIGH (`1`)** only after entering state `S4` on the rising edge of `clk` and remains high for one full clock cycle.

---

## Files & How to Run

```text
├── moore_1110.sv           # SystemVerilog RTL design
├── moore_1110_tb.sv        # SystemVerilog testbench
├── moore seqvence detector(overlapping)/
│   └── waveform.png
└── README.md
