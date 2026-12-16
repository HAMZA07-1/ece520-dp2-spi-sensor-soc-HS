# ECE 520/L – Design Project Part 2: SPI Sensor SoC Integration

**Student:** Hamza (HS) · **Board:** Digilent Zybo Z7-10 · **Sensor:** Digilent PMOD ALS (TI ADC081S021) on PMOD JA
**Tools:** Vivado 2023.1, Vitis 2023.1 (classic), VHDL

A custom AXI4-Lite **SPI Controller IP** wraps the Design Project Part 1 `spi_master` (SPI Mode 3, 16-bit)
and is connected to the Zynq PS through an AXI Interconnect at **0x43C0_0000 (64K)**. A Vitis C
application provides a serial menu (115200 8-N-1) to control the IP and read the ambient light level.

## Results

| Item | Result |
|---|---|
| AXI-Lite testbench (Vivado xsim) | **25 passed, 0 failed** – `sim_results/sim_log.txt` |
| Implementation | bitstream OK, **WNS = +12.49 ns** at 50 MHz – `logs/timing_summary.txt` |
| Utilization | 428 LUTs, 581 FFs (whole design incl. interconnect) – `logs/utilization_impl.txt` |
| Address map | `SEG_spi_controller_0_reg0 offset 0x43C00000 range 64K` – `logs/address_map.txt` |
| Hardware | all menu commands run on the board – `terminal_logs/`, `screenshots/term_*.png` |
| Light readings (dim room, PuTTY run) | 16 samples: MIN 10, AVG 11.25, MAX 12 (of 255) |

## Repository layout (as required by the handout)

| Folder / file | Contents |
|---|---|
| `spi_ctrl_soc_HS/` | Vivado SoC project (Zynq PS + AXI Interconnect + SPI Controller IP, `design_1`) |
| `ip_repo/spi_controller_1_0/` | Packaged IP (`component.xml`, `hdl/`, `tb/`, `xgui/`) |
| `ip_repo/edit_spi_controller_v1_0/` | IP edit/packaging project (runs the testbench) |
| `tb_spi_controller_v1_0.vhd` | AXI-Lite testbench (copy at top level) |
| `spi_ctrl_soc_HS_vitis/` | Vitis workspace: `spi_platform` (standalone) + `spi_als_app` |
| `screenshots/` | Waveforms, block design, address editor, serial terminal screenshots |
| `src/` | VHDL sources (IP + Part 1 SPI master) and testbench |
| `constraints/pmod_als_ja.xdc` | PMOD JA pin constraints |
| `vitis_src/main.c` | Vitis application source |
| `sim_results/` | Simulation log and waveform configurations (`.wcfg`) |
| `terminal_logs/` | Text capture of every menu command from the board |
| `logs/` | Build summaries, timing, utilization, IO, address map |
| `scripts/` | Tcl/XSCT/PowerShell scripts that rebuild everything |
| `design_1_wrapper.xsa`, `design_1_wrapper.bit` | Exported hardware platform and bitstream |

## Screenshots (`screenshots/`)

| File | Shows |
|---|---|
| `wave_01_full_run_axi_and_registers.png` | Whole testbench run: AXI writes/reads, register internals |
| `wave_02_spi_transfers_known_miso_pattern.png` | SPI transfers with the known MISO frame, BUSY/DONE, RX = 0x14A0 |
| `block_design.png` / `.pdf` / `.svg` | Block design (Zynq PS, AXI Interconnect, SPI Controller, external pins) |
| `address_editor.png` | SPI Controller at 0x43C0_0000, range 64K |
| `terminal/term_h_menu.png` | `h` – menu with student name |
| `terminal/term_4_registers_initial.png` | `4` – register dump after boot |
| `terminal/term_1_timeout_spi_disabled.png` | `1` with SPI_EN = 0 – timeout message |
| `terminal/term_2_enable.png` | `2` – SPI_EN = 1 |
| `terminal/term_1_single_read.png` | `1` – single reads with light level |
| `terminal/term_5_clkdiv_accept_06.png` | `5` – CLK_DIV = 0x06 accepted, SCLK = 3.571 MHz |
| `terminal/term_5_clkdiv_reject_30.png` | `5` – CLK_DIV = 0x30 rejected |
| `terminal/term_6_sixteen_reads.png` | `6` – 16 samples, MIN/AVG/MAX |
| `terminal/term_3_disable.png` | `3` – SPI_EN = 0 |
| `terminal/term_r_sw_reset.png` | `r` – SW reset clears DONE/RX, keeps CLK_DIV |
| `terminal/term_4_registers_after_reset.png` | `4` – register dump after reset |

## Design

### Hierarchy
```
design_1_wrapper
└─ design_1 (block design)
   ├─ processing_system7_0   Zynq PS, FCLK_CLK0 = 50 MHz, M_AXI_GP0
   ├─ ps7_0_axi_periph       AXI Interconnect
   ├─ rst_ps7_0_50M          Processor System Reset
   └─ spi_controller_0       spi_controller_v1_0 (custom IP)
      └─ spi_controller_v1_0_S00_AXI   AXI register block
         └─ spi_master (Part 1, Mode 3)
            ├─ spi_clk_div  ├─ spi_shift_reg  ├─ spi_cs_ctrl  └─ spi_fsm
```
External ports `cs_n`, `mosi`, `miso`, `sclk` → PMOD JA pins 1–4 (N15, L14, K16, K14).

### Register map
| Offset | Register | Fields |
|---|---|---|
| 0x00 | FPGA_REV_REG | [31:0] RO = 0x5200_AAAA |
| 0x04 | SW_RST_REG | [0] WO SW_RST (self-clearing, reads 0) |
| 0x08 | SPI_CTRL_REG | [1] RW SPI_EN, [0] WO START (self-clearing, reads 0) |
| 0x0C | SPI_STATUS_REG | [1] RO DONE (clears on read), [0] RO BUSY |
| 0x10 | SPI_TX_REG | [15:0] RW TX_DATA |
| 0x14 | SPI_RX_REG | [15:0] RO RX_DATA, light = (RX >> 5) & 0xFF |
| 0x18 | SPI_CLK_DIV_REG | [7:0] RW CLK_DIV, SCLK = 50 MHz / (2·(CLK_DIV+1)) |

Reserved bits read 0. Writes to read-only registers are ignored.

### Notes
* `start` and `sw_rst` default to 0 every clock and are set only in the cycle of the AXI write, so
  each is a single-cycle pulse.
* `spi_rst_n = S_AXI_ARESETN and not sw_rst` resets only the SPI master and the DONE/RX latches;
  SPI_EN, CLK_DIV and TX_DATA keep their values.
* `done_latched` is set by the `done` pulse (priority) and cleared by a read of SPI_STATUS_REG.
* The Part 1 `spi_master` registers `rx_data` on its `latch_rx` pulse, which coincides with `done`,
  so the new frame appears one clock later. The register block therefore captures
  `rx_data_latched` on `done_d` (done delayed one cycle). Software never sees the gap.
* The handout lists FPGA_REV = 0x5200_AAAA (Section 3.1) and 0x5200_0006 (Section 4 testbench list).
  This design uses 0x5200_AAAA in both the RTL and the testbench.
* The first conversion after the PMOD is powered up reads 0xFF (ADC081S021 power-up behaviour);
  later reads track the light level.

## Testbench checks (`tb_spi_controller_v1_0.vhd`)
T1 FPGA_REV · T2 CLK_DIV write/read · T3 BUSY = 1 during transfer · T4 RX = known MISO frame
(0x14A0 → light 0xA5) · T5 DONE = 1 then 0 on consecutive STATUS reads · T6 START reads 0 ·
T7 SPI_EN = 0 blocks START (BUSY = 0, cs_n = 1) · T8 SW_RST clears DONE/RX, keeps CLK_DIV/SPI_EN ·
T9 reserved bits read 0, FPGA_REV read-only · T10 SCLK period = 280 ns for CLK_DIV = 6.

## Rebuilding
In the Vivado 2023.1 Tcl console:
```tcl
source C:/ECE520_DP2_HS/scripts/step1_ip.tcl      ;# IP edit project, package, simulate
source C:/ECE520_DP2_HS/scripts/step2_soc.tcl     ;# block design, bitstream, .xsa
source C:/ECE520_DP2_HS/scripts/run_xsct.tcl
run_xsct step3_vitis                              ;# Vitis platform + spi_als_app
run_xsct step4_run_demo                           ;# program board, run every menu command
```
Note: `step1_ip.tcl` copies sources from the staging folder it is run from.
The Vitis workspace path must not contain spaces (Vitis 2023.1 make limitation).

## Menu
`1` single read (keeps SPI_EN) · `2` SPI_EN = 1 · `3` SPI_EN = 0 · `4` register dump + light level ·
`5` set CLK_DIV (hex, 0x06–0x18) · `6` 16 reads ~100 ms apart → min/avg/max · `h` menu · `r` software reset
