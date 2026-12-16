------------------------------------------------------------------------------
-- Module: spi_clk_div
-- Generates single-cycle fall_en / rise_en enable pulses in the sys_clk
-- domain. Each counter wrap marks one SCLK half period of (clk_div + 1)
-- sys_clk cycles. The first pulse after en is asserted is always fall_en.
--
--   SCLK frequency = sys_clk / (2 * (clk_div + 1))
------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity spi_clk_div is
    port (
        sys_clk   : in  std_logic;
        sys_rst_n : in  std_logic;                     -- active-low synchronous reset
        clk_div   : in  std_logic_vector(7 downto 0);
        en        : in  std_logic;
        fall_en   : out std_logic;
        rise_en   : out std_logic
    );
end entity spi_clk_div;

architecture rtl of spi_clk_div is
    signal cnt       : unsigned(7 downto 0) := (others => '0');
    signal phase     : std_logic := '0';
    signal fall_en_r : std_logic := '0';
    signal rise_en_r : std_logic := '0';
begin

    process (sys_clk)
    begin
        if rising_edge(sys_clk) then
            if sys_rst_n = '0' or en = '0' then
                -- Reset, or divider disabled: clear counter, phase and pulses
                cnt       <= (others => '0');
                phase     <= '0';
                fall_en_r <= '0';
                rise_en_r <= '0';
            elsif cnt >= unsigned(clk_div) then
                -- Wrap: one SCLK half period has elapsed
                cnt       <= (others => '0');
                phase     <= not phase;
                fall_en_r <= not phase;   -- phase = 0 -> falling edge
                rise_en_r <= phase;       -- phase = 1 -> rising edge
            else
                cnt       <= cnt + 1;
                fall_en_r <= '0';
                rise_en_r <= '0';
            end if;
        end if;
    end process;

    -- Gate with en so no pulse can appear while the divider is disabled,
    -- including the cycle in which en is first deasserted.
    fall_en <= fall_en_r and en;
    rise_en <= rise_en_r and en;

end architecture rtl;
