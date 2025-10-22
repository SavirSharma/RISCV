`include "uvm_macros.svh"
import uvm_pkg::*;

class riscv_agent extends uvm_agent;
  `uvm_component_utils(riscv_agent)

  riscv_monitor mon;

  function new(string name="riscv_agent", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    mon = riscv_monitor::type_id::create("mon", this);
  endfunction

endclass
