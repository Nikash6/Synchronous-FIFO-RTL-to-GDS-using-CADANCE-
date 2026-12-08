# Synchronous FIFO — RTL-to-GDSII Implementation

End-to-end ASIC physical design implementation of a **Synchronous FIFO** using the Cadence digital design toolchain: **Cadence Genus** (logic synthesis & PPA optimization), **Cadence Innovus** (floorplanning, placement, Clock Tree Synthesis, routing, and layout), and **Cadence Tempus** (Static Timing Analysis).

<img width="609" height="503" alt="Synsc_FIFO_3D" src="https://github.com/user-attachments/assets/4e22653b-c262-4433-8273-a90ca01f1a19" />


## Overview

A synchronous FIFO buffers data across read and write operations operating on a single common clock domain. This repository documents the implementation flow from RTL description to physical layout and timing verification, focusing on:

- Read/write pointer management and address wrap-around logic
- `full` and `empty` status flag generation (including corner cases like back-to-back read/write or full/empty boundary transitions)
- Power, Performance, and Area (PPA) trade-offs during synthesis and physical implementation
- Clock network balancing via Clock Tree Synthesis (CTS) and post-route timing checks

## Design Specifications

| Parameter | Value / Details |
| :--- | :--- |
| **Design Name** | `<sync_fifo_top>` |
| **FIFO Depth × Data Width** | `<e.g., 16 × 8 / 32 × 16>` |
| **Clock Domain** | Single synchronous clock (`<e.g., 100 MHz / 10 ns period>`) |
| **Reset** | `<Synchronous / Asynchronous active-low/high>` |
| **PDK / Technology Node** | `<e.g., 45nm / 65nm / 180nm standard cell library>` |
| **EDA Tools** | Cadence Genus, Cadence Innovus, Cadence Tempus |

## RTL-to-GDSII Design Flow

1. **RTL Design & Simulation (`rtl/`, `tb/`)**
   - Implemented parameterized/fixed synchronous FIFO RTL and testbench covering reset, write-until-full, read-until-empty, simultaneous read/write, and overflow/underflow conditions.
2. **Logic Synthesis — Cadence Genus (`genus/`)**
   - Compiled RTL with target timing constraints (`SDC`) and standard cell libraries.
   - Analyzed and optimized **Area**, **Power**, and **Timing (PPA)** to generate the gate-level netlist and updated constraints.
3. **Place & Route + CTS — Cadence Innovus (`innovus/`)**
   - **Floorplanning:** Defined core dimensions, aspect ratio, pin placement, and power ring/stripe grid (`VDD`/`VSS`).
   - **Placement:** Placed standard cells and resolved initial density/congestion hotspots.
   - **Clock Tree Synthesis (CTS):** Built and balanced the clock distribution tree to minimize clock skew and insertion delay.
   - **Routing & GDSII:** Performed detail routing, filler cell insertion, and layout export.
4. **Static Timing Analysis — Cadence Tempus (`tempus/`)**
   - Ran setup and hold timing analysis across target corners/modes and checked slack margins.

## PPA & Signoff Summary

> Replace the `<placeholders>` below with values from your Genus, Innovus, and Tempus reports.

| Metric | Synthesis (Genus) | Post-CTS / Post-Route (Innovus / Tempus) |
| :--- | :--- | :--- |
| **Target Clock Period / Freq** | `<e.g., 10 ns (100 MHz)>` | `<e.g., 10 ns (100 MHz)>` |
| **Worst Negative Slack (WNS - Setup)** | `<e.g., +0.45 ns>` | `<e.g., +0.22 ns>` |
| **Worst Negative Slack (WNS - Hold)** | `<e.g., +0.12 ns>` | `<e.g., +0.05 ns>` |
| **Total Cell Area** | `<e.g., 1,240 µm²>` | `<e.g., 1,310 µm²>` |
| **Core Utilization** | — | `<e.g., 65%>` |
| **Total Power** | `<e.g., 0.85 mW>` | `<e.g., 0.92 mW>` |

## Suggested Repository Structure

```text
.
├── rtl/            # Synchronous FIFO RTL source files (.v / .sv)
├── tb/             # Testbench and simulation scripts
├── constraints/    # Timing constraints (.sdc)
├── genus/          # Synthesis scripts, reports (area, power, timing), netlist
├── innovus/        # Floorplan, placement, CTS, route scripts, layout/GDS outputs
├── tempus/         # STA scripts and timing reports
├── docs/           # Screenshots, waveforms, and block diagrams
└── README.md
