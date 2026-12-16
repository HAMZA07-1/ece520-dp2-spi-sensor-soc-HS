----------------------------------------------------------------------------------
-- ECE 520/L - Design Project Part 2
-- Entity : spi_controller_v1_0_S00_AXI   (AXI Register Block)
--
-- AXI4-Lite slave with 7 memory-mapped registers that controls spi_master.
--
--   Offset  Index  Name              Fields
--   0x00    0      FPGA_REV_REG      [31:0] RO  FPGA_REV_VALUE
--   0x04    1      SW_RST_REG        [0]    WO  SW_RST (self-clearing)
--   0x08    2      SPI_CTRL_REG      [1]    RW  SPI_EN, [0] WO START (self-clearing)
--   0x0C    3      SPI_STATUS_REG    [1]    RO  DONE (clear-on-read), [0] RO BUSY
--   0x10    4      SPI_TX_REG        [15:0] RW  TX_DATA
--   0x14    5      SPI_RX_REG        [15:0] RO  RX_DATA
--   0x18    6      SPI_CLK_DIV_REG   [7:0]  RW  CLK_DIV
--   Reserved / unused bits always read back as 0.
--
-- IP wizard settings: AXI4-Lite, Slave, 32-bit data, 7 registers
-- (C_S_AXI_ADDR_WIDTH = 5). This file replaces the generated one.
----------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity spi_controller_v1_0_S00_AXI is
    generic (
        C_S_AXI_DATA_WIDTH : integer := 32;
        C_S_AXI_ADDR_WIDTH : integer := 5
    );
    port (
        -- ---------------- User ports ----------------
        sclk          : out std_logic;
        cs_n          : out std_logic;
        mosi          : out std_logic;
        miso          : in  std_logic;
        -- ---------------- AXI4-Lite slave ----------------
        S_AXI_ACLK    : in  std_logic;
        S_AXI_ARESETN : in  std_logic;
        S_AXI_AWADDR  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
        S_AXI_AWPROT  : in  std_logic_vector(2 downto 0);
        S_AXI_AWVALID : in  std_logic;
        S_AXI_AWREADY : out std_logic;
        S_AXI_WDATA   : in  std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
        S_AXI_WSTRB   : in  std_logic_vector((C_S_AXI_DATA_WIDTH/8)-1 downto 0);
        S_AXI_WVALID  : in  std_logic;
        S_AXI_WREADY  : out std_logic;
        S_AXI_BRESP   : out std_logic_vector(1 downto 0);
        S_AXI_BVALID  : out std_logic;
        S_AXI_BREADY  : in  std_logic;
        S_AXI_ARADDR  : in  std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0);
        S_AXI_ARPROT  : in  std_logic_vector(2 downto 0);
        S_AXI_ARVALID : in  std_logic;
        S_AXI_ARREADY : out std_logic;
        S_AXI_RDATA   : out std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
        S_AXI_RRESP   : out std_logic_vector(1 downto 0);
        S_AXI_RVALID  : out std_logic;
        S_AXI_RREADY  : in  std_logic
    );
end spi_controller_v1_0_S00_AXI;

architecture rtl of spi_controller_v1_0_S00_AXI is

    -- Value returned by FPGA_REV_REG (Section 3.1 of the handout).
    -- Section 4 mentions 0x5200_0006 instead: change it here (and in the TB) if needed.
    constant FPGA_REV_VALUE : std_logic_vector(31 downto 0) := x"5200AAAA";

    -- ADDR_LSB = 2 for 32-bit data; OPT_MEM_ADDR_BITS = 2 -> 8 word slots (7 used)
    constant ADDR_LSB          : integer := (C_S_AXI_DATA_WIDTH/32) + 1;
    constant OPT_MEM_ADDR_BITS : integer := 2;

    constant IDX_FPGA_REV : std_logic_vector(2 downto 0) := "000";
    constant IDX_SW_RST   : std_logic_vector(2 downto 0) := "001";
    constant IDX_CTRL     : std_logic_vector(2 downto 0) := "010";
    constant IDX_STATUS   : std_logic_vector(2 downto 0) := "011";
    constant IDX_TX       : std_logic_vector(2 downto 0) := "100";
    constant IDX_RX       : std_logic_vector(2 downto 0) := "101";
    constant IDX_CLK_DIV  : std_logic_vector(2 downto 0) := "110";

    -- AXI4-Lite signals
    signal axi_awaddr   : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');
    signal axi_awready  : std_logic := '0';
    signal axi_wready   : std_logic := '0';
    signal axi_bresp    : std_logic_vector(1 downto 0) := "00";
    signal axi_bvalid   : std_logic := '0';
    signal axi_araddr   : std_logic_vector(C_S_AXI_ADDR_WIDTH-1 downto 0) := (others => '0');
    signal axi_arready  : std_logic := '0';
    signal axi_rdata    : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0) := (others => '0');
    signal axi_rresp    : std_logic_vector(1 downto 0) := "00";
    signal axi_rvalid   : std_logic := '0';
    signal aw_en        : std_logic := '1';

    signal slv_reg_rden : std_logic;
    signal slv_reg_wren : std_logic;
    signal reg_data_out : std_logic_vector(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal wr_idx       : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);
    signal rd_idx       : std_logic_vector(OPT_MEM_ADDR_BITS downto 0);

    -- Internal signals required by Section 2
    signal spi_en          : std_logic := '0';                         -- SPI_CTRL_REG[1]
    signal clk_div         : std_logic_vector(7 downto 0)  := (others => '0'); -- SPI_CLK_DIV_REG[7:0]
    signal start           : std_logic := '0';                         -- self-clearing
    signal sw_rst          : std_logic := '0';                         -- self-clearing
    signal spi_rst_n       : std_logic;                                -- reset for spi_master
    signal tx_data         : std_logic_vector(15 downto 0) := (others => '0'); -- SPI_TX_REG[15:0]
    signal busy            : std_logic;                                -- STATUS[0]
    signal done            : std_logic;                                -- pulse from spi_master
    signal done_latched    : std_logic := '0';                         -- STATUS[1]
    signal rx_data_wire    : std_logic_vector(15 downto 0);
    signal rx_data_latched : std_logic_vector(15 downto 0) := (others => '0'); -- SPI_RX_REG
    signal done_d          : std_logic := '0';  -- done delayed 1 cycle (rx_data of the
                                                -- Part 1 spi_master is valid 1 cycle after done)

begin

    -- I/O connections
    S_AXI_AWREADY <= axi_awready;
    S_AXI_WREADY  <= axi_wready;
    S_AXI_BRESP   <= axi_bresp;
    S_AXI_BVALID  <= axi_bvalid;
    S_AXI_ARREADY <= axi_arready;
    S_AXI_RDATA   <= axi_rdata;
    S_AXI_RRESP   <= axi_rresp;
    S_AXI_RVALID  <= axi_rvalid;

    spi_rst_n <= S_AXI_ARESETN and (not sw_rst);

    wr_idx <= axi_awaddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);
    rd_idx <= axi_araddr(ADDR_LSB + OPT_MEM_ADDR_BITS downto ADDR_LSB);

    ------------------------------------------------------------------
    -- Write address ready / address latch
    ------------------------------------------------------------------
    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_awready <= '0';
                aw_en       <= '1';
                axi_awaddr  <= (others => '0');
            else
                if axi_awready = '0' and S_AXI_AWVALID = '1' and S_AXI_WVALID = '1' and aw_en = '1' then
                    axi_awready <= '1';
                    aw_en       <= '0';
                    axi_awaddr  <= S_AXI_AWADDR;
                elsif S_AXI_BREADY = '1' and axi_bvalid = '1' then
                    aw_en       <= '1';
                    axi_awready <= '0';
                else
                    axi_awready <= '0';
                end if;
            end if;
        end if;
    end process;

    ------------------------------------------------------------------
    -- Write data ready
    ------------------------------------------------------------------
    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_wready <= '0';
            else
                if axi_wready = '0' and S_AXI_WVALID = '1' and S_AXI_AWVALID = '1' and aw_en = '1' then
                    axi_wready <= '1';
                else
                    axi_wready <= '0';
                end if;
            end if;
        end if;
    end process;

    slv_reg_wren <= axi_wready and S_AXI_WVALID and axi_awready and S_AXI_AWVALID;

    ------------------------------------------------------------------
    -- Register write logic (incl. self-clearing START and SW_RST)
    -- AXI reset clears everything; sw_rst does NOT touch these registers.
    ------------------------------------------------------------------
    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                spi_en  <= '0';
                clk_div <= (others => '0');
                start   <= '0';
                sw_rst  <= '0';
                tx_data <= (others => '0');
            else
                -- self-clearing pulses: high for exactly one S_AXI_ACLK cycle
                start  <= '0';
                sw_rst <= '0';

                if slv_reg_wren = '1' then
                    case wr_idx is
                        when IDX_SW_RST =>
                            if S_AXI_WSTRB(0) = '1' then
                                sw_rst <= S_AXI_WDATA(0);
                            end if;
                        when IDX_CTRL =>
                            if S_AXI_WSTRB(0) = '1' then
                                spi_en <= S_AXI_WDATA(1);
                                start  <= S_AXI_WDATA(0);
                            end if;
                        when IDX_TX =>
                            if S_AXI_WSTRB(0) = '1' then
                                tx_data(7 downto 0)  <= S_AXI_WDATA(7 downto 0);
                            end if;
                            if S_AXI_WSTRB(1) = '1' then
                                tx_data(15 downto 8) <= S_AXI_WDATA(15 downto 8);
                            end if;
                        when IDX_CLK_DIV =>
                            if S_AXI_WSTRB(0) = '1' then
                                clk_div <= S_AXI_WDATA(7 downto 0);
                            end if;
                        when others =>
                            null;   -- FPGA_REV, STATUS, RX are read-only
                    end case;
                end if;
            end if;
        end if;
    end process;

    ------------------------------------------------------------------
    -- Write response
    ------------------------------------------------------------------
    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_bvalid <= '0';
                axi_bresp  <= "00";
            else
                if axi_awready = '1' and S_AXI_AWVALID = '1' and axi_bvalid = '0'
                   and axi_wready = '1' and S_AXI_WVALID = '1' then
                    axi_bvalid <= '1';
                    axi_bresp  <= "00";          -- OKAY
                elsif S_AXI_BREADY = '1' and axi_bvalid = '1' then
                    axi_bvalid <= '0';
                end if;
            end if;
        end if;
    end process;

    ------------------------------------------------------------------
    -- Read address ready / address latch
    ------------------------------------------------------------------
    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_arready <= '0';
                axi_araddr  <= (others => '0');
            else
                if axi_arready = '0' and S_AXI_ARVALID = '1' then
                    axi_arready <= '1';
                    axi_araddr  <= S_AXI_ARADDR;
                else
                    axi_arready <= '0';
                end if;
            end if;
        end if;
    end process;

    ------------------------------------------------------------------
    -- Read valid / response
    ------------------------------------------------------------------
    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_rvalid <= '0';
                axi_rresp  <= "00";
            else
                if axi_arready = '1' and S_AXI_ARVALID = '1' and axi_rvalid = '0' then
                    axi_rvalid <= '1';
                    axi_rresp  <= "00";          -- OKAY
                elsif axi_rvalid = '1' and S_AXI_RREADY = '1' then
                    axi_rvalid <= '0';
                end if;
            end if;
        end if;
    end process;

    slv_reg_rden <= axi_arready and S_AXI_ARVALID and (not axi_rvalid);

    ------------------------------------------------------------------
    -- Read mux - reserved bits return 0
    ------------------------------------------------------------------
    process (rd_idx, spi_en, done_latched, busy, tx_data, rx_data_latched, clk_div)
    begin
        reg_data_out <= (others => '0');
        case rd_idx is
            when IDX_FPGA_REV =>
                reg_data_out <= FPGA_REV_VALUE;
            when IDX_SW_RST =>
                null;                                       -- WO, reads 0
            when IDX_CTRL =>
                reg_data_out(1) <= spi_en;                  -- START reads 0
            when IDX_STATUS =>
                reg_data_out(1) <= done_latched;
                reg_data_out(0) <= busy;
            when IDX_TX =>
                reg_data_out(15 downto 0) <= tx_data;
            when IDX_RX =>
                reg_data_out(15 downto 0) <= rx_data_latched;
            when IDX_CLK_DIV =>
                reg_data_out(7 downto 0) <= clk_div;
            when others =>
                null;
        end case;
    end process;

    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                axi_rdata <= (others => '0');
            elsif slv_reg_rden = '1' then
                axi_rdata <= reg_data_out;
            end if;
        end if;
    end process;

    ------------------------------------------------------------------
    -- DONE / RX_DATA latching
    --   done_latched : set on done pulse (priority) | clear on STATUS read
    --   rx_data_latched : captured one cycle after done, because the Part 1
    --   spi_master registers rx_data on its latch_rx pulse (same cycle as done)
    --   so the new frame appears on rx_data_wire one clock later.
    --   Both are cleared by sw_rst. Software never sees the gap: a STATUS
    --   read followed by an RX read takes many clock cycles.
    ------------------------------------------------------------------
    process (S_AXI_ACLK)
    begin
        if rising_edge(S_AXI_ACLK) then
            if S_AXI_ARESETN = '0' then
                done_latched    <= '0';
                done_d          <= '0';
                rx_data_latched <= (others => '0');
            elsif sw_rst = '1' then
                done_latched    <= '0';
                done_d          <= '0';
                rx_data_latched <= (others => '0');
            else
                done_d <= done;
                if done = '1' then
                    done_latched <= '1';
                elsif slv_reg_rden = '1' and rd_idx = IDX_STATUS then
                    done_latched <= '0';
                end if;
                if done_d = '1' then
                    rx_data_latched <= rx_data_wire;
                end if;
            end if;
        end if;
    end process;

    ------------------------------------------------------------------
    -- SPI master instance (Design Project Part 1, SPI Mode 3)
    ------------------------------------------------------------------
    u_spi_master : entity work.spi_master
        port map (
            sys_clk   => S_AXI_ACLK,
            sys_rst_n => spi_rst_n,
            start   => start,
            spi_en  => spi_en,
            clk_div => clk_div,
            tx_data => tx_data,
            rx_data => rx_data_wire,
            busy    => busy,
            done    => done,
            sclk    => sclk,
            cs_n    => cs_n,
            mosi    => mosi,
            miso    => miso
        );

end rtl;
