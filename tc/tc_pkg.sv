`ifndef TC_PKG__SV
`define TC_PKG__SV
package tc_pkg;
	import uvm_pkg::*;
	import env_pkg::*;
	import seq_pkg::*;
	`include "uvm_macros.svh"
	`include "base_test.sv"
	`include "tc_1.sv"
	`include "tc_2.sv"
endpackage
`endif
