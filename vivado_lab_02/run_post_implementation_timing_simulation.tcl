# Batch runner for post-implementation timing simulation.
# Run create_project.tcl and run_implementation.tcl before this script.

set lab_root [file normalize [file dirname [info script]]]
open_project [file join $lab_root build coa_lab2 coa_lab2.xpr]
launch_simulation -mode post-implementation -type timing
run all
close_sim
close_project
