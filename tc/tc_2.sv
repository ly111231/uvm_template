`ifndef TC_2__SV
`define TC_2__SV
class tc_2 extends base_test;
    `uvm_component_utils(tc_2);

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    extern function void build_phase(uvm_phase phase);
    extern task main_phase(uvm_phase phase);
endclass

function void tc_2::build_phase(uvm_phase phase);
    super.build_phase(phase);
endfunction : build_phase

task tc_2::main_phase(uvm_phase phase);
	my_sequence1 seq1;
	my_sequence2 seq2;

	int unsigned seq1_trans_num = 10;
	int unsigned seq2_trans_num = 20;
	seq1 = my_sequence1::type_id::create("seq1");
	seq2 = my_sequence2::type_id::create("seq2");

	uvm_config_db#(int unsigned)::set(this, "env.i_agt.sqr.seq1", "sequence_length", seq1_trans_num);
	uvm_config_db#(int unsigned)::set(this, "env.i_agt.sqr.seq2", "sequence_length", seq2_trans_num);

	phase.raise_objection(this);
	assert(seq1.randomize());
	assert(seq1.randomize());
	
	for(int i=0; i<seq1_trans_num; ++i)begin
		seq1.dmac[i] = 48'h10011100 + i*32;
	end
	for(int i=0; i<seq2_trans_num; ++i)begin
		seq2.dmac[i] = 48'h10022200 + i*32;
	end
	seq1.start(env.i_agt.sqr);
	seq2.start(env.i_agt.sqr);
	
	phase.drop_objection(this);
endtask : main_phase
`endif
