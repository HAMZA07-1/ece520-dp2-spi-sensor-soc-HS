------------------------------------------------------------------------------
-- Module: spi_master
-- Top-level SPI master (Mode 3, 16-bit, full duplex).
-- Structural only: signal declarations and submodule instances.
------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;

entity spi_master is
    port (
        sys_clk   : in  std_logic;
        sys_rst_n : in  std_logic;
        spi_en    : in  std_logic;
        clk_div   : in  std_logic_vector(7 downto 0);
        start     : in  std_logic;
        tx_data   : in  std_logic_vector(15 downto 0);
        miso      : in  std_logic;
        cs_n      : out std_logic;
        sclk      : out std_logic;
        mosi      : out std_logic;
        rx_data   : out std_logic_vector(15 downto 0);
        busy      : out std_logic;
        done      : out std_logic
    );
end entity spi_master;

architecture structural of spi_master is
    signal fall_en     : std_logic;
    signal rise_en     : std_logic;
    signal clk_div_en  : std_logic;
    signal load        : std_logic;
    signal latch_rx    : std_logic;
    signal assert_cs   : std_logic;
    signal deassert_cs : std_logic;
begin

    u_spi_clk_div : entity work.spi_clk_div
        port map (
            sys_clk   => sys_clk,
            sys_rst_n => sys_rst_n,
            clk_div   => clk_div,
            en        => clk_div_en,
            fall_en   => fall_en,
            rise_en   => rise_en
        );

    u_spi_shift_reg : entity work.spi_shift_reg
        port map (
            sys_clk   => sys_clk,
            sys_rst_n => sys_rst_n,
            fall_en   => fall_en,
            rise_en   => rise_en,
            load      => load,
            tx_data   => tx_data,
            miso      => miso,
            latch_rx  => latch_rx,
            mosi      => mosi,
            rx_data   => rx_data
        );

    u_spi_cs_ctrl : entity work.spi_cs_ctrl
        port map (
            sys_clk     => sys_clk,
            sys_rst_n   => sys_rst_n,
            assert_cs   => assert_cs,
            deassert_cs => deassert_cs,
            cs_n        => cs_n
        );

    u_spi_fsm : entity work.spi_fsm
        port map (
            sys_clk     => sys_clk,
            sys_rst_n   => sys_rst_n,
            spi_en      => spi_en,
            start       => start,
            fall_en     => fall_en,
            rise_en     => rise_en,
            sclk        => sclk,
            clk_div_en  => clk_div_en,
            load        => load,
            latch_rx    => latch_rx,
            assert_cs   => assert_cs,
            deassert_cs => deassert_cs,
            busy        => busy,
            done        => done
        );

end architecture structural;
