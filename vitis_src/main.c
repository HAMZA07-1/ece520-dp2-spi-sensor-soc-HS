/******************************************************************************
 * ECE 520/L - Design Project Part 2 - SPI Sensor SoC Integration
 * Vitis application: menu-driven test of the custom AXI-Lite SPI Controller IP
 * reading a Digilent PMOD ALS (TI ADC081S021) on PMOD JA of the Zybo Z7.
 *
 * Serial terminal: 115200 baud, 8 data bits, no parity, 1 stop bit.
 ******************************************************************************/
#include <stdio.h>
#include "xil_io.h"
#include "xil_printf.h"
#include "xil_types.h"
#include "sleep.h"

/* ------------------------------------------------------------------------- */
/* Edit this line: your name must appear in the menu                         */
/* ------------------------------------------------------------------------- */
#define STUDENT_NAME      "Hamza (HS)"

/* Register definitions (verify base address in the Vivado Address Editor)  */
#define SPI_CTRL_BASE     0x43C00000
#define FPGA_REV_REG      0x00
#define SW_RST_REG        0x04
#define SPI_CTRL_REG      0x08
#define SPI_STATUS_REG    0x0C
#define SPI_TX_REG        0x10
#define SPI_RX_REG        0x14
#define SPI_CLK_DIV_REG   0x18

/* Bit fields */
#define SPI_CTRL_START    0x1u
#define SPI_CTRL_EN       0x2u
#define SPI_STATUS_BUSY   0x1u
#define SPI_STATUS_DONE   0x2u

#define SYS_CLK_HZ        50000000u   /* FCLK_CLK0 = 50 MHz */
#define CLK_DIV_MIN       0x06u       /* 3.57 MHz */
#define CLK_DIV_MAX       0x18u       /* 1.00 MHz */
#define CLK_DIV_DEFAULT   0x18u
#define POLL_TIMEOUT      100000u     /* status polls before giving up */
#define NUM_SAMPLES       16
#define SAMPLE_DELAY_US   100000u     /* ~100 ms between samples */

/* Supplied by the standalone BSP (reads one character from STDIN UART) */
extern char inbyte(void);

/* ------------------------------------------------------------------------- */
/* Register access helpers                                                   */
/* ------------------------------------------------------------------------- */
static inline u32 reg_read(u32 offset)
{
    return Xil_In32(SPI_CTRL_BASE + offset);
}

static inline void reg_write(u32 offset, u32 value)
{
    Xil_Out32(SPI_CTRL_BASE + offset, value);
}

static u32 sclk_hz(u32 clk_div)
{
    return SYS_CLK_HZ / (2u * (clk_div + 1u));
}

static void print_sclk(u32 clk_div)
{
    u32 hz = sclk_hz(clk_div);
    xil_printf("%d.%03d MHz", (int)(hz / 1000000u), (int)((hz % 1000000u) / 1000u));
}

/* ------------------------------------------------------------------------- */
/* Perform one 16-bit SPI transfer.                                          */
/* Keeps the current SPI_EN value (does not force it to 1).                  */
/* Returns 0 on success (raw frame in *rx), -1 on timeout.                   */
/* ------------------------------------------------------------------------- */
static int spi_transfer(u32 *rx)
{
    u32 ctrl, status;
    u32 timeout = POLL_TIMEOUT;

    reg_write(SPI_TX_REG, 0x0000);                       /* ADC ignores MOSI */
    ctrl = reg_read(SPI_CTRL_REG) & SPI_CTRL_EN;          /* keep SPI_EN */
    reg_write(SPI_CTRL_REG, ctrl | SPI_CTRL_START);       /* START (self-clears) */

    /* Poll until the transfer completes: BUSY clear and DONE latched.
     * If SPI_EN = 0 the transfer never starts, DONE never sets -> timeout. */
    do {
        status = reg_read(SPI_STATUS_REG);
        if (!(status & SPI_STATUS_BUSY) && (status & SPI_STATUS_DONE)) {
            *rx = reg_read(SPI_RX_REG) & 0xFFFFu;
            return 0;
        }
    } while (--timeout);

    return -1;
}

static u8 light_from_frame(u32 rx)
{
    return (u8)((rx >> 5) & 0xFFu);     /* ADC081S021 result in bits [12:5] */
}

/* ------------------------------------------------------------------------- */
/* Menu                                                                      */
/* ------------------------------------------------------------------------- */
static void print_menu(void)
{
    xil_printf("\r\n==========================================================\r\n");
    xil_printf(" ECE 520/L Design Project Part 2 - SPI Sensor SoC\r\n");
    xil_printf(" Student: %s\r\n", STUDENT_NAME);
    xil_printf(" PMOD ALS (ADC081S021) on PMOD JA | IP base 0x%08x\r\n", SPI_CTRL_BASE);
    xil_printf("==========================================================\r\n");
    xil_printf("  1 : Single SPI read (keeps current SPI_EN)\r\n");
    xil_printf("  2 : Enable SPI controller  (SPI_EN = 1)\r\n");
    xil_printf("  3 : Disable SPI controller (SPI_EN = 0)\r\n");
    xil_printf("  4 : Print all registers and current light level\r\n");
    xil_printf("  5 : Set CLK_DIV (hex, 0x06 - 0x18)\r\n");
    xil_printf("  6 : 16 reads, ~100 ms apart -> min / avg / max\r\n");
    xil_printf("  h : Show this menu\r\n");
    xil_printf("  r : Software reset (SW_RST)\r\n");
    xil_printf("----------------------------------------------------------\r\n");
}

/* '1' */
static void cmd_single_read(void)
{
    u32 rx;
    xil_printf("[1] Single SPI read...\r\n");
    if (spi_transfer(&rx) == 0) {
        xil_printf("    RX_DATA = 0x%04x  ->  light level = %d (0x%02x) / 255\r\n",
                   (unsigned)rx, light_from_frame(rx), light_from_frame(rx));
    } else {
        xil_printf("    ERROR: timeout waiting for transfer (is SPI_EN = 0? press '2')\r\n");
    }
}

/* '2' / '3' */
static void cmd_set_enable(int enable)
{
    reg_write(SPI_CTRL_REG, enable ? SPI_CTRL_EN : 0x0);
    xil_printf("[%c] SPI controller %s. SPI_CTRL_REG = 0x%08x\r\n",
               enable ? '2' : '3', enable ? "ENABLED" : "DISABLED",
               (unsigned)reg_read(SPI_CTRL_REG));
}

/* '4' */
static void cmd_dump_regs(void)
{
    u32 rev    = reg_read(FPGA_REV_REG);
    u32 swrst  = reg_read(SW_RST_REG);
    u32 ctrl   = reg_read(SPI_CTRL_REG);
    u32 status = reg_read(SPI_STATUS_REG);   /* note: this read clears DONE */
    u32 tx     = reg_read(SPI_TX_REG);
    u32 rx     = reg_read(SPI_RX_REG);
    u32 div    = reg_read(SPI_CLK_DIV_REG);

    xil_printf("[4] Register dump\r\n");
    xil_printf("    0x%02x FPGA_REV_REG    = 0x%08x\r\n", FPGA_REV_REG,    (unsigned)rev);
    xil_printf("    0x%02x SW_RST_REG      = 0x%08x\r\n", SW_RST_REG,      (unsigned)swrst);
    xil_printf("    0x%02x SPI_CTRL_REG    = 0x%08x  (SPI_EN=%d)\r\n", SPI_CTRL_REG,
               (unsigned)ctrl, (int)((ctrl >> 1) & 1u));
    xil_printf("    0x%02x SPI_STATUS_REG  = 0x%08x  (DONE=%d, BUSY=%d)\r\n", SPI_STATUS_REG,
               (unsigned)status, (int)((status >> 1) & 1u), (int)(status & 1u));
    xil_printf("    0x%02x SPI_TX_REG      = 0x%08x\r\n", SPI_TX_REG,      (unsigned)tx);
    xil_printf("    0x%02x SPI_RX_REG      = 0x%08x\r\n", SPI_RX_REG,      (unsigned)rx);
    xil_printf("    0x%02x SPI_CLK_DIV_REG = 0x%08x  (SCLK = ", SPI_CLK_DIV_REG, (unsigned)div);
    print_sclk(div & 0xFFu);
    xil_printf(")\r\n");
    xil_printf("    Current light level (from SPI_RX_REG) = %d (0x%02x) / 255\r\n",
               light_from_frame(rx), light_from_frame(rx));
}

/* Reads a hex number terminated by Enter. Returns -1 on bad input. */
static int read_hex(u32 *value)
{
    char c;
    int  digits = 0;
    int  got_char = 0;
    u32  v = 0;

    while (1) {
        c = inbyte();
        if (c == '\r' || c == '\n') {
            if (digits == 0 && !got_char) continue;   /* skip stray Enter */
            break;
        }
        got_char = 1;
        if (c == 0x08 || c == 0x7F) {           /* backspace */
            if (digits > 0) { v >>= 4; digits--; xil_printf("\b \b"); }
            continue;
        }
        xil_printf("%c", c);                    /* echo */
        if ((c == 'x' || c == 'X') && digits == 1 && v == 0) { digits = 0; continue; } /* "0x" */
        if      (c >= '0' && c <= '9') v = (v << 4) | (u32)(c - '0');
        else if (c >= 'a' && c <= 'f') v = (v << 4) | (u32)(c - 'a' + 10);
        else if (c >= 'A' && c <= 'F') v = (v << 4) | (u32)(c - 'A' + 10);
        else { xil_printf("\r\n"); return -1; }
        if (++digits > 8) { xil_printf("\r\n"); return -1; }
    }
    xil_printf("\r\n");
    if (digits == 0) return -1;
    *value = v;
    return 0;
}

/* '5' */
static void cmd_set_clk_div(void)
{
    u32 val, rb;
    xil_printf("[5] Enter new CLK_DIV in hex (0x06 - 0x18): 0x");
    if (read_hex(&val) != 0) {
        xil_printf("    Invalid hex input. CLK_DIV unchanged.\r\n");
        return;
    }
    if (val < CLK_DIV_MIN || val > CLK_DIV_MAX) {
        xil_printf("    Rejected 0x%x: must be 0x06 - 0x18 (1 - 4 MHz SCLK for ADC081S021).\r\n",
                   (unsigned)val);
        return;
    }
    reg_write(SPI_CLK_DIV_REG, val);
    rb = reg_read(SPI_CLK_DIV_REG) & 0xFFu;
    if (rb == val) {
        xil_printf("    Write OK. SPI_CLK_DIV_REG = 0x%02x (%d) -> SCLK = ", (unsigned)rb, (int)rb);
        print_sclk(rb);
        xil_printf("\r\n");
    } else {
        xil_printf("    ERROR: read back 0x%02x, expected 0x%02x\r\n", (unsigned)rb, (unsigned)val);
    }
}

/* '6' */
static void cmd_multi_read(void)
{
    u32 rx, sum = 0;
    u8  v, vmin = 0xFF, vmax = 0x00;
    int i;

    xil_printf("[6] Capturing %d samples, ~100 ms apart...\r\n", NUM_SAMPLES);
    for (i = 0; i < NUM_SAMPLES; i++) {
        if (spi_transfer(&rx) != 0) {
            xil_printf("    ERROR: timeout on sample %d (is SPI_EN = 0? press '2')\r\n", i + 1);
            return;
        }
        v = light_from_frame(rx);
        xil_printf("    Sample %2d: RX = 0x%04x  light = %3d\r\n", i + 1, (unsigned)rx, v);
        sum += v;
        if (v < vmin) vmin = v;
        if (v > vmax) vmax = v;
        usleep(SAMPLE_DELAY_US);
    }
    /* average with two decimals using integer math */
    xil_printf("    MIN = %d   AVG = %d.%02d   MAX = %d\r\n",
               vmin, (int)(sum / NUM_SAMPLES), (int)(((sum % NUM_SAMPLES) * 100u) / NUM_SAMPLES), vmax);
}

/* 'r' */
static void cmd_sw_reset(void)
{
    reg_write(SW_RST_REG, 0x1);
    xil_printf("[r] Software reset issued. STATUS = 0x%08x, RX = 0x%08x, CTRL = 0x%08x, CLK_DIV = 0x%08x\r\n",
               (unsigned)reg_read(SPI_STATUS_REG), (unsigned)reg_read(SPI_RX_REG),
               (unsigned)reg_read(SPI_CTRL_REG), (unsigned)reg_read(SPI_CLK_DIV_REG));
}

/* ------------------------------------------------------------------------- */
int main(void)
{
    char key;
    u32  rev;

    xil_printf("\r\n\r\nBooting SPI Sensor SoC...\r\n");

    rev = reg_read(FPGA_REV_REG);
    xil_printf("FPGA_REV_REG = 0x%08x  (AXI bus %s)\r\n", (unsigned)rev,
               (rev == 0x5200AAAAu || rev == 0x52000006u) ? "OK" : "check value!");

    /* CLK_DIV resets to 0 (25 MHz) - set a legal value before any transfer */
    reg_write(SPI_CLK_DIV_REG, CLK_DIV_DEFAULT);
    xil_printf("CLK_DIV initialised to 0x%02x -> SCLK = ", CLK_DIV_DEFAULT);
    print_sclk(CLK_DIV_DEFAULT);
    xil_printf("\r\n");

    print_menu();
    xil_printf("\r\nEnter command (h for help): ");

    while (1) {
        key = inbyte();
        if (key == '\r' || key == '\n') continue;      /* ignore Enter */
        xil_printf("%c\r\n", key);

        switch (key) {
            case '1': cmd_single_read();   break;
            case '2': cmd_set_enable(1);   break;
            case '3': cmd_set_enable(0);   break;
            case '4': cmd_dump_regs();     break;
            case '5': cmd_set_clk_div();   break;
            case '6': cmd_multi_read();    break;
            case 'h': case 'H': print_menu(); break;
            case 'r': case 'R': cmd_sw_reset(); break;
            default:
                xil_printf("Unknown command '%c'. Press h for the menu.\r\n", key);
                break;
        }
        xil_printf("\r\nEnter command (h for help): ");
    }

    return 0;
}
