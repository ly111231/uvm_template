`ifndef ENV_PKG__SV
`define ENV_PKG__SV
package env_pkg;

	import	uvm_pkg::*;
	`include "uvm_macros.svh"
	`include "my_transaction.sv"
	`include "my_sequencer.sv"
	`include "my_driver.sv"
	`include "my_monitor.sv"
	`include "my_agent.sv"
	`include "my_model.sv"
	`include "my_scoreboard.sv"
	`include "my_env.sv"

endpackage
`endif
