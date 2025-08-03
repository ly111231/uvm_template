`ifndef MY_SEQUENCE1__SV
`define MY_SEQUENCE1__SV
class my_sequence1 extends uvm_sequence #(my_transaction);
    my_transaction tr;
	int unsigned sequence_length;
	bit	[47:0]	dmac[];

    `uvm_object_utils(my_sequence1);

    function new(string name = "my_sequence1"); 
        super.new(name);
    endfunction

	function void array_new(int unsigned sequence_length);
		dmac = new[sequence_length];
	endfunction

	task body();
		if(!uvm_config_db#(int unsigned)::get(null, get_full_name(), "sequence_length", sequence_length))
			`uvm_fatal("my_sequence1", "Not get the sequence_length by uvm_config_db");
		for(int i=0; i<sequence_length; ++i)begin
			`uvm_create(tr);
			start_item(tr);
			assert(tr.randomize() with {
				pload.size() == 100;
				smac inside {48'h666, ['h100:'h111]};
			});
			tr.dmac = this.dmac[i];
			finish_item(tr);
			`uvm_info("test", $sformatf("ddfsf %0d",i),UVM_LOW);
        end
    endtask
endclass
`endif
