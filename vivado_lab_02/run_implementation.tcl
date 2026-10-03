# Optional batch implementation runner.
# After this finishes, open build/coa_lab2/coa_lab2.xpr and select
# Run Simulation -> Run Post-Implementation Timing Simulation.

set lab_root [file normalize [file dirname [info script]]]
set report_file [file join $lab_root build coa_lab2 timing_summary.rpt]

open_project [file join $lab_root build coa_lab2 coa_lab2.xpr]
launch_runs impl_1 -to_step route_design
wait_on_run impl_1
open_run impl_1
report_timing_summary -file $report_file
close_project
