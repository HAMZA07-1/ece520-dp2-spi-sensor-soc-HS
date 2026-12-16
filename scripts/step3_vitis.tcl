# ---------------------------------------------------------------------------
# ECE 520/L Design Project Part 2 - STEP 3 (runs in XSCT, Vitis 2023.1)
# Creates the Vitis workspace spi_ctrl_soc_HS_vitis with a standalone
# platform from the exported .xsa and builds the spi_als_app application.
# ---------------------------------------------------------------------------
set repo C:/ECE520_DP2_HS
set ws   $repo/spi_ctrl_soc_HS_vitis
set xsa  $repo/design_1_wrapper.xsa

file delete -force $ws
file mkdir $ws
setws $ws

platform create -name spi_platform -hw $xsa -out $ws
domain create -name standalone_domain -os standalone -proc ps7_cortexa9_0
platform write
platform generate

app create -name spi_als_app -platform spi_platform -domain standalone_domain -template {Empty Application(C)}
importsources -name spi_als_app -path $repo/vitis_src/main.c
app build -name spi_als_app

set elf $ws/spi_als_app/Debug/spi_als_app.elf
if {[file exists $elf]} {
    puts "######## STEP 3 DONE: $elf ########"
} else {
    puts "######## STEP 3 FAILED: no elf ########"
}
