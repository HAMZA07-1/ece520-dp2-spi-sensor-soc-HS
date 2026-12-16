------------------------------------------------------------------------------
-- Module: spi_cs_ctrl
-- Active-low chip select. Driven low the cycle after assert_cs, high the
-- cycle after deassert_cs. deassert_cs wins if both arrive together.
------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;

entity spi_cs_ctrl is
    port (
        sys_clk     : in  std_logic;
        sys_rst_n   : in  std_logic;   -- active-low synchronous reset
        assert_cs   : in  std_logic;
        deassert_cs : in  std_logic;
        cs_n        : out std_logic
    );
end entity spi_cs_ctrl;

architecture rtl of spi_cs_ctrl is
    signal cs_n_r : std_logic := '1';
begin

    process (sys_clk)
    begin
        if rising_edge(sys_clk) then
            if sys_rst_n = '0' then
                cs_n_r <= '1';
            elsif deassert_cs = '1' then
                cs_n_r <= '1';           -- priority over assert_cs
            elsif assert_cs = '1' then
                cs_n_r <= '0';
            end if;
            -- otherwise hold
        end if;
    end process;

    cs_n <= cs_n_r;

end architecture rtl;
