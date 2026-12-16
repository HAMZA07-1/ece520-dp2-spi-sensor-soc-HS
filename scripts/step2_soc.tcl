# ---------------------------------------------------------------------------
# ECE 520/L Design Project Part 2 - STEP 2
# Creates spi_ctrl_soc_HS: Zynq PS + SPI Controller IP (AXI Interconnect),
# external SPI pins, 0x43C0_0000 / 64K, XDC, bitstream, .xsa export.
#   source {C:/ECE520_DP2_HS/scripts/step2_soc.tcl}
# ---------------------------------------------------------------------------
set repo  C:/ECE520_DP2_HS
set pname spi_ctrl_soc_HS
set pdir  $repo/$pname
set part  xc7z010clg400-1

catch { close_sim -force }
catch { close_project }

create_project $pname $pdir -part $part -force
set bp [lindex [lsort [get_board_parts -quiet *zybo-z7-10*]] end]
if {$bp ne ""} {
    set_property board_part $bp [current_project]
    puts "INFO: board part $bp"
} else {
    puts "WARNING: Zybo Z7-10 board files not found - using part only"
}
set_property target_language    VHDL [current_project]
set_property simulator_language Mixed [current_project]
set_property ip_repo_paths $repo/ip_repo [current_project]
update_ip_catalog -rebuild

# ---- Block design --------------------------------------------------------
create_bd_design design_1
set ps [create_bd_cell -type ip -vlnv [get_ipdefs xilinx.com:ip:processing_system7:*] processing_system7_0]
if {$bp ne ""} {
    apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 \
        -config {make_external "FIXED_IO, DDR" apply_board_preset "1" Master "Disable" Slave "Disable"} $ps
} else {
    apply_bd_automation -rule xilinx.com:bd_rule:processing_system7 \
        -config {make_external "FIXED_IO, DDR" apply_board_preset "0" Master "Disable" Slave "Disable"} $ps
}
set_property -dict [list CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ {50} CONFIG.PCW_USE_M_AXI_GP0 {1}] $ps

set spidef [lindex [get_ipdefs -filter {VLNV =~ user.org:user:spi_controller:*}] 0]
if {$spidef eq ""} { error "spi_controller IP not found in $repo/ip_repo" }
set spi [create_bd_cell -type ip -vlnv $spidef spi_controller_0]

set axi_pin [lindex [get_bd_intf_pins -of_objects $spi -filter {MODE == Slave}] 0]
apply_bd_automation -rule xilinx.com:bd_rule:axi4 -config [list \
    Clk_master {Auto} Clk_slave {Auto} Clk_xbar {Auto} \
    Master {/processing_system7_0/M_AXI_GP0} Slave $axi_pin \
    ddr_seg {Auto} intc_ip {New AXI Interconnect} master_apm {0}] $axi_pin

# External SPI ports with exactly the names used in the XDC
foreach {p dir} {cs_n O sclk O mosi O miso I} {
    create_bd_port -dir $dir $p
    connect_bd_net [get_bd_pins spi_controller_0/$p] [get_bd_ports $p]
}

# Address map: 0x43C0_0000, 64K
assign_bd_address
set seg [get_bd_addr_segs -of_objects [get_bd_addr_spaces processing_system7_0/Data] -filter {NAME =~ *spi_controller_0*}]
set_property offset 0x43C00000 $seg
set_property range  64K        $seg

regenerate_bd_layout
validate_bd_design
save_bd_design
catch { write_bd_layout -force -format pdf -orientation landscape $repo/screenshots/block_design.pdf }
catch { write_bd_layout -force -format svg $repo/screenshots/block_design.svg }

# ---- Wrapper + constraints ----------------------------------------------
set bdfile [get_files design_1.bd]
generate_target all $bdfile
set wrapper [make_wrapper -files $bdfile -top]
add_files -norecurse $wrapper
set_property top design_1_wrapper [get_filesets sources_1]
file mkdir $pdir/constraints
file copy -force $repo/constraints/pmod_als_ja.xdc $pdir/constraints/pmod_als_ja.xdc
add_files -fileset constrs_1 -norecurse $pdir/constraints/pmod_als_ja.xdc
update_compile_order -fileset sources_1

# ---- Address report ------------------------------------------------------
set fh [open $repo/logs/address_map.txt w]
foreach s [get_bd_addr_segs -of_objects [get_bd_addr_spaces processing_system7_0/Data]] {
    puts $fh "[get_property NAME $s]  offset=[get_property OFFSET $s]  range=[get_property RANGE $s]"
}
close $fh

# ---- Synthesis / implementation / bitstream -------------------------------
launch_runs impl_1 -to_step write_bitstream -jobs 8
wait_on_run impl_1
set st [get_property STATUS [get_runs impl_1]]
puts "impl_1: $st"
if {![string match "*write_bitstream Complete*" $st]} { error "Bitstream failed: $st" }

open_run impl_1
report_utilization    -file $repo/logs/utilization_impl.txt
report_timing_summary -file $repo/logs/timing_summary.txt
report_io             -file $repo/logs/io_report.txt
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]

write_hw_platform -fixed -include_bit -force -file $repo/design_1_wrapper.xsa
file copy -force $pdir/$pname.runs/impl_1/design_1_wrapper.bit $repo/design_1_wrapper.bit

set fh [open $repo/logs/step2_summary.txt w]
puts $fh "impl_1: $st"
puts $fh "WNS (ns): $wns"
puts $fh "XSA: $repo/design_1_wrapper.xsa"
close $fh

open_bd_design $bdfile
puts "\n######## STEP 2 DONE: $st, WNS = $wns ns ########"
