----------------------------------------------------------------------------------
-- ECE 520/L - Design Project Part 2
-- Testbench : tb_spi_controller_v1_0
--
-- AXI4-Lite testbench for the SPI Controller IP. A behavioral model of the
-- PMOD ALS (TI ADC081S021) drives MISO with a known 16-bit frame.
--
-- Checks (Section 4 of the handout):
--   T1  FPGA_REV_REG reads the expected revision value
--   T2  CLK_DIV write 0x06 / read-back
--   T3  TX = 0x0000, CTRL = 0x3 -> STATUS.BUSY = 1
--   T4  Known MISO pattern -> wait for BUSY to deassert -> RX matches frame
--   T5  STATUS read twice: DONE = 1 then DONE = 0
--   T6  CTRL bit 0 (START) reads back as 0 after writing START = 1
--   T7  SPI_EN = 0 + START = 1 does not start a transfer (BUSY = 0, cs_n = 1)
--   T8  SW_RST clears DONE and RX_DATA, keeps CLK_DIV and SPI_EN
--   T9  Reserved bits of every register read back as 0
--   T10 (extra) SCLK period = 2 * (CLK_DIV + 1) * T_clk
--
-- Plain VHDL-93, works in the Vivado simulator with default settings.
-- Run with "run all" - the simulation stops by itself.
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_spi_controller_v1_0 is
end tb_spi_controller_v1_0;

architecture sim of tb_spi_controller_v1_0 is

    constant CLK_PERIOD : time    := 20 ns;          -- 50 MHz (FCLK_CLK0)
    constant DATA_W     : integer := 32;
    constant ADDR_W     : integer := 5;

    -- Must match FPGA_REV_VALUE in spi_controller_v1_0_S00_AXI.vhd
    -- (Section 3.1 says 0x5200_AAAA, Section 4 says 0x5200_0006 - ask your instructor)
    constant FPGA_REV   : std_logic_vector(31 downto 0) := x"5200AAAA";

    -- Register offsets
    constant FPGA_REV_REG    : std_logic_vector(ADDR_W-1 downto 0) := "00000"; -- 0x00
    constant SW_RST_REG      : std_logic_vector(ADDR_W-1 downto 0) := "00100"; -- 0x04
    constant SPI_CTRL_REG    : std_logic_vector(ADDR_W-1 downto 0) := "01000"; -- 0x08
    constant SPI_STATUS_REG  : std_logic_vector(ADDR_W-1 downto 0) := "01100"; -- 0x0C
    constant SPI_TX_REG      : std_logic_vector(ADDR_W-1 downto 0) := "10000"; -- 0x10
    constant SPI_RX_REG      : std_logic_vector(ADDR_W-1 downto 0) := "10100"; -- 0x14
    constant SPI_CLK_DIV_REG : std_logic_vector(ADDR_W-1 downto 0) := "11000"; -- 0x18

    -- ADC081S021 frame: 3 leading zeros, 8-bit result, trailing zeros
    constant LIGHT_VALUE : std_logic_vector(7 downto 0)  := x"A5";
    constant MISO_FRAME  : std_logic_vector(15 downto 0) := "000" & LIGHT_VALUE & "00000"; -- 0x14A0

    -- DUT signals
    signal aclk     : std_logic := '0';
    signal aresetn  : std_logic := '0';
    signal awaddr   : std_logic_vector(ADDR_W-1 downto 0) := (others => '0');
    signal awprot   : std_logic_vector(2 downto 0) := "000";
    signal awvalid  : std_logic := '0';
    signal awready  : std_logic;
    signal wdata    : std_logic_vector(DATA_W-1 downto 0) := (others => '0');
    signal wstrb    : std_logic_vector(DATA_W/8-1 downto 0) := (others => '1');
    signal wvalid   : std_logic := '0';
    signal wready   : std_logic;
    signal bresp    : std_logic_vector(1 downto 0);
    signal bvalid   : std_logic;
    signal bready   : std_logic := '0';
    signal araddr   : std_logic_vector(ADDR_W-1 downto 0) := (others => '0');
    signal arprot   : std_logic_vector(2 downto 0) := "000";
    signal arvalid  : std_logic := '0';
    signal arready  : std_logic;
    signal rdata    : std_logic_vector(DATA_W-1 downto 0);
    signal rresp    : std_logic_vector(1 downto 0);
    signal rvalid   : std_logic;
    signal rready   : std_logic := '0';

    signal sclk, cs_n, mosi, miso : std_logic;

    -- ADC model
    signal adc_frame : std_logic_vector(15 downto 0) := MISO_FRAME;
    signal adc_shift : std_logic_vector(15 downto 0) := (others => '0');
    signal adc_out   : std_logic := '0';

    -- Monitors
    signal cs_fall_count : integer := 0;     -- transfers started
    signal cs_rise_count : integer := 0;     -- transfers finished
    signal sim_done      : boolean := false;

    -- Hex string helper (VHDL-93 has no to_hstring)
    function to_hex (v : std_logic_vector) return string is
        constant HEX   : string(1 to 16) := "0123456789ABCDEF";
        constant N     : integer := (v'length + 3) / 4;
        variable padded: std_logic_vector(N*4-1 downto 0) := (others => '0');
        variable res   : string(1 to N);
        variable nib   : integer;
    begin
        padded(v'length-1 downto 0) := v;
        for i in 0 to N-1 loop
            if is_x(padded(N*4-1-4*i downto N*4-4-4*i)) then
                res(i+1) := 'X';
            else
                nib := to_integer(unsigned(padded(N*4-1-4*i downto N*4-4-4*i)));
                res(i+1) := HEX(nib + 1);
            end if;
        end loop;
        return res;
    end function;

begin

    -- 50 MHz clock
    aclk <= not aclk after CLK_PERIOD/2 when not sim_done else '0';

    dut : entity work.spi_controller_v1_0
        generic map (
            C_S00_AXI_DATA_WIDTH => DATA_W,
            C_S00_AXI_ADDR_WIDTH => ADDR_W
        )
        port map (
            sclk => sclk, cs_n => cs_n, mosi => mosi, miso => miso,
            s00_axi_aclk    => aclk,    s00_axi_aresetn => aresetn,
            s00_axi_awaddr  => awaddr,  s00_axi_awprot  => awprot,
            s00_axi_awvalid => awvalid, s00_axi_awready => awready,
            s00_axi_wdata   => wdata,   s00_axi_wstrb   => wstrb,
            s00_axi_wvalid  => wvalid,  s00_axi_wready  => wready,
            s00_axi_bresp   => bresp,   s00_axi_bvalid  => bvalid,
            s00_axi_bready  => bready,
            s00_axi_araddr  => araddr,  s00_axi_arprot  => arprot,
            s00_axi_arvalid => arvalid, s00_axi_arready => arready,
            s00_axi_rdata   => rdata,   s00_axi_rresp   => rresp,
            s00_axi_rvalid  => rvalid,  s00_axi_rready  => rready
        );

    ------------------------------------------------------------------
    -- PMOD ALS / ADC081S021 model (SPI Mode 3 master: SCLK idles high)
    ------------------------------------------------------------------
    adc_model : process (cs_n, sclk)
    begin
        if falling_edge(cs_n) then
            adc_shift <= adc_frame;
            adc_out   <= '0';
        elsif falling_edge(sclk) and cs_n = '0' then
            -- ADC puts the next bit on SDO at each SCLK falling edge;
            -- the master (Mode 3) samples it on the following rising edge
            adc_out   <= adc_shift(15);
            adc_shift <= adc_shift(14 downto 0) & '0';
        end if;
    end process;

    miso <= '0' when cs_n = '1' else adc_out;

    cs_monitor : process (cs_n)
    begin
        if falling_edge(cs_n) then
            cs_fall_count <= cs_fall_count + 1;
        elsif rising_edge(cs_n) then
            cs_rise_count <= cs_rise_count + 1;
        end if;
    end process;

    ------------------------------------------------------------------
    -- Test sequence
    ------------------------------------------------------------------
    stim : process
        variable pass_count : integer := 0;
        variable fail_count : integer := 0;
        variable rd         : std_logic_vector(31 downto 0);
        variable cs_before  : integer;
        variable t1, t2     : time;

        procedure check (name : in string;
                         got  : in std_logic_vector;
                         exp  : in std_logic_vector) is
        begin
            if got = exp then
                pass_count := pass_count + 1;
                report "[PASS] " & name & " : got 0x" & to_hex(got) severity note;
            else
                fail_count := fail_count + 1;
                report "[FAIL] " & name & " : got 0x" & to_hex(got) &
                       ", expected 0x" & to_hex(exp) severity error;
            end if;
        end procedure;

        procedure check_bit (name : in string; got : in std_logic; exp : in std_logic) is
        begin
            if got = exp then
                pass_count := pass_count + 1;
                report "[PASS] " & name & " : got " & std_logic'image(got) severity note;
            else
                fail_count := fail_count + 1;
                report "[FAIL] " & name & " : got " & std_logic'image(got) &
                       ", expected " & std_logic'image(exp) severity error;
            end if;
        end procedure;

        procedure check_int (name : in string; got : in integer; exp : in integer) is
        begin
            if got = exp then
                pass_count := pass_count + 1;
                report "[PASS] " & name & " : got " & integer'image(got) severity note;
            else
                fail_count := fail_count + 1;
                report "[FAIL] " & name & " : got " & integer'image(got) &
                       ", expected " & integer'image(exp) severity error;
            end if;
        end procedure;

        -- AXI4-Lite write
        procedure axi_write (addr : in std_logic_vector(ADDR_W-1 downto 0);
                             data : in std_logic_vector(31 downto 0)) is
        begin
            wait until falling_edge(aclk);
            awaddr  <= addr;  awvalid <= '1';
            wdata   <= data;  wstrb   <= "1111"; wvalid <= '1';
            bready  <= '1';
            wait until falling_edge(aclk);
            while not (awready = '1' and wready = '1') loop
                wait until falling_edge(aclk);
            end loop;
            wait until falling_edge(aclk);
            awvalid <= '0';  wvalid <= '0';
            while bvalid /= '1' loop
                wait until falling_edge(aclk);
            end loop;
            assert bresp = "00" report "BRESP not OKAY" severity warning;
            wait until falling_edge(aclk);
            bready  <= '0';
        end procedure;

        -- AXI4-Lite read
        procedure axi_read (addr : in  std_logic_vector(ADDR_W-1 downto 0);
                            data : out std_logic_vector(31 downto 0)) is
        begin
            wait until falling_edge(aclk);
            araddr  <= addr;  arvalid <= '1';
            rready  <= '1';
            wait until falling_edge(aclk);
            while arready /= '1' loop
                wait until falling_edge(aclk);
            end loop;
            wait until falling_edge(aclk);
            arvalid <= '0';
            while rvalid /= '1' loop
                wait until falling_edge(aclk);
            end loop;
            data := rdata;
            assert rresp = "00" report "RRESP not OKAY" severity warning;
            wait until falling_edge(aclk);
            rready  <= '0';
        end procedure;

        -- Wait until the transfer that is running (or about to start) finishes
        procedure wait_transfer_done (rise_before : in integer) is
            variable t : integer := 0;
        begin
            while cs_rise_count <= rise_before and t < 100000 loop
                wait until rising_edge(aclk);
                t := t + 1;
            end loop;
            if t >= 100000 then
                fail_count := fail_count + 1;
                report "[FAIL] transfer did not finish" severity error;
            end if;
            for i in 1 to 4 loop                  -- BUSY drops 1 cycle after cs_n
                wait until rising_edge(aclk);
            end loop;
        end procedure;

        procedure wait_clks (n : in integer) is
        begin
            for i in 1 to n loop
                wait until rising_edge(aclk);
            end loop;
        end procedure;

        variable rise_before : integer;

    begin
        report "==============================================" severity note;
        report " tb_spi_controller_v1_0 : AXI-Lite SPI test" severity note;
        report "==============================================" severity note;

        aresetn <= '0';
        wait_clks(10);
        aresetn <= '1';
        wait_clks(5);

        -- ---- T1: FPGA revision ---------------------------------------
        axi_read(FPGA_REV_REG, rd);
        check("T1  FPGA_REV_REG", rd, FPGA_REV);

        -- ---- T2: CLK_DIV write / read-back ---------------------------
        axi_write(SPI_CLK_DIV_REG, x"00000006");
        axi_read (SPI_CLK_DIV_REG, rd);
        check("T2  SPI_CLK_DIV_REG = 0x06", rd, x"00000006");

        -- ---- T3: start a transfer, BUSY = 1 --------------------------
        rise_before := cs_rise_count;
        axi_write(SPI_TX_REG,   x"00000000");
        axi_write(SPI_CTRL_REG, x"00000003");          -- SPI_EN = 1, START = 1
        axi_read (SPI_STATUS_REG, rd);
        check_bit("T3  STATUS.BUSY = 1 during transfer", rd(0), '1');

        -- ---- T6: START reads back as 0 -------------------------------
        axi_read(SPI_CTRL_REG, rd);
        check("T6  SPI_CTRL_REG (START reads 0, SPI_EN = 1)", rd, x"00000002");

        -- ---- T10: SCLK period ----------------------------------------
        wait until rising_edge(sclk); t1 := now;
        wait until rising_edge(sclk); t2 := now;
        check_int("T10 SCLK period in ns for CLK_DIV = 6", (t2 - t1) / 1 ns,
                  2 * (6 + 1) * (CLK_PERIOD / 1 ns));

        -- ---- T4: wait for BUSY low -----------------------------------
        wait_transfer_done(rise_before);

        -- ---- T5: DONE = 1 then DONE = 0 ------------------------------
        axi_read(SPI_STATUS_REG, rd);
        check("T5a STATUS after transfer (DONE=1, BUSY=0)", rd, x"00000002");
        axi_read(SPI_STATUS_REG, rd);
        check("T5b STATUS second read (DONE cleared)", rd, x"00000000");

        -- ---- T4: RX check --------------------------------------------
        axi_read(SPI_RX_REG, rd);
        check("T4  SPI_RX_REG = known MISO frame", rd, x"0000" & MISO_FRAME);
        check("T4  extracted light value (RX>>5)&0xFF", rd(12 downto 5), LIGHT_VALUE);

        -- ---- T7: SPI_EN = 0 + START = 1 -> no transfer ----------------
        axi_write(SPI_CTRL_REG, x"00000000");          -- disable
        cs_before := cs_fall_count;
        axi_write(SPI_CTRL_REG, x"00000001");          -- SPI_EN = 0, START = 1
        wait_clks(500);
        axi_read(SPI_STATUS_REG, rd);
        check_bit("T7  STATUS.BUSY = 0 with SPI_EN = 0", rd(0), '0');
        check_int("T7  no cs_n falling edge", cs_fall_count - cs_before, 0);
        check_bit("T7  cs_n level", cs_n, '1');

        -- ---- T8: SW reset --------------------------------------------
        adc_frame   <= x"1FE0";                        -- light value 0xFF
        rise_before := cs_rise_count;
        axi_write(SPI_CTRL_REG, x"00000003");          -- new transfer
        wait_transfer_done(rise_before);               -- do NOT read STATUS yet
        axi_read(SPI_RX_REG, rd);
        check("T8  RX before SW_RST (0x1FE0)", rd, x"00001FE0");
        axi_write(SW_RST_REG, x"00000001");
        wait_clks(5);
        axi_read(SPI_STATUS_REG, rd);
        check("T8  DONE cleared by SW_RST", rd, x"00000000");
        axi_read(SPI_RX_REG, rd);
        check("T8  RX_DATA cleared by SW_RST", rd, x"00000000");
        axi_read(SPI_CLK_DIV_REG, rd);
        check("T8  CLK_DIV kept after SW_RST", rd, x"00000006");
        axi_read(SPI_CTRL_REG, rd);
        check("T8  SPI_EN kept after SW_RST", rd, x"00000002");
        axi_read(SW_RST_REG, rd);
        check("T8  SW_RST_REG reads back 0", rd, x"00000000");

        -- ---- T9: reserved bits read as 0 -----------------------------
        axi_write(SPI_CTRL_REG,    x"FFFFFFFE");       -- SPI_EN = 1, START = 0
        axi_write(SPI_TX_REG,      x"FFFFFFFF");
        axi_write(SPI_CLK_DIV_REG, x"FFFFFFFF");
        axi_write(SW_RST_REG,      x"FFFFFFFE");       -- reserved bits only, no reset
        axi_read(SW_RST_REG, rd);      check("T9  SW_RST_REG reserved = 0",      rd, x"00000000");
        axi_read(SPI_CTRL_REG, rd);    check("T9  SPI_CTRL_REG reserved = 0",    rd, x"00000002");
        axi_read(SPI_STATUS_REG, rd);  check("T9  SPI_STATUS_REG reserved = 0",  rd(31 downto 2), (29 downto 0 => '0'));
        axi_read(SPI_TX_REG, rd);      check("T9  SPI_TX_REG reserved = 0",      rd, x"0000FFFF");
        axi_read(SPI_RX_REG, rd);      check("T9  SPI_RX_REG reserved = 0",      rd(31 downto 16), x"0000");
        axi_read(SPI_CLK_DIV_REG, rd); check("T9  SPI_CLK_DIV_REG reserved = 0", rd, x"000000FF");
        axi_write(FPGA_REV_REG, x"12345678");          -- RO: must be ignored
        axi_read(FPGA_REV_REG, rd);    check("T9  FPGA_REV_REG is read-only",    rd, FPGA_REV);
        axi_write(SPI_CLK_DIV_REG, x"00000006");       -- restore a legal divider

        -- ---- Summary -------------------------------------------------
        wait_clks(10);
        report "==============================================" severity note;
        report " RESULT: " & integer'image(pass_count) & " passed, " &
               integer'image(fail_count) & " failed" severity note;
        if fail_count = 0 then
            report " *** ALL TESTS PASSED ***" severity note;
        else
            report " *** SOME TESTS FAILED ***" severity error;
        end if;
        report "==============================================" severity note;

        sim_done <= true;                              -- stops the clock -> sim ends
        wait;
    end process;

    -- Global timeout: stops a hung simulation after 1 ms. It is disabled
    -- once the test sequence finishes so the run ends right after the summary.
    watchdog : process
    begin
        for i in 1 to 1000 loop
            wait for 1 us;
            exit when sim_done;
        end loop;
        assert sim_done report "[FAIL] Global timeout" severity failure;
        wait;
    end process;

end sim;
