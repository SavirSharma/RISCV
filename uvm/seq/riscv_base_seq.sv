`include "uvm_macros.svh"
import uvm_pkg::*;

class riscv_base_seq extends uvm_sequence#(uvm_sequence_item);
  `uvm_object_utils(riscv_base_seq)

  string program_hex = "sim/program.hex";

  function new(string name="riscv_base_seq");
    super.new(name);
  endfunction

  task body();
    // Nothing to drive; just announce which program we loaded.
    `uvm_info("SEQ", $sformatf("Running program: %s", program_hex), UVM_LOW)
  endtask
endclass
