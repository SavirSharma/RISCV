`include "uvm_macros.svh"
import uvm_pkg::*;

class riscv_base_test extends uvm_test;
  `uvm_component_utils(riscv_base_test)
  riscv_env     env;
  riscv_base_seq seq;

  function new(string name="riscv_base_test", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    env = riscv_env::type_id::create("env", this);
    seq = riscv_base_seq::type_id::create("seq");
  endfunction

  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
    seq.start(null);  // no sequencer needed
    // Let the program run for N cycles, or rely on a “halt” convention
    #(100000); // adjust to your program length
    phase.drop_objection(this);
  endtask
endclass
