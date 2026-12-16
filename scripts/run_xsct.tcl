# Helpers for the Vivado Tcl console:
#   source C:/ECE520_DP2_HS/scripts/run_xsct.tcl
#   run_xsct step3_vitis      ;# build Vitis platform + app
#   run_xsct step4_run_demo   ;# program board + run serial demo
#   snap "Vivado 2023.1" C:/ECE520_DP2_HS/screenshots/x.png
set repo C:/ECE520_DP2_HS
set xilroot [file dirname [file dirname $::env(XILINX_VIVADO)]]
set xsct [file nativename [file join $xilroot Vitis 2023.1 bin xsct.bat]]

proc run_xsct {name} {
    global repo xsct
    set script $repo/scripts/$name.tcl
    set log    $repo/logs/$name.log
    puts "Running $xsct $script (log: $log) ..."
    set rc [catch {exec $xsct $script >& $log} msg]
    set fh [open $log r]; set txt [read $fh]; close $fh
    set last ""
    foreach line [split $txt "\n"] { if {[string match "*########*" $line]} { set last $line } }
    puts "xsct exit status: $rc"
    puts "Result: $last"
    return $last
}

proc snap {title out} {
    global repo
    set ps [file nativename $repo/scripts/capture_window.ps1]
    set rc [catch {exec powershell -NoProfile -ExecutionPolicy Bypass -File $ps -Title $title -Out [file nativename $out]} msg]
    puts $msg
}
puts "run_xsct / snap ready (xsct = $xsct)"
