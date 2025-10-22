`include "uvm_macros.svh"
import uvm_pkg::*;

class riscv_env extends uvm_env;
  `uvm_component_utils(riscv_env)

  riscv_agent       agent;
  riscv_scoreboard  sb;

  function new(string name="riscv_env", uvm_component parent=null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    agent = riscv_agent      ::type_id::create("agent", this);
    sb    = riscv_scoreboard ::type_id::create("sb", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    agent.mon.ap.connect(sb.exp);
  endfunction
endclass
