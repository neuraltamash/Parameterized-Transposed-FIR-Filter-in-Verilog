# Parameterized Transposed FIR Filter in Verilog

## Overview

This repository contains the implementation of a **parameterized Transposed Finite Impulse Response (FIR) filter** in **Verilog HDL**. The filter coefficients are designed in **MATLAB** using the **Kaiser window method** and quantized to fixed-point values before being loaded into the hardware implementation.

The project demonstrates the complete digital signal processing workflow:

1. FIR filter design in MATLAB
2. Coefficient quantization
3. Hardware implementation in Verilog
4. Functional simulation using a Verilog testbench

---

## Features

- Parameterized Verilog implementation
- Transposed FIR architecture
- Runtime coefficient loading
- Signed fixed-point arithmetic
- MATLAB script for Kaiser window coefficient generation
- Easily scalable to different tap lengths and word widths

---

## Architecture

The filter uses the **transposed FIR structure**, which offers:

- Shorter critical path
- Efficient pipelining
- High-speed FPGA implementation
- Regular hardware structure

The implementation consists of three stages:

- Coefficient loading
- Parallel multiplication
- Sum-of-products accumulation

---

## Project Structure

```
.
├── FIR_Filter.v          # Parameterized FIR filter
├── FIR_tb.v              # Testbench
├── Kaiser_Window.m       # MATLAB coefficient generation
└── README.md
```

---

## Filter Specifications

| Parameter | Value |
|-----------|------:|
| Architecture | Transposed FIR |
| Number of taps | 8 |
| Input width | 9 bits |
| Coefficient width | 9 bits |
| Product width | 18 bits |
| Accumulator width | 20 bits |
| Output width | 12 bits |
| Coefficient generation | MATLAB |
| Window | Kaiser |

---

## MATLAB Coefficient Generation

The coefficients are generated using MATLAB's `fir1()` function with a **Kaiser window**.

### Parameters

- Filter Length = 8
- Cutoff Frequency = 0.2 (Normalized)
- Kaiser β = 5.0
- Coefficient Width = 9 bits

The floating-point coefficients are scaled and quantized into signed fixed-point integers before being used by the Verilog implementation.

Example MATLAB command:

```matlab
h_fixed = round(h_float * (2^(W6-1)-1));
```

---

## Loading Coefficients

The filter supports sequential coefficient loading through the `c_in` input.

During loading:

- `x_done = 0`
- Coefficients are shifted into the internal coefficient register array.

Once all coefficients have been loaded:

- `x_done = 1`
- Input samples are accepted through `x_in`.

---

## Simulation

The provided testbench performs:

- Reset
- Sequential loading of filter coefficients
- Application of an impulse input
- Observation of the filter output

Loaded coefficients:

```
1
13
42
71
71
42
13
1
```

Impulse input:

```
255
0
0
...
```

---

## Parameters

The module is fully parameterized.

| Parameter | Description |
|-----------|-------------|
| W1 | Input data width |
| W2 | Number of taps |
| W3 | Product width |
| W4 | Accumulator width |
| W5 | Output width |
| W6 | Coefficient width |

Changing these parameters allows the filter to be adapted for different FIR configurations.

---

## Tools Used

- Verilog HDL
- MATLAB
- Xilinx Vivado
- PYNQ-Z2 FPGA Board

---

## Future Improvements

- Coefficient loading from memory (ROM/BRAM)
- AXI Stream interface
- Symmetric coefficient optimization
- Parameterized tap generation
- Fixed-point saturation logic
- FPGA implementation and timing analysis

---

## Author

**Mohd Maaz Quraishi**

Department of Electronics and Communication Engineering

Jamia Millia Islamia

---

## License

This project is released under the MIT License.
