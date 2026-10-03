# Vivado Lab 2 project generator
# Target board: Digilent Basys 3 (xc7a35tcpg236-1)

set lab_root [file normalize [file dirname [info script]]]
set project_dir [file join $lab_root build coa_lab2]
set part_name xc7a35tcpg236-1

create_project -force coa_lab2 $project_dir -part $part_name
set_property target_language Verilog [current_project]
set_property simulator_language Mixed [current_project]

add_files -norecurse [list \
    [file join $lab_root src full_adder.v] \
    [file join $lab_root src ripple_carry_adder_4bit.v] \
    [file join $lab_root src rca4_lab_top.v]]
add_files -fileset constrs_1 -norecurse \
    [file join $lab_root constraints basys3_rca4.xdc]
add_files -fileset sim_1 -norecurse \
    [file join $lab_root sim tb_rca4_lab_top.v]

set_property top rca4_lab_top [get_filesets sources_1]
set_property top tb_rca4_lab_top [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

puts "Vivado Lab 2 project created: [file join $project_dir coa_lab2.xpr]"
puts "Next: Run Simulation -> Run Behavioral Simulation."
