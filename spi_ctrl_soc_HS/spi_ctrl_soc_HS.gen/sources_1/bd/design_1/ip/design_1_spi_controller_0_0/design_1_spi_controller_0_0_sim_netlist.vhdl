-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.1 (win64) Build 3865809 Sun May  7 15:05:29 MDT 2023
-- Date        : Mon Dec 14 02:28:52 2026
-- Host        : DESKTOP-4CN77FB running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/ECE520_DP2_HS/spi_ctrl_soc_HS/spi_ctrl_soc_HS.gen/sources_1/bd/design_1/ip/design_1_spi_controller_0_0/design_1_spi_controller_0_0_sim_netlist.vhdl
-- Design      : design_1_spi_controller_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_clk_div is
  port (
    CO : out STD_LOGIC_VECTOR ( 0 to 0 );
    fall_en_r : out STD_LOGIC;
    rise_en_r_reg_0 : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    clk_div_en : in STD_LOGIC;
    rise_en_r_reg_1 : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_clk_div : entity is "spi_clk_div";
end design_1_spi_controller_0_0_spi_clk_div;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_clk_div is
  signal \^co\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal cnt0_carry_i_1_n_0 : STD_LOGIC;
  signal cnt0_carry_i_2_n_0 : STD_LOGIC;
  signal cnt0_carry_i_3_n_0 : STD_LOGIC;
  signal cnt0_carry_i_4_n_0 : STD_LOGIC;
  signal cnt0_carry_i_5_n_0 : STD_LOGIC;
  signal cnt0_carry_i_6_n_0 : STD_LOGIC;
  signal cnt0_carry_i_7_n_0 : STD_LOGIC;
  signal cnt0_carry_i_8_n_0 : STD_LOGIC;
  signal cnt0_carry_n_1 : STD_LOGIC;
  signal cnt0_carry_n_2 : STD_LOGIC;
  signal cnt0_carry_n_3 : STD_LOGIC;
  signal \cnt[7]_i_3_n_0\ : STD_LOGIC;
  signal cnt_reg : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal fall_en_r_i_1_n_0 : STD_LOGIC;
  signal phase : STD_LOGIC;
  signal phase_i_1_n_0 : STD_LOGIC;
  signal plusOp : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal rise_en_r_i_1_n_0 : STD_LOGIC;
  signal NLW_cnt0_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 3 downto 0 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of cnt0_carry : label is 11;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cnt[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \cnt[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \cnt[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \cnt[4]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \cnt[6]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \cnt[7]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of fall_en_r_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of phase_i_1 : label is "soft_lutpair0";
begin
  CO(0) <= \^co\(0);
cnt0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \^co\(0),
      CO(2) => cnt0_carry_n_1,
      CO(1) => cnt0_carry_n_2,
      CO(0) => cnt0_carry_n_3,
      CYINIT => '1',
      DI(3) => cnt0_carry_i_1_n_0,
      DI(2) => cnt0_carry_i_2_n_0,
      DI(1) => cnt0_carry_i_3_n_0,
      DI(0) => cnt0_carry_i_4_n_0,
      O(3 downto 0) => NLW_cnt0_carry_O_UNCONNECTED(3 downto 0),
      S(3) => cnt0_carry_i_5_n_0,
      S(2) => cnt0_carry_i_6_n_0,
      S(1) => cnt0_carry_i_7_n_0,
      S(0) => cnt0_carry_i_8_n_0
    );
cnt0_carry_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => cnt_reg(6),
      I1 => Q(6),
      I2 => Q(7),
      I3 => cnt_reg(7),
      O => cnt0_carry_i_1_n_0
    );
cnt0_carry_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => cnt_reg(4),
      I1 => Q(4),
      I2 => Q(5),
      I3 => cnt_reg(5),
      O => cnt0_carry_i_2_n_0
    );
cnt0_carry_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => cnt_reg(2),
      I1 => Q(2),
      I2 => Q(3),
      I3 => cnt_reg(3),
      O => cnt0_carry_i_3_n_0
    );
cnt0_carry_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => cnt_reg(0),
      I1 => Q(0),
      I2 => Q(1),
      I3 => cnt_reg(1),
      O => cnt0_carry_i_4_n_0
    );
cnt0_carry_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(7),
      I1 => cnt_reg(7),
      I2 => Q(6),
      I3 => cnt_reg(6),
      O => cnt0_carry_i_5_n_0
    );
cnt0_carry_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(5),
      I1 => cnt_reg(5),
      I2 => Q(4),
      I3 => cnt_reg(4),
      O => cnt0_carry_i_6_n_0
    );
cnt0_carry_i_7: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(3),
      I1 => cnt_reg(3),
      I2 => Q(2),
      I3 => cnt_reg(2),
      O => cnt0_carry_i_7_n_0
    );
cnt0_carry_i_8: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => Q(1),
      I1 => cnt_reg(1),
      I2 => Q(0),
      I3 => cnt_reg(0),
      O => cnt0_carry_i_8_n_0
    );
\cnt[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => cnt_reg(0),
      O => plusOp(0)
    );
\cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => cnt_reg(0),
      I1 => cnt_reg(1),
      O => plusOp(1)
    );
\cnt[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => cnt_reg(0),
      I1 => cnt_reg(1),
      I2 => cnt_reg(2),
      O => plusOp(2)
    );
\cnt[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => cnt_reg(1),
      I1 => cnt_reg(0),
      I2 => cnt_reg(2),
      I3 => cnt_reg(3),
      O => plusOp(3)
    );
\cnt[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => cnt_reg(2),
      I1 => cnt_reg(0),
      I2 => cnt_reg(1),
      I3 => cnt_reg(3),
      I4 => cnt_reg(4),
      O => plusOp(4)
    );
\cnt[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => cnt_reg(3),
      I1 => cnt_reg(1),
      I2 => cnt_reg(0),
      I3 => cnt_reg(2),
      I4 => cnt_reg(4),
      I5 => cnt_reg(5),
      O => plusOp(5)
    );
\cnt[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \cnt[7]_i_3_n_0\,
      I1 => cnt_reg(6),
      O => plusOp(6)
    );
\cnt[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D2"
    )
        port map (
      I0 => cnt_reg(6),
      I1 => \cnt[7]_i_3_n_0\,
      I2 => cnt_reg(7),
      O => plusOp(7)
    );
\cnt[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => cnt_reg(5),
      I1 => cnt_reg(3),
      I2 => cnt_reg(1),
      I3 => cnt_reg(0),
      I4 => cnt_reg(2),
      I5 => cnt_reg(4),
      O => \cnt[7]_i_3_n_0\
    );
\cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(0),
      Q => cnt_reg(0),
      R => SR(0)
    );
\cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(1),
      Q => cnt_reg(1),
      R => SR(0)
    );
\cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(2),
      Q => cnt_reg(2),
      R => SR(0)
    );
\cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(3),
      Q => cnt_reg(3),
      R => SR(0)
    );
\cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(4),
      Q => cnt_reg(4),
      R => SR(0)
    );
\cnt_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(5),
      Q => cnt_reg(5),
      R => SR(0)
    );
\cnt_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(6),
      Q => cnt_reg(6),
      R => SR(0)
    );
\cnt_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => plusOp(7),
      Q => cnt_reg(7),
      R => SR(0)
    );
fall_en_r_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00400000"
    )
        port map (
      I0 => phase,
      I1 => \^co\(0),
      I2 => s00_axi_aresetn,
      I3 => rise_en_r_reg_1,
      I4 => clk_div_en,
      O => fall_en_r_i_1_n_0
    );
fall_en_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => fall_en_r_i_1_n_0,
      Q => fall_en_r,
      R => '0'
    );
phase_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00600000"
    )
        port map (
      I0 => phase,
      I1 => \^co\(0),
      I2 => clk_div_en,
      I3 => rise_en_r_reg_1,
      I4 => s00_axi_aresetn,
      O => phase_i_1_n_0
    );
phase_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => phase_i_1_n_0,
      Q => phase,
      R => '0'
    );
rise_en_r_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => phase,
      I1 => \^co\(0),
      I2 => s00_axi_aresetn,
      I3 => rise_en_r_reg_1,
      I4 => clk_div_en,
      O => rise_en_r_i_1_n_0
    );
rise_en_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => rise_en_r_i_1_n_0,
      Q => rise_en_r_reg_0,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_cs_ctrl is
  port (
    cs_n : out STD_LOGIC;
    cs_n_r_reg_0 : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_cs_ctrl : entity is "spi_cs_ctrl";
end design_1_spi_controller_0_0_spi_cs_ctrl;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_cs_ctrl is
begin
cs_n_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => cs_n_r_reg_0,
      Q => cs_n,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_fsm is
  port (
    assert_cs : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    clk_div_en : out STD_LOGIC;
    sclk : out STD_LOGIC;
    clk_div_en_r_reg_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    sw_rst_reg : out STD_LOGIC;
    clk_div_en_r_reg_1 : out STD_LOGIC_VECTOR ( 0 to 0 );
    clk_div_en_r_reg_2 : out STD_LOGIC_VECTOR ( 0 to 0 );
    D : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \axi_araddr_reg[2]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    latch_rx_r_reg_0 : out STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    s00_axi_aclk : in STD_LOGIC;
    cs_n_r_reg : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    cs_n : in STD_LOGIC;
    sclk_r_reg_0 : in STD_LOGIC;
    p_4_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    start : in STD_LOGIC;
    fall_en_r : in STD_LOGIC;
    \tx_sr_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 14 downto 0 );
    rd_idx : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \axi_rdata_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \axi_rdata_reg[0]_0\ : in STD_LOGIC;
    done_latched_reg : in STD_LOGIC;
    done_latched_reg_0 : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_fsm : entity is "spi_fsm";
end design_1_spi_controller_0_0_spi_fsm;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_fsm is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \FSM_onehot_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[2]\ : STD_LOGIC;
  signal \^assert_cs\ : STD_LOGIC;
  signal bit_cnt : STD_LOGIC;
  signal \bit_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \bit_cnt[4]_i_2_n_0\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \bit_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal busy_r : STD_LOGIC;
  signal \^clk_div_en\ : STD_LOGIC;
  signal clk_div_en_r : STD_LOGIC;
  signal clk_div_en_r_i_2_n_0 : STD_LOGIC;
  signal data1 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal latch_rx_r : STD_LOGIC;
  signal latch_rx_r_i_2_n_0 : STD_LOGIC;
  signal load_r : STD_LOGIC;
  signal \^sclk\ : STD_LOGIC;
  signal sclk_r_i_2_n_0 : STD_LOGIC;
  signal sclk_r_i_3_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_onehot_state[0]_i_1\ : label is "soft_lutpair7";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "st_idle:001,st_transfer:010,st_done:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "st_idle:001,st_transfer:010,st_done:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "st_idle:001,st_transfer:010,st_done:100,";
  attribute SOFT_HLUTNM of \bit_cnt[0]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \bit_cnt[1]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \bit_cnt[2]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \bit_cnt[3]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of busy_r_i_1 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of clk_div_en_r_i_1 : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of clk_div_en_r_i_2 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of latch_rx_r_i_2 : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of load_r_i_1 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \rx_sr[15]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of sclk_r_i_3 : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \tx_sr[10]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \tx_sr[11]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \tx_sr[12]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \tx_sr[13]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \tx_sr[14]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \tx_sr[15]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \tx_sr[15]_i_2\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \tx_sr[1]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \tx_sr[2]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \tx_sr[3]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \tx_sr[4]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \tx_sr[5]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \tx_sr[6]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \tx_sr[7]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \tx_sr[8]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \tx_sr[9]_i_1\ : label is "soft_lutpair13";
begin
  E(0) <= \^e\(0);
  assert_cs <= \^assert_cs\;
  clk_div_en <= \^clk_div_en\;
  sclk <= \^sclk\;
\FSM_onehot_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAABAFA"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[2]\,
      I1 => start,
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => p_4_in(0),
      I4 => latch_rx_r,
      O => \FSM_onehot_state[0]_i_1_n_0\
    );
\FSM_onehot_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0F0F5F5F0F0E0A0"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[2]\,
      I1 => start,
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => p_4_in(0),
      I4 => latch_rx_r,
      I5 => \FSM_onehot_state_reg_n_0_[1]\,
      O => \FSM_onehot_state[1]_i_1_n_0\
    );
\FSM_onehot_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAA8888888"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => start,
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      I4 => p_4_in(0),
      I5 => latch_rx_r,
      O => \FSM_onehot_state[2]_i_1_n_0\
    );
\FSM_onehot_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[0]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[0]\,
      S => SR(0)
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[1]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[1]\,
      R => SR(0)
    );
\FSM_onehot_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[2]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[2]\,
      R => SR(0)
    );
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF28200800"
    )
        port map (
      I0 => rd_idx(0),
      I1 => rd_idx(2),
      I2 => rd_idx(1),
      I3 => \axi_rdata_reg[0]\(0),
      I4 => data1(0),
      I5 => \axi_rdata_reg[0]_0\,
      O => \axi_araddr_reg[2]\(0)
    );
\bit_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \bit_cnt_reg_n_0_[0]\,
      O => \bit_cnt[0]_i_1_n_0\
    );
\bit_cnt[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[0]\,
      I1 => \FSM_onehot_state_reg_n_0_[1]\,
      I2 => \bit_cnt_reg_n_0_[1]\,
      O => \bit_cnt[1]_i_1_n_0\
    );
\bit_cnt[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7080"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[1]\,
      I1 => \bit_cnt_reg_n_0_[0]\,
      I2 => \FSM_onehot_state_reg_n_0_[1]\,
      I3 => \bit_cnt_reg_n_0_[2]\,
      O => \bit_cnt[2]_i_1_n_0\
    );
\bit_cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7F008000"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[0]\,
      I1 => \bit_cnt_reg_n_0_[1]\,
      I2 => \bit_cnt_reg_n_0_[2]\,
      I3 => \FSM_onehot_state_reg_n_0_[1]\,
      I4 => \bit_cnt_reg_n_0_[3]\,
      O => \bit_cnt[3]_i_1_n_0\
    );
\bit_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF80808080808080"
    )
        port map (
      I0 => p_4_in(0),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => start,
      I3 => sclk_r_reg_0,
      I4 => \^clk_div_en\,
      I5 => \FSM_onehot_state_reg_n_0_[1]\,
      O => bit_cnt
    );
\bit_cnt[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F00FF0080000000"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[0]\,
      I1 => \bit_cnt_reg_n_0_[1]\,
      I2 => \bit_cnt_reg_n_0_[2]\,
      I3 => \FSM_onehot_state_reg_n_0_[1]\,
      I4 => \bit_cnt_reg_n_0_[3]\,
      I5 => \bit_cnt_reg_n_0_[4]\,
      O => \bit_cnt[4]_i_2_n_0\
    );
\bit_cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => bit_cnt,
      D => \bit_cnt[0]_i_1_n_0\,
      Q => \bit_cnt_reg_n_0_[0]\,
      R => SR(0)
    );
\bit_cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => bit_cnt,
      D => \bit_cnt[1]_i_1_n_0\,
      Q => \bit_cnt_reg_n_0_[1]\,
      R => SR(0)
    );
\bit_cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => bit_cnt,
      D => \bit_cnt[2]_i_1_n_0\,
      Q => \bit_cnt_reg_n_0_[2]\,
      R => SR(0)
    );
\bit_cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => bit_cnt,
      D => \bit_cnt[3]_i_1_n_0\,
      Q => \bit_cnt_reg_n_0_[3]\,
      R => SR(0)
    );
\bit_cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => bit_cnt,
      D => \bit_cnt[4]_i_2_n_0\,
      Q => \bit_cnt_reg_n_0_[4]\,
      R => SR(0)
    );
busy_r_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF80"
    )
        port map (
      I0 => p_4_in(0),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => start,
      I3 => \FSM_onehot_state_reg_n_0_[1]\,
      O => busy_r
    );
busy_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => busy_r,
      Q => data1(0),
      R => SR(0)
    );
clk_div_en_r_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFAABFAA"
    )
        port map (
      I0 => load_r,
      I1 => \^clk_div_en\,
      I2 => sclk_r_reg_0,
      I3 => \FSM_onehot_state_reg_n_0_[1]\,
      I4 => clk_div_en_r_i_2_n_0,
      O => clk_div_en_r
    );
clk_div_en_r_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF7FFF"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[2]\,
      I1 => \bit_cnt_reg_n_0_[1]\,
      I2 => \bit_cnt_reg_n_0_[0]\,
      I3 => \bit_cnt_reg_n_0_[3]\,
      I4 => \bit_cnt_reg_n_0_[4]\,
      O => clk_div_en_r_i_2_n_0
    );
clk_div_en_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => clk_div_en_r,
      Q => \^clk_div_en\,
      R => SR(0)
    );
\cnt[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFDF"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => cs_n_r_reg,
      I2 => s00_axi_aresetn,
      I3 => CO(0),
      O => clk_div_en_r_reg_0(0)
    );
cs_n_r_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FBFFFBFB"
    )
        port map (
      I0 => cs_n_r_reg,
      I1 => s00_axi_aresetn,
      I2 => \^e\(0),
      I3 => \^assert_cs\,
      I4 => cs_n,
      O => sw_rst_reg
    );
done_latched_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DC"
    )
        port map (
      I0 => done_latched_reg,
      I1 => \^e\(0),
      I2 => done_latched_reg_0(0),
      O => latch_rx_r_reg_0
    );
latch_rx_r_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000800000"
    )
        port map (
      I0 => sclk_r_reg_0,
      I1 => \^clk_div_en\,
      I2 => \FSM_onehot_state_reg_n_0_[1]\,
      I3 => \bit_cnt_reg_n_0_[4]\,
      I4 => \bit_cnt_reg_n_0_[3]\,
      I5 => latch_rx_r_i_2_n_0,
      O => latch_rx_r
    );
latch_rx_r_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \bit_cnt_reg_n_0_[0]\,
      I1 => \bit_cnt_reg_n_0_[1]\,
      I2 => \bit_cnt_reg_n_0_[2]\,
      O => latch_rx_r_i_2_n_0
    );
latch_rx_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => latch_rx_r,
      Q => \^e\(0),
      R => SR(0)
    );
load_r_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => start,
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => p_4_in(0),
      O => load_r
    );
load_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => load_r,
      Q => \^assert_cs\,
      R => SR(0)
    );
\rx_sr[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => sclk_r_reg_0,
      O => clk_div_en_r_reg_1(0)
    );
sclk_r_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF7FFFFFF8080"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \^clk_div_en\,
      I2 => sclk_r_reg_0,
      I3 => fall_en_r,
      I4 => sclk_r_i_3_n_0,
      I5 => \^sclk\,
      O => sclk_r_i_2_n_0
    );
sclk_r_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      O => sclk_r_i_3_n_0
    );
sclk_r_reg: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => sclk_r_i_2_n_0,
      Q => \^sclk\,
      S => SR(0)
    );
\tx_sr[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^assert_cs\,
      I1 => \tx_sr_reg[15]\(0),
      O => D(0)
    );
\tx_sr[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(10),
      I1 => \^assert_cs\,
      I2 => Q(9),
      O => D(10)
    );
\tx_sr[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(11),
      I1 => \^assert_cs\,
      I2 => Q(10),
      O => D(11)
    );
\tx_sr[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(12),
      I1 => \^assert_cs\,
      I2 => Q(11),
      O => D(12)
    );
\tx_sr[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(13),
      I1 => \^assert_cs\,
      I2 => Q(12),
      O => D(13)
    );
\tx_sr[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(14),
      I1 => \^assert_cs\,
      I2 => Q(13),
      O => D(14)
    );
\tx_sr[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \^clk_div_en\,
      I1 => fall_en_r,
      I2 => \^assert_cs\,
      O => clk_div_en_r_reg_2(0)
    );
\tx_sr[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(15),
      I1 => \^assert_cs\,
      I2 => Q(14),
      O => D(15)
    );
\tx_sr[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(1),
      I1 => \^assert_cs\,
      I2 => Q(0),
      O => D(1)
    );
\tx_sr[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(2),
      I1 => \^assert_cs\,
      I2 => Q(1),
      O => D(2)
    );
\tx_sr[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(3),
      I1 => \^assert_cs\,
      I2 => Q(2),
      O => D(3)
    );
\tx_sr[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(4),
      I1 => \^assert_cs\,
      I2 => Q(3),
      O => D(4)
    );
\tx_sr[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(5),
      I1 => \^assert_cs\,
      I2 => Q(4),
      O => D(5)
    );
\tx_sr[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(6),
      I1 => \^assert_cs\,
      I2 => Q(5),
      O => D(6)
    );
\tx_sr[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(7),
      I1 => \^assert_cs\,
      I2 => Q(6),
      O => D(7)
    );
\tx_sr[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(8),
      I1 => \^assert_cs\,
      I2 => Q(7),
      O => D(8)
    );
\tx_sr[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \tx_sr_reg[15]\(9),
      I1 => \^assert_cs\,
      I2 => Q(8),
      O => D(9)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_shift_reg is
  port (
    mosi : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    Q : out STD_LOGIC_VECTOR ( 14 downto 0 );
    \rx_data_r_reg[15]_0\ : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    \rx_data_r_reg[0]_0\ : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    clk_div_en : in STD_LOGIC;
    fall_en_r : in STD_LOGIC;
    assert_cs : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    D : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \rx_sr_reg[15]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    miso : in STD_LOGIC;
    \rx_data_r_reg[0]_1\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_shift_reg : entity is "spi_shift_reg";
end design_1_spi_controller_0_0_spi_shift_reg;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_shift_reg is
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^mosi\ : STD_LOGIC;
  signal mosi_r_i_1_n_0 : STD_LOGIC;
  signal p_1_in : STD_LOGIC;
  signal rx_sr : STD_LOGIC_VECTOR ( 15 downto 0 );
begin
  SR(0) <= \^sr\(0);
  mosi <= \^mosi\;
mosi_r_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFBF0080"
    )
        port map (
      I0 => p_1_in,
      I1 => clk_div_en,
      I2 => fall_en_r,
      I3 => assert_cs,
      I4 => \^mosi\,
      O => mosi_r_i_1_n_0
    );
mosi_r_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => mosi_r_i_1_n_0,
      Q => \^mosi\,
      R => \^sr\(0)
    );
\rx_data_r_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(0),
      Q => \rx_data_r_reg[15]_0\(0),
      R => \^sr\(0)
    );
\rx_data_r_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(10),
      Q => \rx_data_r_reg[15]_0\(10),
      R => \^sr\(0)
    );
\rx_data_r_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(11),
      Q => \rx_data_r_reg[15]_0\(11),
      R => \^sr\(0)
    );
\rx_data_r_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(12),
      Q => \rx_data_r_reg[15]_0\(12),
      R => \^sr\(0)
    );
\rx_data_r_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(13),
      Q => \rx_data_r_reg[15]_0\(13),
      R => \^sr\(0)
    );
\rx_data_r_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(14),
      Q => \rx_data_r_reg[15]_0\(14),
      R => \^sr\(0)
    );
\rx_data_r_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(15),
      Q => \rx_data_r_reg[15]_0\(15),
      R => \^sr\(0)
    );
\rx_data_r_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(1),
      Q => \rx_data_r_reg[15]_0\(1),
      R => \^sr\(0)
    );
\rx_data_r_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(2),
      Q => \rx_data_r_reg[15]_0\(2),
      R => \^sr\(0)
    );
\rx_data_r_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(3),
      Q => \rx_data_r_reg[15]_0\(3),
      R => \^sr\(0)
    );
\rx_data_r_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(4),
      Q => \rx_data_r_reg[15]_0\(4),
      R => \^sr\(0)
    );
\rx_data_r_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(5),
      Q => \rx_data_r_reg[15]_0\(5),
      R => \^sr\(0)
    );
\rx_data_r_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(6),
      Q => \rx_data_r_reg[15]_0\(6),
      R => \^sr\(0)
    );
\rx_data_r_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(7),
      Q => \rx_data_r_reg[15]_0\(7),
      R => \^sr\(0)
    );
\rx_data_r_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(8),
      Q => \rx_data_r_reg[15]_0\(8),
      R => \^sr\(0)
    );
\rx_data_r_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_data_r_reg[0]_1\(0),
      D => rx_sr(9),
      Q => \rx_data_r_reg[15]_0\(9),
      R => \^sr\(0)
    );
\rx_sr_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => miso,
      Q => rx_sr(0),
      R => \^sr\(0)
    );
\rx_sr_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(9),
      Q => rx_sr(10),
      R => \^sr\(0)
    );
\rx_sr_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(10),
      Q => rx_sr(11),
      R => \^sr\(0)
    );
\rx_sr_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(11),
      Q => rx_sr(12),
      R => \^sr\(0)
    );
\rx_sr_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(12),
      Q => rx_sr(13),
      R => \^sr\(0)
    );
\rx_sr_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(13),
      Q => rx_sr(14),
      R => \^sr\(0)
    );
\rx_sr_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(14),
      Q => rx_sr(15),
      R => \^sr\(0)
    );
\rx_sr_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(0),
      Q => rx_sr(1),
      R => \^sr\(0)
    );
\rx_sr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(1),
      Q => rx_sr(2),
      R => \^sr\(0)
    );
\rx_sr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(2),
      Q => rx_sr(3),
      R => \^sr\(0)
    );
\rx_sr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(3),
      Q => rx_sr(4),
      R => \^sr\(0)
    );
\rx_sr_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(4),
      Q => rx_sr(5),
      R => \^sr\(0)
    );
\rx_sr_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(5),
      Q => rx_sr(6),
      R => \^sr\(0)
    );
\rx_sr_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(6),
      Q => rx_sr(7),
      R => \^sr\(0)
    );
\rx_sr_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(7),
      Q => rx_sr(8),
      R => \^sr\(0)
    );
\rx_sr_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \rx_sr_reg[15]_0\(0),
      D => rx_sr(8),
      Q => rx_sr(9),
      R => \^sr\(0)
    );
sclk_r_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \rx_data_r_reg[0]_0\,
      I1 => s00_axi_aresetn,
      O => \^sr\(0)
    );
\tx_sr_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(0),
      Q => Q(0),
      R => \^sr\(0)
    );
\tx_sr_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(10),
      Q => Q(10),
      R => \^sr\(0)
    );
\tx_sr_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(11),
      Q => Q(11),
      R => \^sr\(0)
    );
\tx_sr_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(12),
      Q => Q(12),
      R => \^sr\(0)
    );
\tx_sr_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(13),
      Q => Q(13),
      R => \^sr\(0)
    );
\tx_sr_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(14),
      Q => Q(14),
      R => \^sr\(0)
    );
\tx_sr_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(15),
      Q => p_1_in,
      R => \^sr\(0)
    );
\tx_sr_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(1),
      Q => Q(1),
      R => \^sr\(0)
    );
\tx_sr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(2),
      Q => Q(2),
      R => \^sr\(0)
    );
\tx_sr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(3),
      Q => Q(3),
      R => \^sr\(0)
    );
\tx_sr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(4),
      Q => Q(4),
      R => \^sr\(0)
    );
\tx_sr_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(5),
      Q => Q(5),
      R => \^sr\(0)
    );
\tx_sr_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(6),
      Q => Q(6),
      R => \^sr\(0)
    );
\tx_sr_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(7),
      Q => Q(7),
      R => \^sr\(0)
    );
\tx_sr_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(8),
      Q => Q(8),
      R => \^sr\(0)
    );
\tx_sr_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => E(0),
      D => D(9),
      Q => Q(9),
      R => \^sr\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_master is
  port (
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    mosi : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    sclk : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 0 to 0 );
    latch_rx_r_reg : out STD_LOGIC;
    \rx_data_r_reg[15]\ : out STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    done_latched_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rx_data_r_reg[0]\ : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    p_4_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    start : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \tx_sr_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    rd_idx : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \axi_rdata_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \axi_rdata_reg[0]_0\ : in STD_LOGIC;
    done_latched_reg_0 : in STD_LOGIC;
    miso : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_master : entity is "spi_master";
end design_1_spi_controller_0_0_spi_master;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_master is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal assert_cs : STD_LOGIC;
  signal clk_div_en : STD_LOGIC;
  signal \^cs_n\ : STD_LOGIC;
  signal fall_en_r : STD_LOGIC;
  signal p_2_in : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal rise_en : STD_LOGIC;
  signal u_spi_clk_div_n_0 : STD_LOGIC;
  signal u_spi_clk_div_n_2 : STD_LOGIC;
  signal u_spi_fsm_n_4 : STD_LOGIC;
  signal u_spi_fsm_n_5 : STD_LOGIC;
  signal u_spi_fsm_n_7 : STD_LOGIC;
  signal u_spi_shift_reg_n_10 : STD_LOGIC;
  signal u_spi_shift_reg_n_11 : STD_LOGIC;
  signal u_spi_shift_reg_n_12 : STD_LOGIC;
  signal u_spi_shift_reg_n_13 : STD_LOGIC;
  signal u_spi_shift_reg_n_14 : STD_LOGIC;
  signal u_spi_shift_reg_n_15 : STD_LOGIC;
  signal u_spi_shift_reg_n_16 : STD_LOGIC;
  signal u_spi_shift_reg_n_2 : STD_LOGIC;
  signal u_spi_shift_reg_n_3 : STD_LOGIC;
  signal u_spi_shift_reg_n_4 : STD_LOGIC;
  signal u_spi_shift_reg_n_5 : STD_LOGIC;
  signal u_spi_shift_reg_n_6 : STD_LOGIC;
  signal u_spi_shift_reg_n_7 : STD_LOGIC;
  signal u_spi_shift_reg_n_8 : STD_LOGIC;
  signal u_spi_shift_reg_n_9 : STD_LOGIC;
begin
  E(0) <= \^e\(0);
  SR(0) <= \^sr\(0);
  cs_n <= \^cs_n\;
u_spi_clk_div: entity work.design_1_spi_controller_0_0_spi_clk_div
     port map (
      CO(0) => u_spi_clk_div_n_0,
      Q(7 downto 0) => Q(7 downto 0),
      SR(0) => u_spi_fsm_n_4,
      clk_div_en => clk_div_en,
      fall_en_r => fall_en_r,
      rise_en_r_reg_0 => u_spi_clk_div_n_2,
      rise_en_r_reg_1 => \rx_data_r_reg[0]\,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn
    );
u_spi_cs_ctrl: entity work.design_1_spi_controller_0_0_spi_cs_ctrl
     port map (
      cs_n => \^cs_n\,
      cs_n_r_reg_0 => u_spi_fsm_n_5,
      s00_axi_aclk => s00_axi_aclk
    );
u_spi_fsm: entity work.design_1_spi_controller_0_0_spi_fsm
     port map (
      CO(0) => u_spi_clk_div_n_0,
      D(15 downto 0) => p_2_in(15 downto 0),
      E(0) => \^e\(0),
      Q(14) => u_spi_shift_reg_n_2,
      Q(13) => u_spi_shift_reg_n_3,
      Q(12) => u_spi_shift_reg_n_4,
      Q(11) => u_spi_shift_reg_n_5,
      Q(10) => u_spi_shift_reg_n_6,
      Q(9) => u_spi_shift_reg_n_7,
      Q(8) => u_spi_shift_reg_n_8,
      Q(7) => u_spi_shift_reg_n_9,
      Q(6) => u_spi_shift_reg_n_10,
      Q(5) => u_spi_shift_reg_n_11,
      Q(4) => u_spi_shift_reg_n_12,
      Q(3) => u_spi_shift_reg_n_13,
      Q(2) => u_spi_shift_reg_n_14,
      Q(1) => u_spi_shift_reg_n_15,
      Q(0) => u_spi_shift_reg_n_16,
      SR(0) => \^sr\(0),
      assert_cs => assert_cs,
      \axi_araddr_reg[2]\(0) => D(0),
      \axi_rdata_reg[0]\(0) => \axi_rdata_reg[0]\(0),
      \axi_rdata_reg[0]_0\ => \axi_rdata_reg[0]_0\,
      clk_div_en => clk_div_en,
      clk_div_en_r_reg_0(0) => u_spi_fsm_n_4,
      clk_div_en_r_reg_1(0) => rise_en,
      clk_div_en_r_reg_2(0) => u_spi_fsm_n_7,
      cs_n => \^cs_n\,
      cs_n_r_reg => \rx_data_r_reg[0]\,
      done_latched_reg => done_latched_reg_0,
      done_latched_reg_0(0) => done_latched_reg(0),
      fall_en_r => fall_en_r,
      latch_rx_r_reg_0 => latch_rx_r_reg,
      p_4_in(0) => p_4_in(0),
      rd_idx(2 downto 0) => rd_idx(2 downto 0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      sclk => sclk,
      sclk_r_reg_0 => u_spi_clk_div_n_2,
      start => start,
      sw_rst_reg => u_spi_fsm_n_5,
      \tx_sr_reg[15]\(15 downto 0) => \tx_sr_reg[15]\(15 downto 0)
    );
u_spi_shift_reg: entity work.design_1_spi_controller_0_0_spi_shift_reg
     port map (
      D(15 downto 0) => p_2_in(15 downto 0),
      E(0) => u_spi_fsm_n_7,
      Q(14) => u_spi_shift_reg_n_2,
      Q(13) => u_spi_shift_reg_n_3,
      Q(12) => u_spi_shift_reg_n_4,
      Q(11) => u_spi_shift_reg_n_5,
      Q(10) => u_spi_shift_reg_n_6,
      Q(9) => u_spi_shift_reg_n_7,
      Q(8) => u_spi_shift_reg_n_8,
      Q(7) => u_spi_shift_reg_n_9,
      Q(6) => u_spi_shift_reg_n_10,
      Q(5) => u_spi_shift_reg_n_11,
      Q(4) => u_spi_shift_reg_n_12,
      Q(3) => u_spi_shift_reg_n_13,
      Q(2) => u_spi_shift_reg_n_14,
      Q(1) => u_spi_shift_reg_n_15,
      Q(0) => u_spi_shift_reg_n_16,
      SR(0) => \^sr\(0),
      assert_cs => assert_cs,
      clk_div_en => clk_div_en,
      fall_en_r => fall_en_r,
      miso => miso,
      mosi => mosi,
      \rx_data_r_reg[0]_0\ => \rx_data_r_reg[0]\,
      \rx_data_r_reg[0]_1\(0) => \^e\(0),
      \rx_data_r_reg[15]_0\(15 downto 0) => \rx_data_r_reg[15]\(15 downto 0),
      \rx_sr_reg[15]_0\(0) => rise_en,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    cs_n : out STD_LOGIC;
    axi_rvalid_reg_0 : out STD_LOGIC;
    mosi : out STD_LOGIC;
    sclk : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    miso : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI : entity is "spi_controller_v1_0_S00_AXI";
end design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI is
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal \axi_awaddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal axi_awready_i_1_n_0 : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal \axi_rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal \^axi_rvalid_reg_0\ : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal clk_div : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal clk_div_0 : STD_LOGIC;
  signal data1 : STD_LOGIC_VECTOR ( 1 to 1 );
  signal done : STD_LOGIC;
  signal done_d : STD_LOGIC;
  signal done_latched_i_2_n_0 : STD_LOGIC;
  signal p_4_in : STD_LOGIC_VECTOR ( 1 to 1 );
  signal rd_idx : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal reg_data_out : STD_LOGIC_VECTOR ( 30 downto 0 );
  signal rx_data_latched : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal rx_data_r : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal slv_reg_rden : STD_LOGIC;
  signal \slv_reg_wren__2\ : STD_LOGIC;
  signal spi_en_i_1_n_0 : STD_LOGIC;
  signal spi_en_i_2_n_0 : STD_LOGIC;
  signal start : STD_LOGIC;
  signal start_i_1_n_0 : STD_LOGIC;
  signal sw_rst_i_1_n_0 : STD_LOGIC;
  signal sw_rst_i_2_n_0 : STD_LOGIC;
  signal sw_rst_reg_n_0 : STD_LOGIC;
  signal tx_data : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \tx_data[15]_i_1_n_0\ : STD_LOGIC;
  signal \tx_data[7]_i_1_n_0\ : STD_LOGIC;
  signal u_spi_master_n_0 : STD_LOGIC;
  signal u_spi_master_n_6 : STD_LOGIC;
  signal wr_idx : STD_LOGIC_VECTOR ( 2 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \axi_araddr[4]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of axi_awready_i_2 : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \axi_rdata[30]_i_2\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \axi_rdata[9]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \clk_div[7]_i_2\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of sw_rst_i_2 : label is "soft_lutpair18";
begin
  S_AXI_ARREADY <= \^s_axi_arready\;
  S_AXI_AWREADY <= \^s_axi_awready\;
  S_AXI_WREADY <= \^s_axi_wready\;
  axi_rvalid_reg_0 <= \^axi_rvalid_reg_0\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF0F8888FFFF8888"
    )
        port map (
      I0 => s00_axi_bready,
      I1 => \^s00_axi_bvalid\,
      I2 => s00_axi_wvalid,
      I3 => \^s_axi_awready\,
      I4 => aw_en_reg_n_0,
      I5 => s00_axi_awvalid,
      O => aw_en_i_1_n_0
    );
aw_en_reg: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => aw_en_i_1_n_0,
      Q => aw_en_reg_n_0,
      S => axi_awready_i_1_n_0
    );
\axi_araddr[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(0),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => rd_idx(0),
      O => \axi_araddr[2]_i_1_n_0\
    );
\axi_araddr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(1),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => rd_idx(1),
      O => \axi_araddr[3]_i_1_n_0\
    );
\axi_araddr[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(2),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => rd_idx(2),
      O => \axi_araddr[4]_i_1_n_0\
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[2]_i_1_n_0\,
      Q => rd_idx(0),
      R => axi_awready_i_1_n_0
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => rd_idx(1),
      R => axi_awready_i_1_n_0
    );
\axi_araddr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[4]_i_1_n_0\,
      Q => rd_idx(2),
      R => axi_awready_i_1_n_0
    );
axi_arready_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^s_axi_arready\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_arready0,
      Q => \^s_axi_arready\,
      R => axi_awready_i_1_n_0
    );
\axi_awaddr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => s00_axi_awvalid,
      I2 => aw_en_reg_n_0,
      I3 => \^s_axi_awready\,
      I4 => s00_axi_wvalid,
      I5 => wr_idx(0),
      O => \axi_awaddr[2]_i_1_n_0\
    );
\axi_awaddr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => s00_axi_awvalid,
      I2 => aw_en_reg_n_0,
      I3 => \^s_axi_awready\,
      I4 => s00_axi_wvalid,
      I5 => wr_idx(1),
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => s00_axi_awaddr(2),
      I1 => s00_axi_awvalid,
      I2 => aw_en_reg_n_0,
      I3 => \^s_axi_awready\,
      I4 => s00_axi_wvalid,
      I5 => wr_idx(2),
      O => \axi_awaddr[4]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => wr_idx(0),
      R => axi_awready_i_1_n_0
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => wr_idx(1),
      R => axi_awready_i_1_n_0
    );
\axi_awaddr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[4]_i_1_n_0\,
      Q => wr_idx(2),
      R => axi_awready_i_1_n_0
    );
axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => axi_awready_i_1_n_0
    );
axi_awready_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => aw_en_reg_n_0,
      I2 => \^s_axi_awready\,
      I3 => s00_axi_wvalid,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready0,
      Q => \^s_axi_awready\,
      R => axi_awready_i_1_n_0
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7444444444444444"
    )
        port map (
      I0 => s00_axi_bready,
      I1 => \^s00_axi_bvalid\,
      I2 => s00_axi_wvalid,
      I3 => s00_axi_awvalid,
      I4 => \^s_axi_wready\,
      I5 => \^s_axi_awready\,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s00_axi_bvalid\,
      R => axi_awready_i_1_n_0
    );
\axi_rdata[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0A0C0000"
    )
        port map (
      I0 => clk_div(0),
      I1 => tx_data(0),
      I2 => rd_idx(0),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      O => \axi_rdata[0]_i_2_n_0\
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00AC0000"
    )
        port map (
      I0 => rx_data_latched(10),
      I1 => tx_data(10),
      I2 => rd_idx(0),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      O => reg_data_out(10)
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0C000A0F"
    )
        port map (
      I0 => tx_data(11),
      I1 => rx_data_latched(11),
      I2 => rd_idx(1),
      I3 => rd_idx(2),
      I4 => rd_idx(0),
      O => reg_data_out(11)
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00AC0000"
    )
        port map (
      I0 => rx_data_latched(12),
      I1 => tx_data(12),
      I2 => rd_idx(0),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      O => reg_data_out(12)
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0C000A0F"
    )
        port map (
      I0 => tx_data(13),
      I1 => rx_data_latched(13),
      I2 => rd_idx(1),
      I3 => rd_idx(2),
      I4 => rd_idx(0),
      O => reg_data_out(13)
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00AC0000"
    )
        port map (
      I0 => rx_data_latched(14),
      I1 => tx_data(14),
      I2 => rd_idx(0),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      O => reg_data_out(14)
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0C000A0F"
    )
        port map (
      I0 => tx_data(15),
      I1 => rx_data_latched(15),
      I2 => rd_idx(1),
      I3 => rd_idx(2),
      I4 => rd_idx(0),
      O => reg_data_out(15)
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BAEAAAEABAAAAAAA"
    )
        port map (
      I0 => \axi_rdata[1]_i_2_n_0\,
      I1 => rd_idx(0),
      I2 => rd_idx(2),
      I3 => rd_idx(1),
      I4 => clk_div(1),
      I5 => rx_data_latched(1),
      O => reg_data_out(1)
    );
\axi_rdata[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000CAF0F000CA00F"
    )
        port map (
      I0 => data1(1),
      I1 => tx_data(1),
      I2 => rd_idx(0),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      I5 => p_4_in(1),
      O => \axi_rdata[1]_i_2_n_0\
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F00000CCAA0000"
    )
        port map (
      I0 => tx_data(2),
      I1 => clk_div(2),
      I2 => rx_data_latched(2),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      I5 => rd_idx(0),
      O => reg_data_out(2)
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => s00_axi_arvalid,
      I2 => \^axi_rvalid_reg_0\,
      O => slv_reg_rden
    );
\axi_rdata[30]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => rd_idx(0),
      I1 => rd_idx(1),
      I2 => rd_idx(2),
      O => reg_data_out(30)
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0CAF000F0CA0000F"
    )
        port map (
      I0 => rx_data_latched(3),
      I1 => clk_div(3),
      I2 => rd_idx(0),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      I5 => tx_data(3),
      O => reg_data_out(3)
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F00000CCAA0000"
    )
        port map (
      I0 => tx_data(4),
      I1 => clk_div(4),
      I2 => rx_data_latched(4),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      I5 => rd_idx(0),
      O => reg_data_out(4)
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0CAF000F0CA0000F"
    )
        port map (
      I0 => rx_data_latched(5),
      I1 => clk_div(5),
      I2 => rd_idx(0),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      I5 => tx_data(5),
      O => reg_data_out(5)
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00F00000CCAA0000"
    )
        port map (
      I0 => tx_data(6),
      I1 => clk_div(6),
      I2 => rx_data_latched(6),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      I5 => rd_idx(0),
      O => reg_data_out(6)
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0CAF000F0CA0000F"
    )
        port map (
      I0 => rx_data_latched(7),
      I1 => clk_div(7),
      I2 => rd_idx(0),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      I5 => tx_data(7),
      O => reg_data_out(7)
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00AC0000"
    )
        port map (
      I0 => rx_data_latched(8),
      I1 => tx_data(8),
      I2 => rd_idx(0),
      I3 => rd_idx(1),
      I4 => rd_idx(2),
      O => reg_data_out(8)
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0C000A0F"
    )
        port map (
      I0 => tx_data(9),
      I1 => rx_data_latched(9),
      I2 => rd_idx(1),
      I3 => rd_idx(2),
      I4 => rd_idx(0),
      O => reg_data_out(9)
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(0),
      Q => s00_axi_rdata(0),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(10),
      Q => s00_axi_rdata(10),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(11),
      Q => s00_axi_rdata(11),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(12),
      Q => s00_axi_rdata(12),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(13),
      Q => s00_axi_rdata(13),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(14),
      Q => s00_axi_rdata(14),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(15),
      Q => s00_axi_rdata(15),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(1),
      Q => s00_axi_rdata(1),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(2),
      Q => s00_axi_rdata(2),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(30),
      Q => s00_axi_rdata(16),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(3),
      Q => s00_axi_rdata(3),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(4),
      Q => s00_axi_rdata(4),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(5),
      Q => s00_axi_rdata(5),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(6),
      Q => s00_axi_rdata(6),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(7),
      Q => s00_axi_rdata(7),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(8),
      Q => s00_axi_rdata(8),
      R => axi_awready_i_1_n_0
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(9),
      Q => s00_axi_rdata(9),
      R => axi_awready_i_1_n_0
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7444"
    )
        port map (
      I0 => s00_axi_rready,
      I1 => \^axi_rvalid_reg_0\,
      I2 => s00_axi_arvalid,
      I3 => \^s_axi_arready\,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^axi_rvalid_reg_0\,
      R => axi_awready_i_1_n_0
    );
axi_wready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0800"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => aw_en_reg_n_0,
      I2 => \^s_axi_wready\,
      I3 => s00_axi_wvalid,
      O => axi_wready0
    );
axi_wready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_wready0,
      Q => \^s_axi_wready\,
      R => axi_awready_i_1_n_0
    );
\clk_div[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => s00_axi_wstrb(0),
      I1 => wr_idx(0),
      I2 => wr_idx(1),
      I3 => wr_idx(2),
      I4 => \slv_reg_wren__2\,
      O => clk_div_0
    );
\clk_div[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_awvalid,
      I2 => \^s_axi_wready\,
      I3 => \^s_axi_awready\,
      O => \slv_reg_wren__2\
    );
\clk_div_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => clk_div_0,
      D => s00_axi_wdata(0),
      Q => clk_div(0),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => clk_div_0,
      D => s00_axi_wdata(1),
      Q => clk_div(1),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => clk_div_0,
      D => s00_axi_wdata(2),
      Q => clk_div(2),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => clk_div_0,
      D => s00_axi_wdata(3),
      Q => clk_div(3),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => clk_div_0,
      D => s00_axi_wdata(4),
      Q => clk_div(4),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => clk_div_0,
      D => s00_axi_wdata(5),
      Q => clk_div(5),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => clk_div_0,
      D => s00_axi_wdata(6),
      Q => clk_div(6),
      R => axi_awready_i_1_n_0
    );
\clk_div_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => clk_div_0,
      D => s00_axi_wdata(7),
      Q => clk_div(7),
      R => axi_awready_i_1_n_0
    );
done_d_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => done,
      Q => done_d,
      R => u_spi_master_n_0
    );
done_latched_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1000000000000000"
    )
        port map (
      I0 => rd_idx(2),
      I1 => \^axi_rvalid_reg_0\,
      I2 => rd_idx(0),
      I3 => rd_idx(1),
      I4 => \^s_axi_arready\,
      I5 => s00_axi_arvalid,
      O => done_latched_i_2_n_0
    );
done_latched_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => u_spi_master_n_6,
      Q => data1(1),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(0),
      Q => rx_data_latched(0),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(10),
      Q => rx_data_latched(10),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(11),
      Q => rx_data_latched(11),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(12),
      Q => rx_data_latched(12),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(13),
      Q => rx_data_latched(13),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(14),
      Q => rx_data_latched(14),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(15),
      Q => rx_data_latched(15),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(1),
      Q => rx_data_latched(1),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(2),
      Q => rx_data_latched(2),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(3),
      Q => rx_data_latched(3),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(4),
      Q => rx_data_latched(4),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(5),
      Q => rx_data_latched(5),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(6),
      Q => rx_data_latched(6),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(7),
      Q => rx_data_latched(7),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(8),
      Q => rx_data_latched(8),
      R => u_spi_master_n_0
    );
\rx_data_latched_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => done_d,
      D => rx_data_r(9),
      Q => rx_data_latched(9),
      R => u_spi_master_n_0
    );
spi_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBFFFFF00800000"
    )
        port map (
      I0 => s00_axi_wdata(1),
      I1 => spi_en_i_2_n_0,
      I2 => wr_idx(1),
      I3 => wr_idx(2),
      I4 => \slv_reg_wren__2\,
      I5 => p_4_in(1),
      O => spi_en_i_1_n_0
    );
spi_en_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s00_axi_wstrb(0),
      I1 => wr_idx(0),
      O => spi_en_i_2_n_0
    );
spi_en_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => spi_en_i_1_n_0,
      Q => p_4_in(1),
      R => axi_awready_i_1_n_0
    );
start_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000000000000000"
    )
        port map (
      I0 => spi_en_i_2_n_0,
      I1 => wr_idx(2),
      I2 => s00_axi_wdata(0),
      I3 => wr_idx(1),
      I4 => \slv_reg_wren__2\,
      I5 => s00_axi_aresetn,
      O => start_i_1_n_0
    );
start_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => start_i_1_n_0,
      Q => start,
      R => '0'
    );
sw_rst_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000080000"
    )
        port map (
      I0 => s00_axi_wdata(0),
      I1 => s00_axi_wstrb(0),
      I2 => wr_idx(2),
      I3 => wr_idx(1),
      I4 => wr_idx(0),
      I5 => sw_rst_i_2_n_0,
      O => sw_rst_i_1_n_0
    );
sw_rst_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => s00_axi_aresetn,
      I1 => \^s_axi_awready\,
      I2 => \^s_axi_wready\,
      I3 => s00_axi_awvalid,
      I4 => s00_axi_wvalid,
      O => sw_rst_i_2_n_0
    );
sw_rst_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => sw_rst_i_1_n_0,
      Q => sw_rst_reg_n_0,
      R => '0'
    );
\tx_data[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => wr_idx(2),
      I1 => s00_axi_wstrb(1),
      I2 => wr_idx(0),
      I3 => wr_idx(1),
      I4 => \slv_reg_wren__2\,
      O => \tx_data[15]_i_1_n_0\
    );
\tx_data[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00200000"
    )
        port map (
      I0 => s00_axi_wstrb(0),
      I1 => wr_idx(0),
      I2 => wr_idx(2),
      I3 => wr_idx(1),
      I4 => \slv_reg_wren__2\,
      O => \tx_data[7]_i_1_n_0\
    );
\tx_data_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => tx_data(0),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => tx_data(10),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => tx_data(11),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => tx_data(12),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => tx_data(13),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => tx_data(14),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => tx_data(15),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => tx_data(1),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => tx_data(2),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => tx_data(3),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => tx_data(4),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => tx_data(5),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => tx_data(6),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => tx_data(7),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => tx_data(8),
      R => axi_awready_i_1_n_0
    );
\tx_data_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \tx_data[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => tx_data(9),
      R => axi_awready_i_1_n_0
    );
u_spi_master: entity work.design_1_spi_controller_0_0_spi_master
     port map (
      D(0) => reg_data_out(0),
      E(0) => done,
      Q(7 downto 0) => clk_div(7 downto 0),
      SR(0) => u_spi_master_n_0,
      \axi_rdata_reg[0]\(0) => rx_data_latched(0),
      \axi_rdata_reg[0]_0\ => \axi_rdata[0]_i_2_n_0\,
      cs_n => cs_n,
      done_latched_reg(0) => data1(1),
      done_latched_reg_0 => done_latched_i_2_n_0,
      latch_rx_r_reg => u_spi_master_n_6,
      miso => miso,
      mosi => mosi,
      p_4_in(0) => p_4_in(1),
      rd_idx(2 downto 0) => rd_idx(2 downto 0),
      \rx_data_r_reg[0]\ => sw_rst_reg_n_0,
      \rx_data_r_reg[15]\(15 downto 0) => rx_data_r(15 downto 0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      sclk => sclk,
      start => start,
      \tx_sr_reg[15]\(15 downto 0) => tx_data(15 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0_spi_controller_v1_0 is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 16 downto 0 );
    cs_n : out STD_LOGIC;
    axi_rvalid_reg : out STD_LOGIC;
    mosi : out STD_LOGIC;
    sclk : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 15 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    miso : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_spi_controller_0_0_spi_controller_v1_0 : entity is "spi_controller_v1_0";
end design_1_spi_controller_0_0_spi_controller_v1_0;

architecture STRUCTURE of design_1_spi_controller_0_0_spi_controller_v1_0 is
begin
spi_controller_v1_0_S00_AXI_inst: entity work.design_1_spi_controller_0_0_spi_controller_v1_0_S00_AXI
     port map (
      S_AXI_ARREADY => S_AXI_ARREADY,
      S_AXI_AWREADY => S_AXI_AWREADY,
      S_AXI_WREADY => S_AXI_WREADY,
      axi_rvalid_reg_0 => axi_rvalid_reg,
      cs_n => cs_n,
      miso => miso,
      mosi => mosi,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(2 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(2 downto 0),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(16 downto 0) => s00_axi_rdata(16 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(15 downto 0) => s00_axi_wdata(15 downto 0),
      s00_axi_wstrb(1 downto 0) => s00_axi_wstrb(1 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_spi_controller_0_0 is
  port (
    sclk : out STD_LOGIC;
    cs_n : out STD_LOGIC;
    mosi : out STD_LOGIC;
    miso : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_spi_controller_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_spi_controller_0_0 : entity is "design_1_spi_controller_0_0,spi_controller_v1_0,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_spi_controller_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_spi_controller_0_0 : entity is "package_project";
  attribute x_core_info : string;
  attribute x_core_info of design_1_spi_controller_0_0 : entity is "spi_controller_v1_0,Vivado 2023.1";
end design_1_spi_controller_0_0;

architecture STRUCTURE of design_1_spi_controller_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^s00_axi_rdata\ : STD_LOGIC_VECTOR ( 28 downto 0 );
  attribute x_interface_info : string;
  attribute x_interface_info of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 s00_axi_aclk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of s00_axi_aclk : signal is "XIL_INTERFACENAME s00_axi_aclk, ASSOCIATED_BUSIF s00_axi, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 s00_axi_aresetn RST";
  attribute x_interface_parameter of s00_axi_aresetn : signal is "XIL_INTERFACENAME s00_axi_aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 s00_axi ARREADY";
  attribute x_interface_info of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 s00_axi ARVALID";
  attribute x_interface_info of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 s00_axi AWREADY";
  attribute x_interface_info of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 s00_axi AWVALID";
  attribute x_interface_info of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 s00_axi BREADY";
  attribute x_interface_info of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 s00_axi BVALID";
  attribute x_interface_info of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 s00_axi RREADY";
  attribute x_interface_info of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 s00_axi RVALID";
  attribute x_interface_info of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 s00_axi WREADY";
  attribute x_interface_info of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 s00_axi WVALID";
  attribute x_interface_info of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 s00_axi ARADDR";
  attribute x_interface_info of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 s00_axi ARPROT";
  attribute x_interface_info of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 s00_axi AWADDR";
  attribute x_interface_parameter of s00_axi_awaddr : signal is "XIL_INTERFACENAME s00_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 4, NUM_WRITE_THREADS 4, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 s00_axi AWPROT";
  attribute x_interface_info of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 s00_axi BRESP";
  attribute x_interface_info of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 s00_axi RDATA";
  attribute x_interface_info of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 s00_axi RRESP";
  attribute x_interface_info of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 s00_axi WDATA";
  attribute x_interface_info of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 s00_axi WSTRB";
begin
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rdata(31) <= \<const0>\;
  s00_axi_rdata(30) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(29) <= \<const0>\;
  s00_axi_rdata(28) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(27) <= \<const0>\;
  s00_axi_rdata(26) <= \<const0>\;
  s00_axi_rdata(25) <= \^s00_axi_rdata\(28);
  s00_axi_rdata(24) <= \<const0>\;
  s00_axi_rdata(23) <= \<const0>\;
  s00_axi_rdata(22) <= \<const0>\;
  s00_axi_rdata(21) <= \<const0>\;
  s00_axi_rdata(20) <= \<const0>\;
  s00_axi_rdata(19) <= \<const0>\;
  s00_axi_rdata(18) <= \<const0>\;
  s00_axi_rdata(17) <= \<const0>\;
  s00_axi_rdata(16) <= \<const0>\;
  s00_axi_rdata(15 downto 0) <= \^s00_axi_rdata\(15 downto 0);
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.design_1_spi_controller_0_0_spi_controller_v1_0
     port map (
      S_AXI_ARREADY => s00_axi_arready,
      S_AXI_AWREADY => s00_axi_awready,
      S_AXI_WREADY => s00_axi_wready,
      axi_rvalid_reg => s00_axi_rvalid,
      cs_n => cs_n,
      miso => miso,
      mosi => mosi,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(4 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(4 downto 2),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(16) => \^s00_axi_rdata\(28),
      s00_axi_rdata(15 downto 0) => \^s00_axi_rdata\(15 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_wdata(15 downto 0) => s00_axi_wdata(15 downto 0),
      s00_axi_wstrb(1 downto 0) => s00_axi_wstrb(1 downto 0),
      s00_axi_wvalid => s00_axi_wvalid,
      sclk => sclk
    );
end STRUCTURE;
