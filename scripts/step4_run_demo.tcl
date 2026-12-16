# ---------------------------------------------------------------------------
# ECE 520/L Design Project Part 2 - STEP 4 (runs in XSCT, Vitis 2023.1)
# Programs the Zybo Z7 over JTAG (bitstream + ps7_init + spi_als_app.elf),
# then drives the serial menu (115200 8-N-1) and logs every command's
# output to C:/ECE520_DP2_HS/terminal_logs/.
# ---------------------------------------------------------------------------
set repo C:/ECE520_DP2_HS
set ws   $repo/spi_ctrl_soc_HS_vitis
set xsa  $repo/design_1_wrapper.xsa
set bit  $repo/design_1_wrapper.bit
set elf  $ws/spi_als_app/Debug/spi_als_app.elf
set logd $repo/terminal_logs
file mkdir $logd

proc find_file {dir name} {
    foreach f [glob -nocomplain -directory $dir -types f $name] { return $f }
    foreach d [glob -nocomplain -directory $dir -types d *] {
        set r [find_file $d $name]
        if {$r ne ""} { return $r }
    }
    return ""
}
set ps7init [find_file $ws/spi_platform ps7_init.tcl]
if {$ps7init eq ""} { set ps7init [find_file $repo/spi_ctrl_soc_HS/spi_ctrl_soc_HS.gen ps7_init.tcl] }
puts "ps7_init: $ps7init"

# ---- Serial ports (FTDI VCP entries) --------------------------------------
set ports {}
if {![catch {exec reg query {HKLM\HARDWARE\DEVICEMAP\SERIALCOMM}} regout]} {
    foreach line [split $regout "\n"] {
        if {[regexp {\\Device\\(\S+)\s+REG_SZ\s+(COM\d+)} $line -> dev com]} {
            if {[string match -nocase VCP* $dev] || [string match -nocase *USBSER* $dev]} { lappend ports $com }
        }
    }
}
puts "Candidate serial ports: $ports"
set chans {}
foreach com $ports {
    if {![catch {open "\\\\.\\$com" r+} ch]} {
        fconfigure $ch -mode 115200,n,8,1 -handshake none -blocking 0 -buffering none -translation binary
        lappend chans [list $com $ch]
    } else {
        puts "Could not open $com: $ch"
    }
}

proc drain {ms} {
    global chans
    set out {}
    foreach c $chans { dict set out [lindex $c 0] "" }
    set end [expr {[clock milliseconds] + $ms}]
    while {[clock milliseconds] < $end} {
        foreach c $chans {
            set d [read [lindex $c 1]]
            if {$d ne ""} { dict append out [lindex $c 0] $d }
        }
        after 50
    }
    return $out
}

# ---- Program the board ----------------------------------------------------
connect
targets -set -nocase -filter {name =~ "APU*"}
rst -system
after 3000
targets -set -nocase -filter {name =~ "xc7z0*"}
fpga -file $bit
targets -set -nocase -filter {name =~ "APU*"}
loadhw -hw $xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
source $ps7init
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow $elf
configparams force-mem-access 0
drain 200
con

# ---- Pick the port that printed the boot banner ---------------------------
set boot [drain 3000]
set uart ""
foreach c $chans {
    set com [lindex $c 0]
    if {[string first "FPGA_REV_REG" [dict get $boot $com]] >= 0} { set uart $c }
}
if {$uart eq ""} {
    puts "######## STEP 4: no boot banner seen on $ports ########"
    foreach c $chans { puts "[lindex $c 0]: [dict get $boot [lindex $c 0]]" }
    foreach c $chans { close [lindex $c 1] }
    disconnect
    return
}
set com [lindex $uart 0]
set ch  [lindex $uart 1]
foreach c $chans { if {[lindex $c 0] ne $com} { close [lindex $c 1] } }
set chans [list $uart]
puts "Zybo UART on $com"

set all [open $logd/full_transcript.txt w]
fconfigure $all -translation binary
puts -nonewline $all [dict get $boot $com]
set f [open $logd/00_boot.txt w]; fconfigure $f -translation binary
puts -nonewline $f [dict get $boot $com]; close $f

# name  keys-sent  (extra-keys after prompt)  wait-ms
set demo {
    {01_h_menu               h  {}      1000}
    {02_4_registers_initial  4  {}      1000}
    {03_1_read_timeout       1  {}      2000}
    {04_2_enable             2  {}      1000}
    {05_1_single_read        1  {}      1500}
    {06_5_clkdiv_06          5  "06\r"  1500}
    {07_1_read_at_3p57MHz    1  {}      1500}
    {08_5_clkdiv_reject_30   5  "30\r"  1500}
    {09_5_clkdiv_18          5  "18\r"  1500}
    {10_6_sixteen_reads      6  {}      4000}
    {11_3_disable            3  {}      1000}
    {12_r_sw_reset           r  {}      1000}
    {13_4_registers_final    4  {}      1000}
}
foreach item $demo {
    lassign $item name key extra wait
    puts -nonewline $ch $key; flush $ch
    set out [dict get [drain 600] $com]
    if {$extra ne ""} {
        foreach k [split $extra ""] { puts -nonewline $ch $k; flush $ch; after 80 }
    }
    append out [dict get [drain $wait] $com]
    set f [open $logd/$name.txt w]; fconfigure $f -translation binary
    puts -nonewline $f $out; close $f
    puts -nonewline $all $out
    puts "---- $name ----\n$out"
}
close $all
close $ch
disconnect
puts "######## STEP 4 DONE: logs in $logd (UART $com) ########"
