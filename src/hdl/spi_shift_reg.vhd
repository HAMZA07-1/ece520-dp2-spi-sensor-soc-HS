------------------------------------------------------------------------------
-- Module: spi_shift_reg
-- 16-bit full-duplex shift register for SPI Mode 3.
--   - MOSI: MSB first, updated on fall_en
--   - MISO: sampled into the LSB on rise_en (shift left)
--   - rx_data: captured from the receive shift register on latch_rx
------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity spi_shift_reg is
    port (
        sys_clk   : in  std_logic;
        sys_rst_n : in  std_logic;                      -- active-low synchronous reset
        fall_en   : in  std_logic;
        rise_en   : in  std_logic;
        load      : in  std_logic;
        tx_data   : in  std_logic_vector(15 downto 0);
        miso      : in  std_logic;
        latch_rx  : in  std_logic;
        mosi      : out std_logic;
        rx_data   : out std_logic_vector(15 downto 0)
    );
end entity spi_shift_reg;

architecture rtl of spi_shift_reg is
    signal tx_sr     : std_logic_vector(15 downto 0) := (others => '0');
    signal rx_sr     : std_logic_vector(15 downto 0) := (others => '0');
    signal mosi_r    : std_logic := '0';
    signal rx_data_r : std_logic_vector(15 downto 0) := (others => '0');
begin

    -- Transmit path (load has priority over fall_en)
    tx_proc : process (sys_clk)
    begin
        if rising_edge(sys_clk) then
            if sys_rst_n = '0' then
                tx_sr  <= (others => '0');
                mosi_r <= '0';
            elsif load = '1' then
                tx_sr  <= tx_data;
            elsif fall_en = '1' then
                mosi_r <= tx_sr(15);
                tx_sr  <= tx_sr(14 downto 0) & '0';
            end if;
        end if;
    end process;

    -- Receive path
    rx_proc : process (sys_clk)
    begin
        if rising_edge(sys_clk) then
            if sys_rst_n = '0' then
                rx_sr <= (others => '0');
            elsif rise_en = '1' then
                rx_sr <= rx_sr(14 downto 0) & miso;
            end if;
        end if;
    end process;

    -- Receive latch
    latch_proc : process (sys_clk)
    begin
        if rising_edge(sys_clk) then
            if sys_rst_n = '0' then
                rx_data_r <= (others => '0');
            elsif latch_rx = '1' then
                rx_data_r <= rx_sr;
            end if;
        end if;
    end process;

    mosi    <= mosi_r;
    rx_data <= rx_data_r;

end architecture rtl;
