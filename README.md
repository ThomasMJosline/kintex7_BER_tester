# Kintex-7 FPGA Bit Error Rate (BER) Tester for Free-Space Optical (FSO) Links

Hardware-based Bit Error Rate (BER) tester implemented on a Xilinx Kintex-7 FPGA platform for characterizing high-speed serial Free-Space Optical (FSO) communication links. The design combines a custom GTX transceiver + comma-alignment BER tester IP with a MicroBlaze soft-processor subsystem for control, telemetry, and UART readout.

---

## Repository Structure

```text
├── sub_ip_proj/        # Custom packaged IP source project (GTX transceiver wrapper, comma alignment & PRBS/data BER logic)
├── top_block_design/   # Top-level Vivado block design integrating the custom BER tester IP, MicroBlaze, AXI GPIO, UART Lite, and VIO
└── vitis_sw/           # Vitis platform, standalone MicroBlaze BSP, and C application for BER test control and UART reporting
