// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
// Date        : Mon Dec 14 02:28:52 2026
// Host        : DESKTOP-4CN77FB running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/ECE520_DP2_HS/spi_ctrl_soc_HS/spi_ctrl_soc_HS.gen/sources_1/bd/design_1/ip/design_1_spi_controller_0_0/design_1_spi_controller_0_0_sim_netlist.v
// Design      : design_1_spi_controller_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_spi_controller_0_0,spi_controller_v1_0,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "package_project" *) 
(* x_core_info = "spi_controller_v1_0,Vivado 2023.1" *) 
(* NotValidForBitStream *)
module design_1_spi_controller_0_0
   (sclk,
    cs_n,
    mosi,
    miso,
    s00_axi_aclk,
    s00_axi_aresetn,
    s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_awready,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid,
    s00_axi_rready);
  output sclk;
  output cs_n;
  output mosi;
  input miso;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 s00_axi_aclk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME s00_axi_aclk, ASSOCIATED_BUSIF s00_axi, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s00_axi_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 s00_axi_aresetn RST" *) (* x_interface_parameter = "XIL_INTERFACENAME s00_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi AWADDR" *) (* x_interface_parameter = "XIL_INTERFACENAME s00_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [4:0]s00_axi_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi AWPROT" *) input [2:0]s00_axi_awprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi AWVALID" *) input s00_axi_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi AWREADY" *) output s00_axi_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi WDATA" *) input [31:0]s00_axi_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi WSTRB" *) input [3:0]s00_axi_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi WVALID" *) input s00_axi_wvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi WREADY" *) output s00_axi_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi BRESP" *) output [1:0]s00_axi_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi BVALID" *) output s00_axi_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi BREADY" *) input s00_axi_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi ARADDR" *) input [4:0]s00_axi_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi ARPROT" *) input [2:0]s00_axi_arprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi ARVALID" *) input s00_axi_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi ARREADY" *) output s00_axi_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi RDATA" *) output [31:0]s00_axi_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi RRESP" *) output [1:0]s00_axi_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi RVALID" *) output s00_axi_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s00_axi RREADY" *) input s00_axi_rready;

  wire \<const0> ;
  wire cs_n;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [4:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [4:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [28:0]\^s00_axi_rdata ;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;

  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rdata[31] = \<const0> ;
  assign s00_axi_rdata[30] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[29] = \<const0> ;
  assign s00_axi_rdata[28] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[27] = \<const0> ;
  assign s00_axi_rdata[26] = \<const0> ;
  assign s00_axi_rdata[25] = \^s00_axi_rdata [28];
  assign s00_axi_rdata[24] = \<const0> ;
  assign s00_axi_rdata[23] = \<const0> ;
  assign s00_axi_rdata[22] = \<const0> ;
  assign s00_axi_rdata[21] = \<const0> ;
  assign s00_axi_rdata[20] = \<const0> ;
  assign s00_axi_rdata[19] = \<const0> ;
  assign s00_axi_rdata[18] = \<const0> ;
  assign s00_axi_rdata[17] = \<const0> ;
  assign s00_axi_rdata[16] = \<const0> ;
  assign s00_axi_rdata[15:0] = \^s00_axi_rdata [15:0];
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_spi_controller_0_0_spi_controller_v1_0 U0
       (.S_AXI_ARREADY(s00_axi_arready),
        .S_AXI_AWREADY(s00_axi_awready),
        .S_AXI_WREADY(s00_axi_wready),
        .axi_rvalid_reg(s00_axi_rvalid),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[4:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[4:2]),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata({\^s00_axi_rdata [28],\^s00_axi_rdata [15:0]}),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_wdata(s00_axi_wdata[15:0]),
        .s00_axi_wstrb(s00_axi_wstrb[1:0]),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk));
endmodule

(* ORIG_REF_NAME = "spi_clk_div" *) 
module design_1_spi_controller_0_0_spi_clk_div
   (CO,
    fall_en_r,
    rise_en_r_reg_0,
    s00_axi_aclk,
    clk_div_en,
    rise_en_r_reg_1,
    s00_axi_aresetn,
    Q,
    SR);
  output [0:0]CO;
  output fall_en_r;
  output rise_en_r_reg_0;
  input s00_axi_aclk;
  input clk_div_en;
  input rise_en_r_reg_1;
  input s00_axi_aresetn;
  input [7:0]Q;
  input [0:0]SR;

  wire [0:0]CO;
  wire [7:0]Q;
  wire [0:0]SR;
  wire clk_div_en;
  wire cnt0_carry_i_1_n_0;
  wire cnt0_carry_i_2_n_0;
  wire cnt0_carry_i_3_n_0;
  wire cnt0_carry_i_4_n_0;
  wire cnt0_carry_i_5_n_0;
  wire cnt0_carry_i_6_n_0;
  wire cnt0_carry_i_7_n_0;
  wire cnt0_carry_i_8_n_0;
  wire cnt0_carry_n_1;
  wire cnt0_carry_n_2;
  wire cnt0_carry_n_3;
  wire \cnt[7]_i_3_n_0 ;
  wire [7:0]cnt_reg;
  wire fall_en_r;
  wire fall_en_r_i_1_n_0;
  wire phase;
  wire phase_i_1_n_0;
  wire [7:0]plusOp;
  wire rise_en_r_i_1_n_0;
  wire rise_en_r_reg_0;
  wire rise_en_r_reg_1;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire [3:0]NLW_cnt0_carry_O_UNCONNECTED;

  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 cnt0_carry
       (.CI(1'b0),
        .CO({CO,cnt0_carry_n_1,cnt0_carry_n_2,cnt0_carry_n_3}),
        .CYINIT(1'b1),
        .DI({cnt0_carry_i_1_n_0,cnt0_carry_i_2_n_0,cnt0_carry_i_3_n_0,cnt0_carry_i_4_n_0}),
        .O(NLW_cnt0_carry_O_UNCONNECTED[3:0]),
        .S({cnt0_carry_i_5_n_0,cnt0_carry_i_6_n_0,cnt0_carry_i_7_n_0,cnt0_carry_i_8_n_0}));
  LUT4 #(
    .INIT(16'h2F02)) 
    cnt0_carry_i_1
       (.I0(cnt_reg[6]),
        .I1(Q[6]),
        .I2(Q[7]),
        .I3(cnt_reg[7]),
        .O(cnt0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    cnt0_carry_i_2
       (.I0(cnt_reg[4]),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(cnt_reg[5]),
        .O(cnt0_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    cnt0_carry_i_3
       (.I0(cnt_reg[2]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(cnt_reg[3]),
        .O(cnt0_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h2F02)) 
    cnt0_carry_i_4
       (.I0(cnt_reg[0]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(cnt_reg[1]),
        .O(cnt0_carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    cnt0_carry_i_5
       (.I0(Q[7]),
        .I1(cnt_reg[7]),
        .I2(Q[6]),
        .I3(cnt_reg[6]),
        .O(cnt0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    cnt0_carry_i_6
       (.I0(Q[5]),
        .I1(cnt_reg[5]),
        .I2(Q[4]),
        .I3(cnt_reg[4]),
        .O(cnt0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    cnt0_carry_i_7
       (.I0(Q[3]),
        .I1(cnt_reg[3]),
        .I2(Q[2]),
        .I3(cnt_reg[2]),
        .O(cnt0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h9009)) 
    cnt0_carry_i_8
       (.I0(Q[1]),
        .I1(cnt_reg[1]),
        .I2(Q[0]),
        .I3(cnt_reg[0]),
        .O(cnt0_carry_i_8_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \cnt[0]_i_1 
       (.I0(cnt_reg[0]),
        .O(plusOp[0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \cnt[1]_i_1 
       (.I0(cnt_reg[0]),
        .I1(cnt_reg[1]),
        .O(plusOp[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \cnt[2]_i_1 
       (.I0(cnt_reg[0]),
        .I1(cnt_reg[1]),
        .I2(cnt_reg[2]),
        .O(plusOp[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \cnt[3]_i_1 
       (.I0(cnt_reg[1]),
        .I1(cnt_reg[0]),
        .I2(cnt_reg[2]),
        .I3(cnt_reg[3]),
        .O(plusOp[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \cnt[4]_i_1 
       (.I0(cnt_reg[2]),
        .I1(cnt_reg[0]),
        .I2(cnt_reg[1]),
        .I3(cnt_reg[3]),
        .I4(cnt_reg[4]),
        .O(plusOp[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \cnt[5]_i_1 
       (.I0(cnt_reg[3]),
        .I1(cnt_reg[1]),
        .I2(cnt_reg[0]),
        .I3(cnt_reg[2]),
        .I4(cnt_reg[4]),
        .I5(cnt_reg[5]),
        .O(plusOp[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \cnt[6]_i_1 
       (.I0(\cnt[7]_i_3_n_0 ),
        .I1(cnt_reg[6]),
        .O(plusOp[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hD2)) 
    \cnt[7]_i_2 
       (.I0(cnt_reg[6]),
        .I1(\cnt[7]_i_3_n_0 ),
        .I2(cnt_reg[7]),
        .O(plusOp[7]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \cnt[7]_i_3 
       (.I0(cnt_reg[5]),
        .I1(cnt_reg[3]),
        .I2(cnt_reg[1]),
        .I3(cnt_reg[0]),
        .I4(cnt_reg[2]),
        .I5(cnt_reg[4]),
        .O(\cnt[7]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[0]),
        .Q(cnt_reg[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[1]),
        .Q(cnt_reg[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[2]),
        .Q(cnt_reg[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[3]),
        .Q(cnt_reg[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[4]),
        .Q(cnt_reg[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[5] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[5]),
        .Q(cnt_reg[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[6] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[6]),
        .Q(cnt_reg[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_reg[7] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(plusOp[7]),
        .Q(cnt_reg[7]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00400000)) 
    fall_en_r_i_1
       (.I0(phase),
        .I1(CO),
        .I2(s00_axi_aresetn),
        .I3(rise_en_r_reg_1),
        .I4(clk_div_en),
        .O(fall_en_r_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    fall_en_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(fall_en_r_i_1_n_0),
        .Q(fall_en_r),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00600000)) 
    phase_i_1
       (.I0(phase),
        .I1(CO),
        .I2(clk_div_en),
        .I3(rise_en_r_reg_1),
        .I4(s00_axi_aresetn),
        .O(phase_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    phase_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(phase_i_1_n_0),
        .Q(phase),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00800000)) 
    rise_en_r_i_1
       (.I0(phase),
        .I1(CO),
        .I2(s00_axi_aresetn),
        .I3(rise_en_r_reg_1),
        .I4(clk_div_en),
        .O(rise_en_r_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    rise_en_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(rise_en_r_i_1_n_0),
        .Q(rise_en_r_reg_0),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "spi_controller_v1_0" *) 
module design_1_spi_controller_0_0_spi_controller_v1_0
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    cs_n,
    axi_rvalid_reg,
    mosi,
    sclk,
    s00_axi_bvalid,
    s00_axi_aclk,
    s00_axi_wdata,
    s00_axi_awaddr,
    s00_axi_awvalid,
    s00_axi_wvalid,
    s00_axi_araddr,
    s00_axi_arvalid,
    miso,
    s00_axi_aresetn,
    s00_axi_wstrb,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output S_AXI_ARREADY;
  output [16:0]s00_axi_rdata;
  output cs_n;
  output axi_rvalid_reg;
  output mosi;
  output sclk;
  output s00_axi_bvalid;
  input s00_axi_aclk;
  input [15:0]s00_axi_wdata;
  input [2:0]s00_axi_awaddr;
  input s00_axi_awvalid;
  input s00_axi_wvalid;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input miso;
  input s00_axi_aresetn;
  input [1:0]s00_axi_wstrb;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire axi_rvalid_reg;
  wire cs_n;
  wire miso;
  wire mosi;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [16:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;

  design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI spi_controller_v1_0_S00_AXI_inst
       (.S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WREADY(S_AXI_WREADY),
        .axi_rvalid_reg_0(axi_rvalid_reg),
        .cs_n(cs_n),
        .miso(miso),
        .mosi(mosi),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid),
        .sclk(sclk));
endmodule

(* ORIG_REF_NAME = "spi_controller_v1_0_S00_AXI" *) 
module design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    cs_n,
    axi_rvalid_reg_0,
    mosi,
    sclk,
    s00_axi_bvalid,
    s00_axi_aclk,
    s00_axi_wdata,
    s00_axi_awaddr,
    s00_axi_awvalid,
    s00_axi_wvalid,
    s00_axi_araddr,
    s00_axi_arvalid,
    miso,
    s00_axi_aresetn,
    s00_axi_wstrb,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output S_AXI_ARREADY;
  output [16:0]s00_axi_rdata;
  output cs_n;
  output axi_rvalid_reg_0;
  output mosi;
  output sclk;
  output s00_axi_bvalid;
  input s00_axi_aclk;
  input [15:0]s00_axi_wdata;
  input [2:0]s00_axi_awaddr;
  input s00_axi_awvalid;
  input s00_axi_wvalid;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input miso;
  input s00_axi_aresetn;
  input [1:0]s00_axi_wstrb;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire \axi_araddr[4]_i_1_n_0 ;
  wire axi_arready0;
  wire \axi_awaddr[2]_i_1_n_0 ;
  wire \axi_awaddr[3]_i_1_n_0 ;
  wire \axi_awaddr[4]_i_1_n_0 ;
  wire axi_awready0;
  wire axi_awready_i_1_n_0;
  wire axi_bvalid_i_1_n_0;
  wire \axi_rdata[0]_i_2_n_0 ;
  wire \axi_rdata[1]_i_2_n_0 ;
  wire axi_rvalid_i_1_n_0;
  wire axi_rvalid_reg_0;
  wire axi_wready0;
  wire [7:0]clk_div;
  wire clk_div_0;
  wire cs_n;
  wire [1:1]data1;
  wire done;
  wire done_d;
  wire done_latched_i_2_n_0;
  wire miso;
  wire mosi;
  wire [1:1]p_4_in;
  wire [2:0]rd_idx;
  wire [30:0]reg_data_out;
  wire [15:0]rx_data_latched;
  wire [15:0]rx_data_r;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [16:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire [15:0]s00_axi_wdata;
  wire [1:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire sclk;
  wire slv_reg_rden;
  wire slv_reg_wren__2;
  wire spi_en_i_1_n_0;
  wire spi_en_i_2_n_0;
  wire start;
  wire start_i_1_n_0;
  wire sw_rst_i_1_n_0;
  wire sw_rst_i_2_n_0;
  wire sw_rst_reg_n_0;
  wire [15:0]tx_data;
  wire \tx_data[15]_i_1_n_0 ;
  wire \tx_data[7]_i_1_n_0 ;
  wire u_spi_master_n_0;
  wire u_spi_master_n_6;
  wire [2:0]wr_idx;

  LUT6 #(
    .INIT(64'hFF0F8888FFFF8888)) 
    aw_en_i_1
       (.I0(s00_axi_bready),
        .I1(s00_axi_bvalid),
        .I2(s00_axi_wvalid),
        .I3(S_AXI_AWREADY),
        .I4(aw_en_reg_n_0),
        .I5(s00_axi_awvalid),
        .O(aw_en_i_1_n_0));
  FDSE #(
    .INIT(1'b1)) 
    aw_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[2]_i_1 
       (.I0(s00_axi_araddr[0]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(rd_idx[0]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[3]_i_1 
       (.I0(s00_axi_araddr[1]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(rd_idx[1]),
        .O(\axi_araddr[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[4]_i_1 
       (.I0(s00_axi_araddr[2]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(rd_idx[2]),
        .O(\axi_araddr[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \axi_araddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[2]_i_1_n_0 ),
        .Q(rd_idx[0]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_araddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(rd_idx[1]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_araddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[4]_i_1_n_0 ),
        .Q(rd_idx[2]),
        .R(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h2)) 
    axi_arready_i_1
       (.I0(s00_axi_arvalid),
        .I1(S_AXI_ARREADY),
        .O(axi_arready0));
  FDRE #(
    .INIT(1'b0)) 
    axi_arready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(S_AXI_ARREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    \axi_awaddr[2]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(s00_axi_awvalid),
        .I2(aw_en_reg_n_0),
        .I3(S_AXI_AWREADY),
        .I4(s00_axi_wvalid),
        .I5(wr_idx[0]),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    \axi_awaddr[3]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(s00_axi_awvalid),
        .I2(aw_en_reg_n_0),
        .I3(S_AXI_AWREADY),
        .I4(s00_axi_wvalid),
        .I5(wr_idx[1]),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    \axi_awaddr[4]_i_1 
       (.I0(s00_axi_awaddr[2]),
        .I1(s00_axi_awvalid),
        .I2(aw_en_reg_n_0),
        .I3(S_AXI_AWREADY),
        .I4(s00_axi_wvalid),
        .I5(wr_idx[2]),
        .O(\axi_awaddr[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \axi_awaddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(wr_idx[0]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_awaddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(wr_idx[1]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_awaddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[4]_i_1_n_0 ),
        .Q(wr_idx[2]),
        .R(axi_awready_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(s00_axi_aresetn),
        .O(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    axi_awready_i_2
       (.I0(s00_axi_awvalid),
        .I1(aw_en_reg_n_0),
        .I2(S_AXI_AWREADY),
        .I3(s00_axi_wvalid),
        .O(axi_awready0));
  FDRE #(
    .INIT(1'b0)) 
    axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(S_AXI_AWREADY),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h7444444444444444)) 
    axi_bvalid_i_1
       (.I0(s00_axi_bready),
        .I1(s00_axi_bvalid),
        .I2(s00_axi_wvalid),
        .I3(s00_axi_awvalid),
        .I4(S_AXI_WREADY),
        .I5(S_AXI_AWREADY),
        .O(axi_bvalid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(axi_awready_i_1_n_0));
  LUT5 #(
    .INIT(32'h0A0C0000)) 
    \axi_rdata[0]_i_2 
       (.I0(clk_div[0]),
        .I1(tx_data[0]),
        .I2(rd_idx[0]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .O(\axi_rdata[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00AC0000)) 
    \axi_rdata[10]_i_1 
       (.I0(rx_data_latched[10]),
        .I1(tx_data[10]),
        .I2(rd_idx[0]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .O(reg_data_out[10]));
  LUT5 #(
    .INIT(32'h0C000A0F)) 
    \axi_rdata[11]_i_1 
       (.I0(tx_data[11]),
        .I1(rx_data_latched[11]),
        .I2(rd_idx[1]),
        .I3(rd_idx[2]),
        .I4(rd_idx[0]),
        .O(reg_data_out[11]));
  LUT5 #(
    .INIT(32'h00AC0000)) 
    \axi_rdata[12]_i_1 
       (.I0(rx_data_latched[12]),
        .I1(tx_data[12]),
        .I2(rd_idx[0]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .O(reg_data_out[12]));
  LUT5 #(
    .INIT(32'h0C000A0F)) 
    \axi_rdata[13]_i_1 
       (.I0(tx_data[13]),
        .I1(rx_data_latched[13]),
        .I2(rd_idx[1]),
        .I3(rd_idx[2]),
        .I4(rd_idx[0]),
        .O(reg_data_out[13]));
  LUT5 #(
    .INIT(32'h00AC0000)) 
    \axi_rdata[14]_i_1 
       (.I0(rx_data_latched[14]),
        .I1(tx_data[14]),
        .I2(rd_idx[0]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .O(reg_data_out[14]));
  LUT5 #(
    .INIT(32'h0C000A0F)) 
    \axi_rdata[15]_i_1 
       (.I0(tx_data[15]),
        .I1(rx_data_latched[15]),
        .I2(rd_idx[1]),
        .I3(rd_idx[2]),
        .I4(rd_idx[0]),
        .O(reg_data_out[15]));
  LUT6 #(
    .INIT(64'hBAEAAAEABAAAAAAA)) 
    \axi_rdata[1]_i_1 
       (.I0(\axi_rdata[1]_i_2_n_0 ),
        .I1(rd_idx[0]),
        .I2(rd_idx[2]),
        .I3(rd_idx[1]),
        .I4(clk_div[1]),
        .I5(rx_data_latched[1]),
        .O(reg_data_out[1]));
  LUT6 #(
    .INIT(64'h000CAF0F000CA00F)) 
    \axi_rdata[1]_i_2 
       (.I0(data1),
        .I1(tx_data[1]),
        .I2(rd_idx[0]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .I5(p_4_in),
        .O(\axi_rdata[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00F00000CCAA0000)) 
    \axi_rdata[2]_i_1 
       (.I0(tx_data[2]),
        .I1(clk_div[2]),
        .I2(rx_data_latched[2]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .I5(rd_idx[0]),
        .O(reg_data_out[2]));
  LUT3 #(
    .INIT(8'h08)) 
    \axi_rdata[30]_i_1 
       (.I0(S_AXI_ARREADY),
        .I1(s00_axi_arvalid),
        .I2(axi_rvalid_reg_0),
        .O(slv_reg_rden));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \axi_rdata[30]_i_2 
       (.I0(rd_idx[0]),
        .I1(rd_idx[1]),
        .I2(rd_idx[2]),
        .O(reg_data_out[30]));
  LUT6 #(
    .INIT(64'h0CAF000F0CA0000F)) 
    \axi_rdata[3]_i_1 
       (.I0(rx_data_latched[3]),
        .I1(clk_div[3]),
        .I2(rd_idx[0]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .I5(tx_data[3]),
        .O(reg_data_out[3]));
  LUT6 #(
    .INIT(64'h00F00000CCAA0000)) 
    \axi_rdata[4]_i_1 
       (.I0(tx_data[4]),
        .I1(clk_div[4]),
        .I2(rx_data_latched[4]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .I5(rd_idx[0]),
        .O(reg_data_out[4]));
  LUT6 #(
    .INIT(64'h0CAF000F0CA0000F)) 
    \axi_rdata[5]_i_1 
       (.I0(rx_data_latched[5]),
        .I1(clk_div[5]),
        .I2(rd_idx[0]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .I5(tx_data[5]),
        .O(reg_data_out[5]));
  LUT6 #(
    .INIT(64'h00F00000CCAA0000)) 
    \axi_rdata[6]_i_1 
       (.I0(tx_data[6]),
        .I1(clk_div[6]),
        .I2(rx_data_latched[6]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .I5(rd_idx[0]),
        .O(reg_data_out[6]));
  LUT6 #(
    .INIT(64'h0CAF000F0CA0000F)) 
    \axi_rdata[7]_i_1 
       (.I0(rx_data_latched[7]),
        .I1(clk_div[7]),
        .I2(rd_idx[0]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .I5(tx_data[7]),
        .O(reg_data_out[7]));
  LUT5 #(
    .INIT(32'h00AC0000)) 
    \axi_rdata[8]_i_1 
       (.I0(rx_data_latched[8]),
        .I1(tx_data[8]),
        .I2(rd_idx[0]),
        .I3(rd_idx[1]),
        .I4(rd_idx[2]),
        .O(reg_data_out[8]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'h0C000A0F)) 
    \axi_rdata[9]_i_1 
       (.I0(tx_data[9]),
        .I1(rx_data_latched[9]),
        .I2(rd_idx[1]),
        .I3(rd_idx[2]),
        .I4(rd_idx[0]),
        .O(reg_data_out[9]));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[0]),
        .Q(s00_axi_rdata[0]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[10]),
        .Q(s00_axi_rdata[10]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[11]),
        .Q(s00_axi_rdata[11]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[12]),
        .Q(s00_axi_rdata[12]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[13]),
        .Q(s00_axi_rdata[13]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[14]),
        .Q(s00_axi_rdata[14]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[15]),
        .Q(s00_axi_rdata[15]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[1]),
        .Q(s00_axi_rdata[1]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[2]),
        .Q(s00_axi_rdata[2]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[30]),
        .Q(s00_axi_rdata[16]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[3]),
        .Q(s00_axi_rdata[3]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[4]),
        .Q(s00_axi_rdata[4]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[5]),
        .Q(s00_axi_rdata[5]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[6]),
        .Q(s00_axi_rdata[6]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[7]),
        .Q(s00_axi_rdata[7]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[8]),
        .Q(s00_axi_rdata[8]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[9]),
        .Q(s00_axi_rdata[9]),
        .R(axi_awready_i_1_n_0));
  LUT4 #(
    .INIT(16'h7444)) 
    axi_rvalid_i_1
       (.I0(s00_axi_rready),
        .I1(axi_rvalid_reg_0),
        .I2(s00_axi_arvalid),
        .I3(S_AXI_ARREADY),
        .O(axi_rvalid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(axi_rvalid_reg_0),
        .R(axi_awready_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    axi_wready_i_1
       (.I0(s00_axi_awvalid),
        .I1(aw_en_reg_n_0),
        .I2(S_AXI_WREADY),
        .I3(s00_axi_wvalid),
        .O(axi_wready0));
  FDRE #(
    .INIT(1'b0)) 
    axi_wready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_wready0),
        .Q(S_AXI_WREADY),
        .R(axi_awready_i_1_n_0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \clk_div[7]_i_1 
       (.I0(s00_axi_wstrb[0]),
        .I1(wr_idx[0]),
        .I2(wr_idx[1]),
        .I3(wr_idx[2]),
        .I4(slv_reg_wren__2),
        .O(clk_div_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \clk_div[7]_i_2 
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(S_AXI_WREADY),
        .I3(S_AXI_AWREADY),
        .O(slv_reg_wren__2));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_reg[0] 
       (.C(s00_axi_aclk),
        .CE(clk_div_0),
        .D(s00_axi_wdata[0]),
        .Q(clk_div[0]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_reg[1] 
       (.C(s00_axi_aclk),
        .CE(clk_div_0),
        .D(s00_axi_wdata[1]),
        .Q(clk_div[1]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_reg[2] 
       (.C(s00_axi_aclk),
        .CE(clk_div_0),
        .D(s00_axi_wdata[2]),
        .Q(clk_div[2]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_reg[3] 
       (.C(s00_axi_aclk),
        .CE(clk_div_0),
        .D(s00_axi_wdata[3]),
        .Q(clk_div[3]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_reg[4] 
       (.C(s00_axi_aclk),
        .CE(clk_div_0),
        .D(s00_axi_wdata[4]),
        .Q(clk_div[4]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_reg[5] 
       (.C(s00_axi_aclk),
        .CE(clk_div_0),
        .D(s00_axi_wdata[5]),
        .Q(clk_div[5]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_reg[6] 
       (.C(s00_axi_aclk),
        .CE(clk_div_0),
        .D(s00_axi_wdata[6]),
        .Q(clk_div[6]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \clk_div_reg[7] 
       (.C(s00_axi_aclk),
        .CE(clk_div_0),
        .D(s00_axi_wdata[7]),
        .Q(clk_div[7]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    done_d_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(done),
        .Q(done_d),
        .R(u_spi_master_n_0));
  LUT6 #(
    .INIT(64'h1000000000000000)) 
    done_latched_i_2
       (.I0(rd_idx[2]),
        .I1(axi_rvalid_reg_0),
        .I2(rd_idx[0]),
        .I3(rd_idx[1]),
        .I4(S_AXI_ARREADY),
        .I5(s00_axi_arvalid),
        .O(done_latched_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    done_latched_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(u_spi_master_n_6),
        .Q(data1),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[0] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[0]),
        .Q(rx_data_latched[0]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[10] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[10]),
        .Q(rx_data_latched[10]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[11] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[11]),
        .Q(rx_data_latched[11]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[12] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[12]),
        .Q(rx_data_latched[12]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[13] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[13]),
        .Q(rx_data_latched[13]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[14] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[14]),
        .Q(rx_data_latched[14]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[15] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[15]),
        .Q(rx_data_latched[15]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[1] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[1]),
        .Q(rx_data_latched[1]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[2] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[2]),
        .Q(rx_data_latched[2]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[3] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[3]),
        .Q(rx_data_latched[3]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[4] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[4]),
        .Q(rx_data_latched[4]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[5] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[5]),
        .Q(rx_data_latched[5]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[6] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[6]),
        .Q(rx_data_latched[6]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[7] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[7]),
        .Q(rx_data_latched[7]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[8] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[8]),
        .Q(rx_data_latched[8]),
        .R(u_spi_master_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_latched_reg[9] 
       (.C(s00_axi_aclk),
        .CE(done_d),
        .D(rx_data_r[9]),
        .Q(rx_data_latched[9]),
        .R(u_spi_master_n_0));
  LUT6 #(
    .INIT(64'hFFBFFFFF00800000)) 
    spi_en_i_1
       (.I0(s00_axi_wdata[1]),
        .I1(spi_en_i_2_n_0),
        .I2(wr_idx[1]),
        .I3(wr_idx[2]),
        .I4(slv_reg_wren__2),
        .I5(p_4_in),
        .O(spi_en_i_1_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    spi_en_i_2
       (.I0(s00_axi_wstrb[0]),
        .I1(wr_idx[0]),
        .O(spi_en_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    spi_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(spi_en_i_1_n_0),
        .Q(p_4_in),
        .R(axi_awready_i_1_n_0));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    start_i_1
       (.I0(spi_en_i_2_n_0),
        .I1(wr_idx[2]),
        .I2(s00_axi_wdata[0]),
        .I3(wr_idx[1]),
        .I4(slv_reg_wren__2),
        .I5(s00_axi_aresetn),
        .O(start_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    start_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(start_i_1_n_0),
        .Q(start),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000000000080000)) 
    sw_rst_i_1
       (.I0(s00_axi_wdata[0]),
        .I1(s00_axi_wstrb[0]),
        .I2(wr_idx[2]),
        .I3(wr_idx[1]),
        .I4(wr_idx[0]),
        .I5(sw_rst_i_2_n_0),
        .O(sw_rst_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    sw_rst_i_2
       (.I0(s00_axi_aresetn),
        .I1(S_AXI_AWREADY),
        .I2(S_AXI_WREADY),
        .I3(s00_axi_awvalid),
        .I4(s00_axi_wvalid),
        .O(sw_rst_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    sw_rst_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(sw_rst_i_1_n_0),
        .Q(sw_rst_reg_n_0),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h00080000)) 
    \tx_data[15]_i_1 
       (.I0(wr_idx[2]),
        .I1(s00_axi_wstrb[1]),
        .I2(wr_idx[0]),
        .I3(wr_idx[1]),
        .I4(slv_reg_wren__2),
        .O(\tx_data[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \tx_data[7]_i_1 
       (.I0(s00_axi_wstrb[0]),
        .I1(wr_idx[0]),
        .I2(wr_idx[2]),
        .I3(wr_idx[1]),
        .I4(slv_reg_wren__2),
        .O(\tx_data[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(tx_data[0]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(tx_data[10]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(tx_data[11]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(tx_data[12]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(tx_data[13]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(tx_data[14]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(tx_data[15]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(tx_data[1]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(tx_data[2]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(tx_data[3]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(tx_data[4]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(tx_data[5]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(tx_data[6]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(tx_data[7]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(tx_data[8]),
        .R(axi_awready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \tx_data_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\tx_data[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(tx_data[9]),
        .R(axi_awready_i_1_n_0));
  design_1_spi_controller_0_0_spi_master u_spi_master
       (.D(reg_data_out[0]),
        .E(done),
        .Q(clk_div),
        .SR(u_spi_master_n_0),
        .\axi_rdata_reg[0] (rx_data_latched[0]),
        .\axi_rdata_reg[0]_0 (\axi_rdata[0]_i_2_n_0 ),
        .cs_n(cs_n),
        .done_latched_reg(data1),
        .done_latched_reg_0(done_latched_i_2_n_0),
        .latch_rx_r_reg(u_spi_master_n_6),
        .miso(miso),
        .mosi(mosi),
        .p_4_in(p_4_in),
        .rd_idx(rd_idx),
        .\rx_data_r_reg[0] (sw_rst_reg_n_0),
        .\rx_data_r_reg[15] (rx_data_r),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sclk(sclk),
        .start(start),
        .\tx_sr_reg[15] (tx_data));
endmodule

(* ORIG_REF_NAME = "spi_cs_ctrl" *) 
module design_1_spi_controller_0_0_spi_cs_ctrl
   (cs_n,
    cs_n_r_reg_0,
    s00_axi_aclk);
  output cs_n;
  input cs_n_r_reg_0;
  input s00_axi_aclk;

  wire cs_n;
  wire cs_n_r_reg_0;
  wire s00_axi_aclk;

  FDRE #(
    .INIT(1'b1)) 
    cs_n_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(cs_n_r_reg_0),
        .Q(cs_n),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "spi_fsm" *) 
module design_1_spi_controller_0_0_spi_fsm
   (assert_cs,
    E,
    clk_div_en,
    sclk,
    clk_div_en_r_reg_0,
    sw_rst_reg,
    clk_div_en_r_reg_1,
    clk_div_en_r_reg_2,
    D,
    \axi_araddr_reg[2] ,
    latch_rx_r_reg_0,
    SR,
    s00_axi_aclk,
    cs_n_r_reg,
    s00_axi_aresetn,
    CO,
    cs_n,
    sclk_r_reg_0,
    p_4_in,
    start,
    fall_en_r,
    \tx_sr_reg[15] ,
    Q,
    rd_idx,
    \axi_rdata_reg[0] ,
    \axi_rdata_reg[0]_0 ,
    done_latched_reg,
    done_latched_reg_0);
  output assert_cs;
  output [0:0]E;
  output clk_div_en;
  output sclk;
  output [0:0]clk_div_en_r_reg_0;
  output sw_rst_reg;
  output [0:0]clk_div_en_r_reg_1;
  output [0:0]clk_div_en_r_reg_2;
  output [15:0]D;
  output [0:0]\axi_araddr_reg[2] ;
  output latch_rx_r_reg_0;
  input [0:0]SR;
  input s00_axi_aclk;
  input cs_n_r_reg;
  input s00_axi_aresetn;
  input [0:0]CO;
  input cs_n;
  input sclk_r_reg_0;
  input [0:0]p_4_in;
  input start;
  input fall_en_r;
  input [15:0]\tx_sr_reg[15] ;
  input [14:0]Q;
  input [2:0]rd_idx;
  input [0:0]\axi_rdata_reg[0] ;
  input \axi_rdata_reg[0]_0 ;
  input done_latched_reg;
  input [0:0]done_latched_reg_0;

  wire [0:0]CO;
  wire [15:0]D;
  wire [0:0]E;
  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_1_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[0] ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire \FSM_onehot_state_reg_n_0_[2] ;
  wire [14:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire [0:0]\axi_araddr_reg[2] ;
  wire [0:0]\axi_rdata_reg[0] ;
  wire \axi_rdata_reg[0]_0 ;
  wire bit_cnt;
  wire \bit_cnt[0]_i_1_n_0 ;
  wire \bit_cnt[1]_i_1_n_0 ;
  wire \bit_cnt[2]_i_1_n_0 ;
  wire \bit_cnt[3]_i_1_n_0 ;
  wire \bit_cnt[4]_i_2_n_0 ;
  wire \bit_cnt_reg_n_0_[0] ;
  wire \bit_cnt_reg_n_0_[1] ;
  wire \bit_cnt_reg_n_0_[2] ;
  wire \bit_cnt_reg_n_0_[3] ;
  wire \bit_cnt_reg_n_0_[4] ;
  wire busy_r;
  wire clk_div_en;
  wire clk_div_en_r;
  wire clk_div_en_r_i_2_n_0;
  wire [0:0]clk_div_en_r_reg_0;
  wire [0:0]clk_div_en_r_reg_1;
  wire [0:0]clk_div_en_r_reg_2;
  wire cs_n;
  wire cs_n_r_reg;
  wire [0:0]data1;
  wire done_latched_reg;
  wire [0:0]done_latched_reg_0;
  wire fall_en_r;
  wire latch_rx_r;
  wire latch_rx_r_i_2_n_0;
  wire latch_rx_r_reg_0;
  wire load_r;
  wire [0:0]p_4_in;
  wire [2:0]rd_idx;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire sclk;
  wire sclk_r_i_2_n_0;
  wire sclk_r_i_3_n_0;
  wire sclk_r_reg_0;
  wire start;
  wire sw_rst_reg;
  wire [15:0]\tx_sr_reg[15] ;

  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hAAAABAFA)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(start),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(p_4_in),
        .I4(latch_rx_r),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF0F0F5F5F0F0E0A0)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(start),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(p_4_in),
        .I4(latch_rx_r),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAA8888888)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(start),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .I4(p_4_in),
        .I5(latch_rx_r),
        .O(\FSM_onehot_state[2]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "st_idle:001,st_transfer:010,st_done:100," *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[0] ),
        .S(SR));
  (* FSM_ENCODED_STATES = "st_idle:001,st_transfer:010,st_done:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[1] ),
        .R(SR));
  (* FSM_ENCODED_STATES = "st_idle:001,st_transfer:010,st_done:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[2]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[2] ),
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFFFFFF28200800)) 
    \axi_rdata[0]_i_1 
       (.I0(rd_idx[0]),
        .I1(rd_idx[2]),
        .I2(rd_idx[1]),
        .I3(\axi_rdata_reg[0] ),
        .I4(data1),
        .I5(\axi_rdata_reg[0]_0 ),
        .O(\axi_araddr_reg[2] ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \bit_cnt[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\bit_cnt_reg_n_0_[0] ),
        .O(\bit_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h48)) 
    \bit_cnt[1]_i_1 
       (.I0(\bit_cnt_reg_n_0_[0] ),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(\bit_cnt_reg_n_0_[1] ),
        .O(\bit_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h7080)) 
    \bit_cnt[2]_i_1 
       (.I0(\bit_cnt_reg_n_0_[1] ),
        .I1(\bit_cnt_reg_n_0_[0] ),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(\bit_cnt_reg_n_0_[2] ),
        .O(\bit_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h7F008000)) 
    \bit_cnt[3]_i_1 
       (.I0(\bit_cnt_reg_n_0_[0] ),
        .I1(\bit_cnt_reg_n_0_[1] ),
        .I2(\bit_cnt_reg_n_0_[2] ),
        .I3(\FSM_onehot_state_reg_n_0_[1] ),
        .I4(\bit_cnt_reg_n_0_[3] ),
        .O(\bit_cnt[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFF80808080808080)) 
    \bit_cnt[4]_i_1 
       (.I0(p_4_in),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(start),
        .I3(sclk_r_reg_0),
        .I4(clk_div_en),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(bit_cnt));
  LUT6 #(
    .INIT(64'h7F00FF0080000000)) 
    \bit_cnt[4]_i_2 
       (.I0(\bit_cnt_reg_n_0_[0] ),
        .I1(\bit_cnt_reg_n_0_[1] ),
        .I2(\bit_cnt_reg_n_0_[2] ),
        .I3(\FSM_onehot_state_reg_n_0_[1] ),
        .I4(\bit_cnt_reg_n_0_[3] ),
        .I5(\bit_cnt_reg_n_0_[4] ),
        .O(\bit_cnt[4]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(bit_cnt),
        .D(\bit_cnt[0]_i_1_n_0 ),
        .Q(\bit_cnt_reg_n_0_[0] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(bit_cnt),
        .D(\bit_cnt[1]_i_1_n_0 ),
        .Q(\bit_cnt_reg_n_0_[1] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(bit_cnt),
        .D(\bit_cnt[2]_i_1_n_0 ),
        .Q(\bit_cnt_reg_n_0_[2] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(bit_cnt),
        .D(\bit_cnt[3]_i_1_n_0 ),
        .Q(\bit_cnt_reg_n_0_[3] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \bit_cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(bit_cnt),
        .D(\bit_cnt[4]_i_2_n_0 ),
        .Q(\bit_cnt_reg_n_0_[4] ),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hFF80)) 
    busy_r_i_1
       (.I0(p_4_in),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(start),
        .I3(\FSM_onehot_state_reg_n_0_[1] ),
        .O(busy_r));
  FDRE #(
    .INIT(1'b0)) 
    busy_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(busy_r),
        .Q(data1),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFFAABFAA)) 
    clk_div_en_r_i_1
       (.I0(load_r),
        .I1(clk_div_en),
        .I2(sclk_r_reg_0),
        .I3(\FSM_onehot_state_reg_n_0_[1] ),
        .I4(clk_div_en_r_i_2_n_0),
        .O(clk_div_en_r));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    clk_div_en_r_i_2
       (.I0(\bit_cnt_reg_n_0_[2] ),
        .I1(\bit_cnt_reg_n_0_[1] ),
        .I2(\bit_cnt_reg_n_0_[0] ),
        .I3(\bit_cnt_reg_n_0_[3] ),
        .I4(\bit_cnt_reg_n_0_[4] ),
        .O(clk_div_en_r_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    clk_div_en_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(clk_div_en_r),
        .Q(clk_div_en),
        .R(SR));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \cnt[7]_i_1 
       (.I0(clk_div_en),
        .I1(cs_n_r_reg),
        .I2(s00_axi_aresetn),
        .I3(CO),
        .O(clk_div_en_r_reg_0));
  LUT5 #(
    .INIT(32'hFBFFFBFB)) 
    cs_n_r_i_1
       (.I0(cs_n_r_reg),
        .I1(s00_axi_aresetn),
        .I2(E),
        .I3(assert_cs),
        .I4(cs_n),
        .O(sw_rst_reg));
  LUT3 #(
    .INIT(8'hDC)) 
    done_latched_i_1
       (.I0(done_latched_reg),
        .I1(E),
        .I2(done_latched_reg_0),
        .O(latch_rx_r_reg_0));
  LUT6 #(
    .INIT(64'h0000000000800000)) 
    latch_rx_r_i_1
       (.I0(sclk_r_reg_0),
        .I1(clk_div_en),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .I3(\bit_cnt_reg_n_0_[4] ),
        .I4(\bit_cnt_reg_n_0_[3] ),
        .I5(latch_rx_r_i_2_n_0),
        .O(latch_rx_r));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    latch_rx_r_i_2
       (.I0(\bit_cnt_reg_n_0_[0] ),
        .I1(\bit_cnt_reg_n_0_[1] ),
        .I2(\bit_cnt_reg_n_0_[2] ),
        .O(latch_rx_r_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    latch_rx_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(latch_rx_r),
        .Q(E),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h80)) 
    load_r_i_1
       (.I0(start),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(p_4_in),
        .O(load_r));
  FDRE #(
    .INIT(1'b0)) 
    load_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(load_r),
        .Q(assert_cs),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_sr[15]_i_1 
       (.I0(clk_div_en),
        .I1(sclk_r_reg_0),
        .O(clk_div_en_r_reg_1));
  LUT6 #(
    .INIT(64'hFFFFF7FFFFFF8080)) 
    sclk_r_i_2
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(clk_div_en),
        .I2(sclk_r_reg_0),
        .I3(fall_en_r),
        .I4(sclk_r_i_3_n_0),
        .I5(sclk),
        .O(sclk_r_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'hE)) 
    sclk_r_i_3
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .O(sclk_r_i_3_n_0));
  FDSE #(
    .INIT(1'b1)) 
    sclk_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(sclk_r_i_2_n_0),
        .Q(sclk),
        .S(SR));
  LUT2 #(
    .INIT(4'h8)) 
    \tx_sr[0]_i_1 
       (.I0(assert_cs),
        .I1(\tx_sr_reg[15] [0]),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[10]_i_1 
       (.I0(\tx_sr_reg[15] [10]),
        .I1(assert_cs),
        .I2(Q[9]),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[11]_i_1 
       (.I0(\tx_sr_reg[15] [11]),
        .I1(assert_cs),
        .I2(Q[10]),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[12]_i_1 
       (.I0(\tx_sr_reg[15] [12]),
        .I1(assert_cs),
        .I2(Q[11]),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[13]_i_1 
       (.I0(\tx_sr_reg[15] [13]),
        .I1(assert_cs),
        .I2(Q[12]),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[14]_i_1 
       (.I0(\tx_sr_reg[15] [14]),
        .I1(assert_cs),
        .I2(Q[13]),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \tx_sr[15]_i_1 
       (.I0(clk_div_en),
        .I1(fall_en_r),
        .I2(assert_cs),
        .O(clk_div_en_r_reg_2));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[15]_i_2 
       (.I0(\tx_sr_reg[15] [15]),
        .I1(assert_cs),
        .I2(Q[14]),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[1]_i_1 
       (.I0(\tx_sr_reg[15] [1]),
        .I1(assert_cs),
        .I2(Q[0]),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[2]_i_1 
       (.I0(\tx_sr_reg[15] [2]),
        .I1(assert_cs),
        .I2(Q[1]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[3]_i_1 
       (.I0(\tx_sr_reg[15] [3]),
        .I1(assert_cs),
        .I2(Q[2]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[4]_i_1 
       (.I0(\tx_sr_reg[15] [4]),
        .I1(assert_cs),
        .I2(Q[3]),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[5]_i_1 
       (.I0(\tx_sr_reg[15] [5]),
        .I1(assert_cs),
        .I2(Q[4]),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[6]_i_1 
       (.I0(\tx_sr_reg[15] [6]),
        .I1(assert_cs),
        .I2(Q[5]),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[7]_i_1 
       (.I0(\tx_sr_reg[15] [7]),
        .I1(assert_cs),
        .I2(Q[6]),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[8]_i_1 
       (.I0(\tx_sr_reg[15] [8]),
        .I1(assert_cs),
        .I2(Q[7]),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \tx_sr[9]_i_1 
       (.I0(\tx_sr_reg[15] [9]),
        .I1(assert_cs),
        .I2(Q[8]),
        .O(D[9]));
endmodule

(* ORIG_REF_NAME = "spi_master" *) 
module design_1_spi_controller_0_0_spi_master
   (SR,
    E,
    mosi,
    cs_n,
    sclk,
    D,
    latch_rx_r_reg,
    \rx_data_r_reg[15] ,
    s00_axi_aclk,
    done_latched_reg,
    \rx_data_r_reg[0] ,
    s00_axi_aresetn,
    p_4_in,
    start,
    Q,
    \tx_sr_reg[15] ,
    rd_idx,
    \axi_rdata_reg[0] ,
    \axi_rdata_reg[0]_0 ,
    done_latched_reg_0,
    miso);
  output [0:0]SR;
  output [0:0]E;
  output mosi;
  output cs_n;
  output sclk;
  output [0:0]D;
  output latch_rx_r_reg;
  output [15:0]\rx_data_r_reg[15] ;
  input s00_axi_aclk;
  input [0:0]done_latched_reg;
  input \rx_data_r_reg[0] ;
  input s00_axi_aresetn;
  input [0:0]p_4_in;
  input start;
  input [7:0]Q;
  input [15:0]\tx_sr_reg[15] ;
  input [2:0]rd_idx;
  input [0:0]\axi_rdata_reg[0] ;
  input \axi_rdata_reg[0]_0 ;
  input done_latched_reg_0;
  input miso;

  wire [0:0]D;
  wire [0:0]E;
  wire [7:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire [0:0]\axi_rdata_reg[0] ;
  wire \axi_rdata_reg[0]_0 ;
  wire clk_div_en;
  wire cs_n;
  wire [0:0]done_latched_reg;
  wire done_latched_reg_0;
  wire fall_en_r;
  wire latch_rx_r_reg;
  wire miso;
  wire mosi;
  wire [15:0]p_2_in;
  wire [0:0]p_4_in;
  wire [2:0]rd_idx;
  wire rise_en;
  wire \rx_data_r_reg[0] ;
  wire [15:0]\rx_data_r_reg[15] ;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire sclk;
  wire start;
  wire [15:0]\tx_sr_reg[15] ;
  wire u_spi_clk_div_n_0;
  wire u_spi_clk_div_n_2;
  wire u_spi_fsm_n_4;
  wire u_spi_fsm_n_5;
  wire u_spi_fsm_n_7;
  wire u_spi_shift_reg_n_10;
  wire u_spi_shift_reg_n_11;
  wire u_spi_shift_reg_n_12;
  wire u_spi_shift_reg_n_13;
  wire u_spi_shift_reg_n_14;
  wire u_spi_shift_reg_n_15;
  wire u_spi_shift_reg_n_16;
  wire u_spi_shift_reg_n_2;
  wire u_spi_shift_reg_n_3;
  wire u_spi_shift_reg_n_4;
  wire u_spi_shift_reg_n_5;
  wire u_spi_shift_reg_n_6;
  wire u_spi_shift_reg_n_7;
  wire u_spi_shift_reg_n_8;
  wire u_spi_shift_reg_n_9;

  design_1_spi_controller_0_0_spi_clk_div u_spi_clk_div
       (.CO(u_spi_clk_div_n_0),
        .Q(Q),
        .SR(u_spi_fsm_n_4),
        .clk_div_en(clk_div_en),
        .fall_en_r(fall_en_r),
        .rise_en_r_reg_0(u_spi_clk_div_n_2),
        .rise_en_r_reg_1(\rx_data_r_reg[0] ),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn));
  design_1_spi_controller_0_0_spi_cs_ctrl u_spi_cs_ctrl
       (.cs_n(cs_n),
        .cs_n_r_reg_0(u_spi_fsm_n_5),
        .s00_axi_aclk(s00_axi_aclk));
  design_1_spi_controller_0_0_spi_fsm u_spi_fsm
       (.CO(u_spi_clk_div_n_0),
        .D(p_2_in),
        .E(E),
        .Q({u_spi_shift_reg_n_2,u_spi_shift_reg_n_3,u_spi_shift_reg_n_4,u_spi_shift_reg_n_5,u_spi_shift_reg_n_6,u_spi_shift_reg_n_7,u_spi_shift_reg_n_8,u_spi_shift_reg_n_9,u_spi_shift_reg_n_10,u_spi_shift_reg_n_11,u_spi_shift_reg_n_12,u_spi_shift_reg_n_13,u_spi_shift_reg_n_14,u_spi_shift_reg_n_15,u_spi_shift_reg_n_16}),
        .SR(SR),
        .assert_cs(assert_cs),
        .\axi_araddr_reg[2] (D),
        .\axi_rdata_reg[0] (\axi_rdata_reg[0] ),
        .\axi_rdata_reg[0]_0 (\axi_rdata_reg[0]_0 ),
        .clk_div_en(clk_div_en),
        .clk_div_en_r_reg_0(u_spi_fsm_n_4),
        .clk_div_en_r_reg_1(rise_en),
        .clk_div_en_r_reg_2(u_spi_fsm_n_7),
        .cs_n(cs_n),
        .cs_n_r_reg(\rx_data_r_reg[0] ),
        .done_latched_reg(done_latched_reg_0),
        .done_latched_reg_0(done_latched_reg),
        .fall_en_r(fall_en_r),
        .latch_rx_r_reg_0(latch_rx_r_reg),
        .p_4_in(p_4_in),
        .rd_idx(rd_idx),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sclk(sclk),
        .sclk_r_reg_0(u_spi_clk_div_n_2),
        .start(start),
        .sw_rst_reg(u_spi_fsm_n_5),
        .\tx_sr_reg[15] (\tx_sr_reg[15] ));
  design_1_spi_controller_0_0_spi_shift_reg u_spi_shift_reg
       (.D(p_2_in),
        .E(u_spi_fsm_n_7),
        .Q({u_spi_shift_reg_n_2,u_spi_shift_reg_n_3,u_spi_shift_reg_n_4,u_spi_shift_reg_n_5,u_spi_shift_reg_n_6,u_spi_shift_reg_n_7,u_spi_shift_reg_n_8,u_spi_shift_reg_n_9,u_spi_shift_reg_n_10,u_spi_shift_reg_n_11,u_spi_shift_reg_n_12,u_spi_shift_reg_n_13,u_spi_shift_reg_n_14,u_spi_shift_reg_n_15,u_spi_shift_reg_n_16}),
        .SR(SR),
        .assert_cs(assert_cs),
        .clk_div_en(clk_div_en),
        .fall_en_r(fall_en_r),
        .miso(miso),
        .mosi(mosi),
        .\rx_data_r_reg[0]_0 (\rx_data_r_reg[0] ),
        .\rx_data_r_reg[0]_1 (E),
        .\rx_data_r_reg[15]_0 (\rx_data_r_reg[15] ),
        .\rx_sr_reg[15]_0 (rise_en),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn));
endmodule

(* ORIG_REF_NAME = "spi_shift_reg" *) 
module design_1_spi_controller_0_0_spi_shift_reg
   (mosi,
    SR,
    Q,
    \rx_data_r_reg[15]_0 ,
    s00_axi_aclk,
    \rx_data_r_reg[0]_0 ,
    s00_axi_aresetn,
    clk_div_en,
    fall_en_r,
    assert_cs,
    E,
    D,
    \rx_sr_reg[15]_0 ,
    miso,
    \rx_data_r_reg[0]_1 );
  output mosi;
  output [0:0]SR;
  output [14:0]Q;
  output [15:0]\rx_data_r_reg[15]_0 ;
  input s00_axi_aclk;
  input \rx_data_r_reg[0]_0 ;
  input s00_axi_aresetn;
  input clk_div_en;
  input fall_en_r;
  input assert_cs;
  input [0:0]E;
  input [15:0]D;
  input [0:0]\rx_sr_reg[15]_0 ;
  input miso;
  input [0:0]\rx_data_r_reg[0]_1 ;

  wire [15:0]D;
  wire [0:0]E;
  wire [14:0]Q;
  wire [0:0]SR;
  wire assert_cs;
  wire clk_div_en;
  wire fall_en_r;
  wire miso;
  wire mosi;
  wire mosi_r_i_1_n_0;
  wire p_1_in;
  wire \rx_data_r_reg[0]_0 ;
  wire [0:0]\rx_data_r_reg[0]_1 ;
  wire [15:0]\rx_data_r_reg[15]_0 ;
  wire [15:0]rx_sr;
  wire [0:0]\rx_sr_reg[15]_0 ;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;

  LUT5 #(
    .INIT(32'hFFBF0080)) 
    mosi_r_i_1
       (.I0(p_1_in),
        .I1(clk_div_en),
        .I2(fall_en_r),
        .I3(assert_cs),
        .I4(mosi),
        .O(mosi_r_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    mosi_r_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(mosi_r_i_1_n_0),
        .Q(mosi),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[0]),
        .Q(\rx_data_r_reg[15]_0 [0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[10]),
        .Q(\rx_data_r_reg[15]_0 [10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[11]),
        .Q(\rx_data_r_reg[15]_0 [11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[12]),
        .Q(\rx_data_r_reg[15]_0 [12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[13]),
        .Q(\rx_data_r_reg[15]_0 [13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[14]),
        .Q(\rx_data_r_reg[15]_0 [14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[15]),
        .Q(\rx_data_r_reg[15]_0 [15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[1]),
        .Q(\rx_data_r_reg[15]_0 [1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[2]),
        .Q(\rx_data_r_reg[15]_0 [2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[3]),
        .Q(\rx_data_r_reg[15]_0 [3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[4]),
        .Q(\rx_data_r_reg[15]_0 [4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[5]),
        .Q(\rx_data_r_reg[15]_0 [5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[6]),
        .Q(\rx_data_r_reg[15]_0 [6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[7]),
        .Q(\rx_data_r_reg[15]_0 [7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[8]),
        .Q(\rx_data_r_reg[15]_0 [8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_data_r_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\rx_data_r_reg[0]_1 ),
        .D(rx_sr[9]),
        .Q(\rx_data_r_reg[15]_0 [9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(miso),
        .Q(rx_sr[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[9]),
        .Q(rx_sr[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[10]),
        .Q(rx_sr[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[11]),
        .Q(rx_sr[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[12]),
        .Q(rx_sr[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[13]),
        .Q(rx_sr[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[14]),
        .Q(rx_sr[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[0]),
        .Q(rx_sr[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[1]),
        .Q(rx_sr[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[2]),
        .Q(rx_sr[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[3]),
        .Q(rx_sr[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[4]),
        .Q(rx_sr[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[5]),
        .Q(rx_sr[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[6]),
        .Q(rx_sr[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[7]),
        .Q(rx_sr[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \rx_sr_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\rx_sr_reg[15]_0 ),
        .D(rx_sr[8]),
        .Q(rx_sr[9]),
        .R(SR));
  LUT2 #(
    .INIT(4'hB)) 
    sclk_r_i_1
       (.I0(\rx_data_r_reg[0]_0 ),
        .I1(s00_axi_aresetn),
        .O(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[0] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[0]),
        .Q(Q[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[10] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[10]),
        .Q(Q[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[11] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[11]),
        .Q(Q[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[12] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[12]),
        .Q(Q[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[13] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[13]),
        .Q(Q[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[14] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[14]),
        .Q(Q[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[15] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[15]),
        .Q(p_1_in),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[1] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[1]),
        .Q(Q[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[2]),
        .Q(Q[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[3]),
        .Q(Q[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[4]),
        .Q(Q[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[5] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[5]),
        .Q(Q[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[6] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[6]),
        .Q(Q[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[7] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[7]),
        .Q(Q[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[8] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[8]),
        .Q(Q[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \tx_sr_reg[9] 
       (.C(s00_axi_aclk),
        .CE(E),
        .D(D[9]),
        .Q(Q[9]),
        .R(SR));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
