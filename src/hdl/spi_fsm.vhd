------------------------------------------------------------------------------
-- Module: spi_fsm
-- Sequencer for a 16-bit SPI Mode 3 transfer.
--   IDLE     : sclk = 1, busy = 0, clk_div_en = 0. Waits for start & spi_en.
--   TRANSFER : busy = 1, clk_div_en = 1. sclk -> 0 on fall_en, -> 1 on
--              rise_en. load and assert_cs are high on the first cycle only.
--              After the 16th rise_en, latch_rx is asserted -> DONE.
--   DONE     : one cycle. sclk = 1, busy = 1, clk_div_en = 0, done = 1,
--              deassert_cs = 1. Returns to IDLE.
-- All outputs are registered.
------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity spi_fsm is
    port (
        sys_clk     : in  std_logic;
        sys_rst_n   : in  std_logic;   -- active-low synchronous reset
        spi_en      : in  std_logic;
        start       : in  std_logic;
        fall_en     : in  std_logic;
        rise_en     : in  std_logic;
        sclk        : out std_logic;
        clk_div_en  : out std_logic;
        load        : out std_logic;
        latch_rx    : out std_logic;
        assert_cs   : out std_logic;
        deassert_cs : out std_logic;
        busy        : out std_logic;
        done        : out std_logic
    );
end entity spi_fsm;

architecture rtl of spi_fsm is
    type state_t is (ST_IDLE, ST_TRANSFER, ST_DONE);
    signal state   : state_t := ST_IDLE;
    signal bit_cnt : unsigned(4 downto 0) := (others => '0');

    -- Registered outputs
    signal sclk_r        : std_logic := '1';
    signal clk_div_en_r  : std_logic := '0';
    signal load_r        : std_logic := '0';
    signal latch_rx_r    : std_logic := '0';
    signal assert_cs_r   : std_logic := '0';
    signal deassert_cs_r : std_logic := '0';
    signal busy_r        : std_logic := '0';
    signal done_r        : std_logic := '0';
begin

    process (sys_clk)
    begin
        if rising_edge(sys_clk) then
            if sys_rst_n = '0' then
                state         <= ST_IDLE;
                bit_cnt       <= (others => '0');
                sclk_r        <= '1';
                clk_div_en_r  <= '0';
                load_r        <= '0';
                latch_rx_r    <= '0';
                assert_cs_r   <= '0';
                deassert_cs_r <= '0';
                busy_r        <= '0';
                done_r        <= '0';
            else
                -- Single-cycle pulse defaults
                load_r        <= '0';
                latch_rx_r    <= '0';
                assert_cs_r   <= '0';
                deassert_cs_r <= '0';
                done_r        <= '0';

                case state is
                    when ST_IDLE =>
                        sclk_r       <= '1';
                        busy_r       <= '0';
                        clk_div_en_r <= '0';
                        if start = '1' and spi_en = '1' then
                            state        <= ST_TRANSFER;
                            bit_cnt      <= (others => '0');
                            load_r       <= '1';   -- high on 1st TRANSFER cycle
                            assert_cs_r  <= '1';   -- high on 1st TRANSFER cycle
                            busy_r       <= '1';
                            clk_div_en_r <= '1';
                        end if;

                    when ST_TRANSFER =>
                        busy_r       <= '1';
                        clk_div_en_r <= '1';
                        if fall_en = '1' then
                            sclk_r <= '0';
                        end if;
                        if rise_en = '1' then
                            sclk_r  <= '1';
                            bit_cnt <= bit_cnt + 1;
                            if bit_cnt = 15 then
                                -- 16th rising edge: counter reaches 16
                                state         <= ST_DONE;
                                latch_rx_r    <= '1';
                                done_r        <= '1';
                                deassert_cs_r <= '1';
                                clk_div_en_r  <= '0';
                            end if;
                        end if;

                    when ST_DONE =>
                        sclk_r       <= '1';
                        clk_div_en_r <= '0';
                        busy_r       <= '0';   -- low once back in IDLE
                        state        <= ST_IDLE;
                end case;
            end if;
        end if;
    end process;

    sclk        <= sclk_r;
    clk_div_en  <= clk_div_en_r;
    load        <= load_r;
    latch_rx    <= latch_rx_r;
    assert_cs   <= assert_cs_r;
    deassert_cs <= deassert_cs_r;
    busy        <= busy_r;
    done        <= done_r;

end architecture rtl;
