# Optional batch runner for the supplied self-checking behavioural simulation.

set lab_root [file normalize [file dirname [info script]]]
open_project [file join $lab_root build coa_lab2 coa_lab2.xpr]
launch_simulation -mode behavioral
run all
close_sim
close_project
