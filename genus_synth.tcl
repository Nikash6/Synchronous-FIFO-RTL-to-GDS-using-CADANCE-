#------------------------------------------------------------------------------
# Genus synthesis.  Run:  genus -f scripts/genus_synth.tcl -log logs/genus
#------------------------------------------------------------------------------
set_db init_lib_search_path {/home/install/FOUNDRY/digital/180nm/dig/lib/}

set_db library typical.lib
# ---- Read & elaborate ----
read_hdl /home/student23/Nikash_B6/FIFO/sync_fifo_flow/rtl/sync_fifo.v

elaborate
read_sdc /home/student23/Nikash_B6/FIFO/sync_fifo_flow/constraints/sync_fifo.sdc

set_db use_scan_seqs_for_non_dft false
# ---- Constraints ----

syn_generic
syn_map
syn_opt
file mkdir outputs
file mkdir reports
write_hdl > outputs/fifo_net.v
write_sdc > outputs/fifo_out_sdc.sdc

report_timing > reports/fifo_timing.rpt
report_power > reports/fifo_power.rpt
report_area > reports/fifo_area.rpt
report_gates > reports/fifo_gates.rpt

puts "genus Synthesis complete successfully!"
exit
