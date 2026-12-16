# ---------------------------------------------------------------------------
# ECE 520/L Design Project Part 2 - STEP 1
# Builds the repo at C:/ECE520_DP2_HS, creates the IP edit project, runs the
# AXI-Lite testbench (waveform left open), and packages the SPI Controller IP.
# Run from the Vivado 2023.1 GUI Tcl console:
#   source {C:/Vivado ECE 520/ece520_dp2_staging/scripts/step1_ip.tcl}
# ---------------------------------------------------------------------------
set stage [file dirname [file dirname [file normalize [info script]]]]
set repo  C:/ECE520_DP2_HS
set ipdir $repo/ip_repo/spi_controller_1_0
set ep    $repo/ip_repo/edit_spi_controller_v1_0
set part  xc7z010clg400-1

# ---- 1. Repo layout ------------------------------------------------------
foreach d [list $repo $repo/logs $repo/screenshots $repo/sim_results $ipdir/hdl $ipdir/tb] {
    file mkdir $d
}
foreach d {src constraints vitis_src scripts} {
    file delete -force $repo/$d
    file copy -force $stage/$d $repo/$d
}
file copy -force $stage/tb_spi_controller_v1_0.vhd $repo/tb_spi_controller_v1_0.vhd
if {[file exists $stage/README.md]} { file copy -force $stage/README.md $repo/README.md }
foreach f [glob $stage/src/hdl/*.vhd] { file copy -force $f $ipdir/hdl/ }
file copy -force $stage/src/tb/tb_spi_controller_v1_0.vhd $ipdir/tb/

# ---- 2. IP edit project --------------------------------------------------
catch { close_sim -force }
catch { close_project }
create_project edit_spi_controller_v1_0 $ep -part $part -force
set_property target_language    VHDL [current_project]
set_property simulator_language VHDL [current_project]

set hdl_files {}
foreach f {spi_clk_div spi_shift_reg spi_cs_ctrl spi_fsm spi_master
           spi_controller_v1_0_S00_AXI spi_controller_v1_0} {
    lappend hdl_files $ipdir/hdl/$f.vhd
}
add_files -norecurse $hdl_files
set_property top spi_controller_v1_0 [get_filesets sources_1]
add_files -fileset sim_1 -norecurse $ipdir/tb/tb_spi_controller_v1_0.vhd
set_property top tb_spi_controller_v1_0 [get_filesets sim_1]
set_property top_lib xil_defaultlib [get_filesets sim_1]
set_property -name {xsim.simulate.runtime} -value {-all} -objects [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

# ---- 3. Package the IP ---------------------------------------------------
ipx::package_project -root_dir $ipdir -vendor user.org -library user -taxonomy /UserIP -force
set core [ipx::current_core]
set_property name         spi_controller                                [ipx::current_core]
set_property version      1.0                                           [ipx::current_core]
set_property display_name {spi_controller_v1.0}                         [ipx::current_core]
set_property description  {AXI4-Lite SPI controller for PMOD ALS (ECE 520 DP2)} [ipx::current_core]
set_property core_revision 1 [ipx::current_core]
set_property supported_families {zynq Production} [ipx::current_core]

set axbi ""
foreach bi [ipx::get_bus_interfaces -of_objects $core] {
    set abs [get_property abstraction_type_vlnv $bi]
    if {[string match *aximm_rtl* $abs]} { set axbi $bi }
    if {[string match *reset_rtl* $abs]} {
        set p [ipx::get_bus_parameters POLARITY -of_objects $bi]
        if {$p eq ""} { set p [ipx::add_bus_parameter POLARITY $bi] }
        set_property value ACTIVE_LOW $p
    }
}
if {$axbi eq ""} { error "AXI4-Lite interface was not inferred from the s00_axi_* ports" }
set axname [get_property name $axbi]
puts "INFO: AXI slave interface = $axname"

foreach bi [ipx::get_bus_interfaces -of_objects $core] {
    if {[string match *clock_rtl* [get_property abstraction_type_vlnv $bi]]} {
        foreach {pn pv} [list ASSOCIATED_BUSIF $axname ASSOCIATED_RESET s00_axi_aresetn] {
            set p [ipx::get_bus_parameters $pn -of_objects $bi]
            if {$p eq ""} { set p [ipx::add_bus_parameter $pn $bi] }
            set_property value $pv $p
        }
    }
}

if {[llength [ipx::get_memory_maps $axname -of_objects $core]] == 0} {
    ipx::add_memory_map $axname $core
}
set mm [ipx::get_memory_maps $axname -of_objects $core]
set_property slave_memory_map_ref $axname $axbi
if {[llength [ipx::get_address_blocks -of_objects $mm]] == 0} {
    ipx::add_address_block S00_AXI_reg $mm
}
set ab [lindex [ipx::get_address_blocks -of_objects $mm] 0]
set_property range 4096 $ab
set_property width 32   $ab
set_property usage register $ab

ipx::create_xgui_files $core
ipx::update_checksums  $core
ipx::check_integrity   $core
ipx::save_core         $core
puts "INFO: IP packaged at $ipdir"

# ---- 4. Behavioral simulation (waveform stays open) ----------------------
launch_simulation -simset sim_1 -mode behavioral
set tb   /tb_spi_controller_v1_0
set axi  $tb/dut/spi_controller_v1_0_S00_AXI_inst
catch { remove_wave [get_waves *] }
add_wave_divider "AXI4-Lite bus"
foreach s {aclk aresetn awaddr awvalid awready wdata wvalid wready bvalid bready
           araddr arvalid arready rdata rvalid rready} {
    add_wave -radix hex $tb/$s
}
add_wave_divider "Register block internals"
foreach s {spi_en clk_div start sw_rst spi_rst_n tx_data busy done done_latched
           rx_data_wire rx_data_latched} {
    add_wave -radix hex $axi/$s
}
add_wave_divider "SPI pins (PMOD JA)"
foreach s {cs_n sclk miso mosi} { add_wave $tb/$s }
restart
run all
save_wave_config $repo/sim_results/tb_spi_controller_v1_0.wcfg

set slog $ep/edit_spi_controller_v1_0.sim/sim_1/behav/xsim/simulate.log
if {[file exists $slog]} { file copy -force $slog $repo/sim_results/sim_log.txt }
set result "no RESULT line"
set fh [open $slog r]; set txt [read $fh]; close $fh
foreach line [split $txt "\n"] {
    if {[string match "*RESULT:*" $line]} { set result [string range $line [string first "RESULT:" $line] end] }
}
set fh [open $repo/logs/step1_summary.txt w]
puts $fh "Simulation $result"
puts $fh "IP VLNV: [get_property vlnv $core]"
puts $fh "AXI interface: $axname"
close $fh
puts "\n######## STEP 1 DONE: $result ########"
